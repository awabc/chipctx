"""Golden cross-check of replay exactness (evaluation only): the true fix of a mutant IS the reference
design, so replaying it on the mutant's recording must reproduce the reference design's own recording of
the same stimulus, signal for signal, inside the replay's exact range."""
import os


def exactness(s, patched, target, test_vcd, golden_vcd, max_runs=3_000_000, past_end=False):
    """Ground truth without re-simulation: the true fix IS the reference design, so replaying it on the
    buggy recording must reproduce the reference design's own recording of the same test, signal for
    signal (every traced signal in the spec's cone of influence), over the replay's exact range.
    Returns the number of (signal, edge) mismatches. past_end: replay on past the end of the recording,
    as validation does under "after_recording": "hold" (chipctx/extend.py), and compare that part too."""
    from chipctx.validate import changed_lines, materialize
    from chipctx.vcd import VCD
    pt = materialize(patched)
    files = [pt if os.path.realpath(f) == os.path.realpath(target) else f for f in s.files]
    e = s.engine(test_vcd, files=files, fresh_vcd=True)
    gold = VCD(golden_vcd, clock=None); gold.set_clocks(e.clocks())
    gold.early = {gold.code_of[n] for n, c in e.vcd.code_of.items() if c in e.vcd.early and n in gold.code_of}
    from chipctx.validate import patch_units
    units, problems = patch_units(s, e, {pt: changed_lines(target, pt)})
    if problems or not units:
        return dict(skipped="nothing to replay (no unit changes semantics, or the patch removes a read driver)")
    n_rec = e.vcd.ncycles
    if past_end:
        from chipctx import extend
        path, problems = extend.extended_recording(e, getattr(s, "extend_edges", None) or max(4 * n_rec, 2000))
        if problems:
            return dict(skipped=f"cannot extend the recording: {problems[0]}")
        e = s.engine(path, files=files, fresh_vcd=True)
        units, _ = patch_units(s, e, {pt: changed_lines(target, pt)})
        e.full_from = n_rec
        max_runs += 4 * len(e.units) * (e.vcd.ncycles - n_rec)
    ch = e.replay({}, e.vcd.ncycles - 1, always=units, k_start=-1, max_runs=max_runs)
    through = e.replayed_through if e.finished_at is None else min(e.replayed_through, e.finished_at - 1)
    through = min(through, e.vcd.ncycles - 2, gold.ncycles - 2)   # a recording's final state has no successor edge
    names = [n for n in e.vcd.code_of if n in gold.code_of and not e.is_automatic(n) and e.relevant(n)]
    bad, first = 0, None
    for k in range(0, through + 1):
        chk = ch.get(k, {})
        for n in names:
            g = gold.raw(n, k)
            if g is None or "x" in g:
                continue
            v = chk.get(n)
            if v is None:
                r = e.vcd.raw(n, k)
                if r is None or r == g or "x" in r:
                    continue
                bad += 1
            else:
                try:
                    if e._bits(v)[1] == int(g, 2):
                        continue
                except Exception:
                    continue
                bad += 1
            if first is None:
                first = (n, k)
    return dict(edges=through + 1, signals=len(names), mismatches=bad, first=first, horizon=e.horizon,
                recorded_edges=n_rec, golden_edges=gold.ncycles)
