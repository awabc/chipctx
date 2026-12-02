"""Automatic symptom: first architectural event where the RTL (RVFI in the VCD) and the
ISA reference (chipctx.iss) disagree. Returns the RVFI signals that carry the wrong
value and the cycle at which they are observed."""
from chipctx.iss import ISS, Unsupported

TOP = "ibex_simple_system.u_top.u_ibex_top"


def rvfi_events(vcd, top=TOP):
    ev = []
    g = lambda s, k: vcd.int(f"{top}.{s}", k)
    for k in range(vcd.ncycles):
        if g("rvfi_valid", k) != 1:
            continue
        if g("rvfi_trap", k) == 1:
            continue                                 # a trapped instruction does not retire (no rd write / store)
        rd = g("rvfi_rd_addr", k)
        pc = g("rvfi_pc_rdata", k)
        if rd:
            ev.append(("x", rd, g("rvfi_rd_wdata", k), k, pc))
        m = g("rvfi_mem_wmask", k)
        if m:
            a, d = g("rvfi_mem_addr", k), g("rvfi_mem_wdata", k) or 0
            n = bin(m).count("1")
            lo = (m & -m).bit_length() - 1          # lowest written lane
            if m >> lo != (1 << n) - 1:
                n = n                                # non-contiguous mask: keep as is
            if m in (1, 3, 15):                      # low-justified: data is unshifted
                val = d & ((1 << (8 * n)) - 1)
            else:
                val = (d >> (8 * lo)) & ((1 << (8 * n)) - 1)
            ev.append(("st", a, (val, n), k, pc))
    return ev


def iss_events(elf, with_pc=False):
    s = ISS(elf)
    err = None
    try:
        s.run()
    except Unsupported as e:
        err = str(e)
    return (s.events, err, s.ev_pc) if with_pc else (s.events, err)


def first_divergence(elf, vcd, top=TOP):
    ref, err, ref_pc = iss_events(elf, with_pc=True)
    rtl = rvfi_events(vcd, top)
    for i, (r, h) in enumerate(zip(ref, rtl)):
        if r[:3] != h[:3]:
            base = dict(index=i, cycle=h[3], expected=r, got=h[:3], n_ref=len(ref), n_rtl=len(rtl), iss_error=err)
            if ref_pc[i] != h[4]:
                # a different instruction retired: the symptom is control flow (which PC), not data
                return dict(base, signals=[f"{top}.rvfi_pc_rdata"], kind="pc", expected_pc=ref_pc[i], got_pc=h[4])
            if r[0] != h[0]:
                return dict(base, signals=[f"{top}.rvfi_mem_wmask", f"{top}.rvfi_rd_addr"], kind="event")
            if r[0] != h[0]:
                sig = ["rvfi_rd_addr", "rvfi_rd_wdata"] if h[0] == "x" else ["rvfi_mem_addr", "rvfi_mem_wdata"]
            elif h[0] == "x":
                sig = (["rvfi_rd_addr"] if r[1] != h[1] else []) + (["rvfi_rd_wdata"] if r[2] != h[2] else [])
            else:
                sig = (["rvfi_mem_addr"] if r[1] != h[1] else []) + (["rvfi_mem_wdata"] if r[2] != h[2] else [])
            return dict(index=i, cycle=h[3], expected=r, got=h[:3], signals=[f"{top}.{s}" for s in sig],
                        n_ref=len(ref), n_rtl=len(rtl), iss_error=err)
    if len(ref) != len(rtl):
        return dict(index=min(len(ref), len(rtl)), cycle=None, expected=None, got=None, signals=[],
                    n_ref=len(ref), n_rtl=len(rtl), iss_error=err, note="length mismatch")
    return None


def interface_symptom(div, vcd, top=TOP):
    """Map the first diverging RVFI event to the real interface transaction that carried
    it: the n-th granted data-bus store, or the n-th register-file write. RVFI is
    verification plumbing; the bus / RF write port is where the wrong value leaves the
    datapath."""
    rtl = rvfi_events(vcd, top)
    i = div["index"]
    kind = rtl[i][0]
    n = sum(1 for e in rtl[:i] if e[0] == kind)
    if kind == "st":
        g = lambda s, k: vcd.int(f"{top}.{s}", k)
        cnt = -1
        for k in range(vcd.ncycles):
            if g("data_req_o", k) == 1 and g("data_we_o", k) == 1 and g("data_gnt_i", k) == 1:
                cnt += 1
                if cnt == n:
                    return dict(cycle=k, signals=[f"{top}.data_addr_o", f"{top}.data_wdata_o", f"{top}.data_be_o"])
    else:
        rf = next(nm.rsplit(".", 1)[0] for nm in vcd.code_of if nm.endswith("register_file_i.we_a_i"))
        cnt = -1
        for k in range(vcd.ncycles):
            if vcd.int(f"{rf}.we_a_i", k) == 1 and vcd.int(f"{rf}.waddr_a_i", k) not in (0, None):
                cnt += 1
                if cnt == n:
                    return dict(cycle=k, signals=[f"{rf}.wdata_a_i", f"{rf}.waddr_a_i"])
    return None


def verified_register_values(elf, div):
    """Values each architectural register held in the verified prefix (before the first
    divergence). A register-file element holding one of these is explained by a
    correctly-retired instruction, so its history is not part of the bug."""
    ref, _ = iss_events(elf)
    vals = {r: {0} for r in range(32)}
    for e in ref[:div["index"]]:
        if e[0] == "x":
            vals[e[1]].add(e[2])
    return vals


