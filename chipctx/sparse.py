"""Partial recordings: what chipctx needs recorded, and a tool that reduces a full VCD to that.

Industrial runs rarely dump every signal. The dumps are too big, so flows record selected scopes, or
only state (registers, memories) and rebuild the rest afterwards. chipctx rebuilds an unrecorded
signal itself (chipctx.dyn.Engine.value): combinational values by re-executing their writers on
the recorded inputs, and unrecorded state by scanning back to its last write. So the minimum it
needs is:

  - state: everything a flop, latch or memory write produces,
  - inputs: everything the design itself does not drive (testbench stimulus, recorded processes),
  - clocks.

Every value written only by replayable combinational logic (continuous assignments, always_comb,
port connections) can be dropped. `classify` makes that split for an engine, `strip_vcd` writes the
reduced recording, `expand` rebuilds the dropped values into a recording any tool can read, and
`compare` checks a rebuilt recording against the full one (experiments/sparse/).

    python -m chipctx.sparse <case.json> <out_dir>             reduce every recording of a case
    python -m chipctx.sparse <case.json> <out_dir> --expand    ... rebuild them, and check
"""
import os


def classify(e):
    """{VCD code: reason to keep it, or None to drop it} for engine `e` on a full recording.
    A code is kept when any of its names needs to be recorded."""
    by_code = {}
    for name, code in e.vcd.code_of.items():
        by_code.setdefault(code, []).append(name)
    out = {}
    for code, names in by_code.items():
        why = None
        for n in names:
            ws = e.writer_units(n)
            if not ws:
                why = "input (not driven by the design)"
            elif e.is_clock(n):
                why = "clock"
            else:
                for u in ws:
                    U = e.units[u]
                    if U.get("rec"):
                        why = "written by a recorded (non-replayable) process"
                    elif U["seq"] or U.get("kind") == "latch":
                        why = "state (flop, latch or memory)"
                    if why:
                        break
            if why:
                break
        out[code] = why
    return out


def strip_vcd(src, dst, keep_codes):
    """copy VCD `src` to `dst` with only the variables whose identifier code is in `keep_codes`;
    timestamps with no remaining change are dropped. Returns (bytes in, bytes out)."""
    keep_codes = set(keep_codes)
    with open(src) as f, open(dst, "w") as g:
        for line in f:                                   # header
            tok = line.split()
            if tok and tok[0] == "$var":
                if tok[3] in keep_codes:
                    g.write(line)
                continue
            g.write(line)
            if line.startswith("$enddefinitions"):
                break
        pending = None                                   # a '#t' line not yet written
        for line in f:
            c = line[:1]
            if c == "#":
                pending = line
                continue
            s = line.rstrip("\n")
            if not s:
                continue
            if c == "$":
                if pending:
                    g.write(pending); pending = None
                g.write(line)
                continue
            code = s[1:].split()[1] if c in "bBrR" else s[1:]
            if code in keep_codes:
                if pending:
                    g.write(pending); pending = None
                g.write(line)
    return os.path.getsize(src), os.path.getsize(dst)


def _targets(e):
    """[(key, width)] the combinational units write and the recording lacks; unpacked arrays by element"""
    from chipctx.dyn import is_elem
    out, arrays = [], {}
    keys = set()
    for uid, u in e.units.items():
        if u.get("rec") or u["seq"] or u.get("kind") == "latch":
            continue
        keys |= set(e._wr_keys(uid))
    for key in sorted(keys):
        if e.vcd.has(key) or e.is_automatic(key) or is_elem(key):
            continue
        sym = e.g.symbols.get(key)
        t = getattr(sym, "type", None)
        try:
            if getattr(t, "isUnpackedArray", False):
                et, rng = t.elementType, t.range
                w = et.bitWidth
                if getattr(et, "isUnpackedArray", False) or not w or rng.width > 4096:
                    continue
                lo, hi = min(rng.left, rng.right), max(rng.left, rng.right)
                names = [f"{key}[{i}]" for i in range(lo, hi + 1)]
                arrays[key] = [n for n in names if not e.vcd.has(n)]
                out += [(n, w) for n in arrays[key]]
            elif t is not None and t.bitWidth:
                out.append((key, t.bitWidth))
        except Exception:
            continue
    return out, arrays


