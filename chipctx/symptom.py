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