def expected_iface(div, isym, vcd):
    """[(signal, expected ConstantValue)] for the interface signals whose value is wrong."""
    import pyslang
    exp = div["expected"]
    out = []
    mk = lambda w, v: pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{v:x}"))
    if exp is None:
        return out
    for sig in isym["signals"]:
        w = vcd.width[vcd.code_of[sig]]
        cur = vcd.int(sig, isym["cycle"])
        if exp[0] == "st":
            addr, (val, n) = exp[1], exp[2]
            sh = 8 * (addr & 3)
            want = {"data_addr_o": addr & ~3, "data_wdata_o": (val << sh) & 0xFFFFFFFF,
                    "data_be_o": ((1 << n) - 1) << (addr & 3)}.get(sig.rsplit(".", 1)[1])
            if sig.endswith("data_wdata_o") and want is not None and cur is not None:
                lanes = sum(0xFF << (8 * i) for i in range(4) if (((1 << n) - 1) << (addr & 3)) >> i & 1)
                if (cur & lanes) == (want & lanes):
                    continue
        else:
            want = {"wdata_a_i": exp[2], "waddr_a_i": exp[1]}.get(sig.rsplit(".", 1)[1])
        if want is not None and cur != want:
            out.append((sig, mk(w, want)))
    return out


def control_targets(div, vcd):
    """targets for divergences that are not a wrong value on the right event."""
    import pyslang
    mk = lambda w, v: pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{v:x}"))
    if div.get("kind") == "pc":
        return [(div["signals"][0], mk(32, div["expected_pc"]))]
    if div.get("kind") == "event":
        e = div["expected"]
        out = []
        if e[0] == "st":
            out.append((div["signals"][0], mk(4, ((1 << e[2][1]) - 1) << (e[1] & 3))))   # should have stored
            out.append((div["signals"][1], mk(5, 0)))                                       # not written a register
        else:
            out.append((div["signals"][0], mk(4, 0)))
            out.append((div["signals"][1], mk(5, e[1])))
        return out
    return None


class _TraceView:
    """rvfi_events() reads .int(name, k) and .ncycles: let it read a (replayed) chipctx.spec.Trace."""

    def __init__(self, tr, k_end):
        self.tr, self.ncycles = tr, k_end + 1

    def int(self, name, k):
        return self.tr.int(name, k)


class IsaSpec:
    """The ISA model as the spec of a CPU run: the retired-instruction stream (RVFI) must match the ISS
    executing the same program, event by event (register writes and stores, then the PC). Works on
    recorded and replayed traces, so it can judge a patched CPU without a golden RTL run."""

    def __init__(self, elf, top=TOP):
        self.top = top
        self.ref, self.err, self.ref_pc = iss_events(elf, with_pc=True)
        self.observes = {f"{top}.rvfi_{x}" for x in ("valid", "trap", "rd_addr", "rd_wdata", "pc_rdata", "mem_wmask",
                                                      "mem_addr", "mem_wdata")}

    def __call__(self, tr, k_end=None, complete=True):
        from chipctx.spec import Failure, cv_of
        k_end = tr.k_end if k_end is None else k_end
        rtl = rvfi_events(_TraceView(tr, k_end), self.top)
        t = self.top
        for i, (r, h) in enumerate(zip(self.ref, rtl)):
            if r[:3] == h[:3] and self.ref_pc[i] == h[4]:
                continue
            k = h[3]
            if self.ref_pc[i] != h[4]:
                return [Failure(k, f"instruction {i}: retired pc {h[4]:#x}, the ISA model retires {self.ref_pc[i]:#x}",
                                [(f"{t}.rvfi_pc_rdata", cv_of(32, self.ref_pc[i]))])]
            if r[0] != h[0]:
                # the wrong kind of event retired: a register write where a store belongs, or vice versa
                if r[0] == "st":
                    tg = [(f"{t}.rvfi_rd_addr", cv_of(5, 0)), (f"{t}.rvfi_mem_addr", cv_of(32, r[1]))]
                else:
                    tg = [(f"{t}.rvfi_mem_wmask", cv_of(4, 0)), (f"{t}.rvfi_rd_addr", cv_of(5, r[1]))]
                return [Failure(k, f"instruction {i}: event {h[:3]}, the ISA model has {r}", tg)]
            if h[0] == "x":
                tg = ([(f"{t}.rvfi_rd_addr", cv_of(5, r[1]))] if r[1] != h[1] else []) + \
                     ([(f"{t}.rvfi_rd_wdata", cv_of(32, r[2]))] if r[2] != h[2] else [])
                return [Failure(k, f"instruction {i} (pc {h[4]:#x}): writes x{h[1]}={h[2]:#x}, the ISA model x{r[1]}={r[2]:#x}", tg)]
            tg = [(f"{t}.rvfi_mem_addr", cv_of(32, r[1]))] if r[1] != h[1] else []
            return [Failure(k, f"instruction {i} (pc {h[4]:#x}): stores {h[1:3]}, the ISA model {r[1:3]}", tg)]
        n = len(rtl)
        if n > len(self.ref) and not self.err:
            return [Failure(rtl[len(self.ref)][3], f"retires {n - len(self.ref)} more events than the ISA model", [])]
        if complete and n < len(self.ref):
            return [Failure(k_end, f"retired {n} of the ISA model's {len(self.ref)} events by the end of the run", [])]
        return []


def elf_word_image(elf, base=0x100000):
    """{word index: 32-bit word} of an ELF's loadable bytes, relative to `base` (the simple system's RAM)."""
    from chipctx.iss import load_elf
    mem = load_elf(elf)
    img = {}
    for a, b in mem.items():
        if a >= base:
            w = (a - base) >> 2
            img[w] = img.get(w, 0) | (b << (8 * ((a - base) & 3)))
    return img