def expand(e, dst, max_sweeps=64):
    """Write `dst`: the recording of engine `e` (a reduced one) plus every combinational value it lacks,
    computed state by state by the native core (chipctx/native/engine.cc: Engine::settle). At each
    state the combinational units run on the recorded values until nothing changes, once from all
    zeros and once from all ones; a value on which the two disagree, or that a unit cannot compute,
    is written as x. Returns stats."""
    import time
    from chipctx import native
    from chipctx.dyn import base_key
    t0 = time.time()
    targets, arrays = _targets(e)
    ti = {n: i for i, (n, _) in enumerate(targets)}
    nat = native.get(e)
    units, reads, writes = [], [], []
    for uid, u in e.units.items():
        if u.get("rec") or u["seq"] or u.get("kind") == "latch":
            continue
        wr = set()
        for key in e._wr_keys(uid):
            if key in ti:
                wr.add(ti[key])
            for n in arrays.get(key, ()):
                wr.add(ti[n])
        if not wr:
            continue
        rd = set()
        for x in u["reads"]:
            x = base_key(x)
            if x in ti:
                rd.add(ti[x])
            for n in arrays.get(x, ()):
                rd.add(ti[n])
        if u["t"][0] == "port" and u["t"][1] == "Out":
            x = u["t"][2].hierarchicalPath
            if x in ti:
                rd.add(ti[x])
        units.append(uid); reads.append(sorted(rd)); writes.append(sorted(wr))
    # topological order of the units over the targets (signal-level loops: any order, settle iterates)
    writers_of = {}
    for p, ws in enumerate(writes):
        for t in ws:
            writers_of.setdefault(t, []).append(p)
    indeg = [0] * len(units)
    succ = [set() for _ in units]
    for q, rs in enumerate(reads):
        for t in rs:
            for p in writers_of.get(t, ()):
                if p != q and q not in succ[p]:
                    succ[p].add(q); indeg[q] += 1
    import collections
    ready = collections.deque(p for p in range(len(units)) if indeg[p] == 0)
    order, placed = [], [False] * len(units)
    while ready or len(order) < len(units):
        if not ready:                                  # a loop: break it at the first unplaced unit
            ready.append(next(p for p in range(len(units)) if not placed[p]))
        p = ready.popleft()
        if placed[p]:
            continue
        placed[p] = True; order.append(p)
        for q in succ[p]:
            indeg[q] -= 1
            if indeg[q] == 0 and not placed[q]:
                ready.append(q)
    spec = ([nat.uidx[units[p]] for p in order], [reads[p] for p in order], [writes[p] for p in order],
            [x for x, _ in targets], [w for _, w in targets])
    if dst is None:                                    # diagnostics: the settle problem itself
        return spec, [units[p] for p in order], targets
    n = e.vcd.ncycles
    ch, unknown = nat.n.expand([nat.uidx[units[p]] for p in order], [reads[p] for p in order],
                               [writes[p] for p in order], [x for x, _ in targets], [w for _, w in targets],
                               -1, n - 1, max_sweeps * max(1, len(order)))
    _write_expanded(e, dst, targets, ch)
    return dict(targets=len(targets), units=len(units), states=n + 1, unknown_values=unknown,
                values=len(targets) * (n + 1), unit_runs=getattr(nat.n, "last_expand_runs", None),
                seconds=round(time.time() - t0, 1))


def _fmt(t, w, code):
    if t is None:
        return ("x" if w == 1 else "b" + "x" * w + " ") + code
    if len(t) == 2:
        bits = format(t[1], f"0{w}b")[-w:]
    else:
        _, v, x, z = t
        bits = "".join("x" if (x >> i) & 1 else "z" if (z >> i) & 1 else "1" if (v >> i) & 1 else "0"
                       for i in reversed(range(w)))
    return (bits if w == 1 else "b" + bits + " ") + code


def _write_expanded(e, dst, targets, ch):
    src_path = e.vcd.path
    used = set(e.vcd.code_of.values())
    codes, i = [], 0
    for _ in targets:
        while True:
            c, j = "", i
            while True:
                c = chr(33 + j % 94) + c
                j //= 94
                if not j:
                    break
            i += 1
            c = "~~" + c                                    # clear of a simulator's short codes
            if c not in used:
                break
        codes.append(c)
    edges = e.vcd.edges
    inject = {}
    first_t = None
    with open(src_path) as f:
        for line in f:
            if line.startswith("#"):
                first_t = int(line[1:]); break
    for (name, w), code, changes in zip(targets, codes, ch):
        for k, t in changes:
            when = edges[k] if k >= 0 else (first_t or 0)
            inject.setdefault(when, []).append(_fmt(t, w, code))
    # header: the new variables under their scopes (names as the reader joins them)
    hdr = []
    for (name, w), code in zip(targets, codes):
        parts = name.split(".")
        for p in parts[:-1]:
            hdr.append(f"$scope module {p} $end\n")
        hdr.append(f"$var wire {w} {code} {parts[-1]} $end\n")
        hdr.extend("$upscope $end\n" for _ in parts[:-1])
    times = sorted(inject)
    ti = 0
    with open(src_path) as f, open(dst, "w") as g:
        for line in f:
            if line.startswith("$enddefinitions"):
                g.writelines(hdr)
                g.write(line)
                break
            g.write(line)
        for line in f:
            if line.startswith("#"):
                t = int(line[1:])
                while ti < len(times) and times[ti] < t:       # a state time with no recorded change
                    g.write(f"#{times[ti]}\n"); g.writelines(x + "\n" for x in inject[times[ti]]); ti += 1
                g.write(line)
                if ti < len(times) and times[ti] == t:
                    g.writelines(x + "\n" for x in inject[t]); ti += 1
                continue
            g.write(line)
        while ti < len(times):
            g.write(f"#{times[ti]}\n"); g.writelines(x + "\n" for x in inject[times[ti]]); ti += 1


