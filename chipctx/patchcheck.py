"""Validate a candidate RTL patch against a recorded failing run, without recompiling or
re-simulating the design: re-execute the patched statements at every cycle on the recorded
values, propagate only what changes, and compare the outputs with the reference.

  python -m chipctx.patchcheck --filelist F --top TOP --vcd-prefix tb.dut --golden g.vcd --vcd fail.vcd \
        --patch <file.v> [--patch-for <original file in the list>] [--horizon 40]
"""
import argparse, difflib, json, os, sys, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from chipctx.graph import build_graph
from chipctx.vcd import VCD
from chipctx.dyn import Engine


def changed_lines(orig, new):
    a, b = open(orig, errors="ignore").read().split("\n"), open(new, errors="ignore").read().split("\n")
    out = set()
    for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b).get_opcodes():
        if tag != "equal":
            out |= set(range(j1 + 1, max(j2, j1 + 1) + 1))
    return out


def first_output_divergence(outs, gold, fail, lo=0):
    for k in range(lo, min(gold.ncycles, fail.ncycles)):
        for o in outs:
            a, b = gold.raw(o, k), fail.raw(o, k)
            if a is not None and b is not None and a != b and "x" not in a:
                return k
    return None


def check_patch(files, top, prefix, golden, failing, patch, patch_for, horizon=40, defines=()):
    t0 = time.time()
    pfiles = [patch if os.path.realpath(f) == os.path.realpath(patch_for) else f for f in files]
    g = build_graph(top, pfiles, [], list(defines), {}, field_sensitive=False)
    gold, fail = VCD(golden, clock=None), VCD(failing, clock=None)
    for v in (gold, fail):
        v.alias(prefix, top)
    e = Engine(g, fail); e.dut_path = top
    for v in (gold, fail):
        v.set_clocks(e.clocks())
    e.mark_inputs_early(others=[gold])
    outs = [k2 for _, d, k2 in g.instances[top]["ports"] if d == "Out" and k2]
    ins = [k2 for _, d, k2 in g.instances[top]["ports"] if d == "In" and k2]
    k0 = first_output_divergence(outs, gold, fail)
    # the testbench reacts to the DUT: once the recorded inputs of the two runs differ, the
    # failing run's inputs no longer describe the reference scenario -> compare only before that
    k_in = first_output_divergence(ins, gold, fail)
    if k_in is None:
        k_in = min(gold.ncycles, fail.ncycles)
    lines = changed_lines(patch_for, patch)
    always = e.patched_units(patch, lines)
    if not always:
        return dict(ok=False, reason="patch touches no executable statement")
    k_end = min(k0 + horizon, fail.ncycles - 1, k_in - 1)
    # (no early stop here: on the failing run the corrected design is SUPPOSED to change outputs)
    ch = e.replay({}, k_end, always=always, k_start=0, max_runs=400000)
    bad = []
    for k in range(0, k_end + 1):
        for o in outs:
            gv = gold.raw(o, k)
            if gv is None or "x" in gv:
                continue
            rv = e.replayed(ch, o, k)
            if rv is None or Engine._bits(rv)[1] != int(gv, 2):
                bad.append((o[len(top) + 1:], k))
                break
        if len(bad) >= 3:
            break
    return dict(ok=not bad, first_mismatch=bad[:3], symptom_edge=k0, input_divergence_edge=k_in, checked_through=k_end, patched_units=len(always),
                changed_values=sum(len(v) for v in ch.values()), runs=e.stats["replay_runs"], seconds=round(time.time() - t0, 1))


def check_on_reference(ref_files, top, prefix, golden, candidate, cand_for, defines=()):
    """(B) Re-execute the statements where the candidate differs from the reference design on the
    reference run (its testbench inputs are consistent with correct behaviour) for the whole run;
    every output must reproduce the recording."""
    t0 = time.time()
    pfiles = [candidate if os.path.realpath(f) == os.path.realpath(cand_for) else f for f in ref_files]
    g = build_graph(top, pfiles, [], list(defines), {}, field_sensitive=False)
    gold = VCD(golden, clock=None); gold.alias(prefix, top)
    e = Engine(g, gold); e.dut_path = top
    gold.set_clocks(e.clocks()); e.mark_inputs_early()
    outs = [k2 for _, d, k2 in g.instances[top]["ports"] if d == "Out" and k2]
    lines = changed_lines(cand_for, candidate)
    always = e.patched_units(candidate, lines)
    if not lines:
        return dict(ok=True, reason="identical to the reference design", seconds=round(time.time() - t0, 1))
    if not always:
        return dict(ok=False, reason="patch touches no executable statement")
    ch = e.replay({}, gold.ncycles - 1, always=always, k_start=0, max_runs=400000, stop_keys=set(outs))
    if e.stats["replay_runs"] >= 400000 and not any(o in ch[k] for k in ch for o in outs):
        return dict(ok=False, reason="replay budget exhausted (patch changes too much internal state)",
                    seconds=round(time.time() - t0, 1))
    bad = [(o[len(top) + 1:], k) for k in sorted(ch) for o in outs if o in ch[k]][:3]
    return dict(ok=not bad, first_mismatch=bad, checked_through=gold.ncycles - 1, patched_units=len(always),
                changed_values=sum(len(v) for v in ch.values()), seconds=round(time.time() - t0, 1))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--filelist", required=True); ap.add_argument("--top", required=True)
    ap.add_argument("--vcd-prefix", default="tb.dut"); ap.add_argument("--golden", required=True)
    ap.add_argument("--vcd", required=True); ap.add_argument("--patch", required=True)
    ap.add_argument("--patch-for"); ap.add_argument("--horizon", type=int, default=40)
    ap.add_argument("--define", action="append", default=[])
    a = ap.parse_args()
    from chipctx.reference import read_filelist
    files = read_filelist(a.filelist)
    pf = a.patch_for or next(f for f in files if os.path.basename(f) == os.path.basename(a.patch))
    print(json.dumps(check_patch(files, a.top, a.vcd_prefix, a.golden, a.vcd, a.patch, pf, a.horizon, a.define), indent=1))


if __name__ == "__main__":
    main()