def reduce_and_expand(s, vcd, out_dir):
    """Reduce recording `vcd` of session `s` to what chipctx needs, then expand it again.
    Returns (reduced path, expanded path, stats, full-recording engine, kept codes)."""
    full = s.engine(vcd, fresh_vcd=True)
    cls = classify(full)
    keep = {c for c, w in cls.items() if w}
    base = os.path.basename(vcd)[:-4]
    red, exp = os.path.join(out_dir, base + ".reduced.vcd"), os.path.join(out_dir, base + ".expanded.vcd")
    a, b = strip_vcd(vcd, red, keep)
    st = expand(s.engine(red, fresh_vcd=True), exp)
    st.update(codes=len(cls), kept=len(keep), bytes_full=a, bytes_reduced=b)
    return red, exp, st, full, keep


def compare(full, keep, exp_path):
    """Every signal the reduction dropped, at every state where the full recording has a 0/1 value:
    the expanded recording's value is exact, unknown (x) or a mismatch. `rel_*` counts the same over
    signals relevant to the spec. Returns (counts, first mismatches, dropped names)."""
    from chipctx.vcd import VCD
    ex = VCD(exp_path, clock=None)
    ex.set_clocks(full.vcd.clocks)
    ex.edges, ex.ncycles = full.vcd.edges, full.vcd.ncycles          # the same timeline
    if ex._w is not None:
        ex._w.set_edges(ex.edges)
    res = dict(exact=0, unknown=0, mismatch=0, absent=0, rel_exact=0, rel_unknown=0, rel_mismatch=0)
    bad = []
    names = sorted(n for n, c in full.vcd.code_of.items() if c not in keep)
    for n in names:
        rel = full.relevant(n)
        if not ex.has(n):
            res["absent"] += 1
            continue
        for k in range(-1, full.vcd.ncycles - 1):
            g = full.vcd.raw(n, k)
            if g is None or "x" in g or "z" in g:
                continue
            v = ex.raw(n, k)
            r = "unknown" if (v is None or "x" in v) else ("exact" if int(v, 2) == int(g, 2) else "mismatch")
            res[r] += 1
            if rel:
                res["rel_" + r] += 1
            if r == "mismatch" and len(bad) < 10:
                bad.append((n, k, g, v))
    return res, bad, names


def strip_session(s, out_dir):
    """reduce every recording of session `s` into out_dir; returns {vcd path: stats}"""
    os.makedirs(out_dir, exist_ok=True)
    out = {}
    for name, vcd in s.all_tests():
        e = s.engine(vcd, fresh_vcd=True)
        cls = classify(e)
        keep = {c for c, why in cls.items() if why}
        dst = os.path.join(out_dir, os.path.basename(vcd))
        a, b = strip_vcd(vcd, dst, keep)
        out[vcd] = dict(out=dst, codes=len(cls), kept=len(keep), bytes_in=a, bytes_out=b)
    return out


def main(argv=None):
    import argparse, json
    from chipctx.session import Session
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("case"); ap.add_argument("out_dir")
    ap.add_argument("--expand", action="store_true", help="also rebuild the dropped signals (<name>.expanded.vcd) "
                    "and check them against the full recording")
    a = ap.parse_args(argv)
    s = Session.from_case(a.case)
    if not a.expand:
        print(json.dumps(strip_session(s, a.out_dir), indent=1))
        return
    os.makedirs(a.out_dir, exist_ok=True)
    for name, vcd in s.all_tests():
        red, exp, st, full, keep = reduce_and_expand(s, vcd, a.out_dir)
        res, bad, _ = compare(full, keep, exp)
        print(json.dumps(dict(test=name, reduced=red, expanded=exp, **st, **res)))


if __name__ == "__main__":
    main()
