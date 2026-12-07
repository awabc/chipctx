"""Replay past the end of the recording (chipctx/extend.py) on every Ibex mutant patch.

Every patch in results/ibex2/validate is validated again with "after_recording": "hold" (after reset
the simple system's only outside inputs are its clock and reset, driven by the Verilator harness: the
clock keeps toggling and reset stays released). Verdicts that were decided before must not change. For
true fixes, the replay (including the part past the end) is compared signal for signal with a real
recording of the reference design running the same program (chipctx.crosscheck.exactness).

  python3 experiments/ibex/past_end.py WORKER NWORKERS     -> results/ibex2/past_end_<worker>.jsonl
  python3 experiments/ibex/past_end.py summary              -> the table in docs/past-the-end.md"""
import glob, json, os, sys, time
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT); sys.path.insert(0, HERE)
import ibex2_validate as iv
from chipctx.validate import validate_patch
from chipctx.crosscheck import exactness

EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))


def golden(prog):
    """a real recording of the reference design (same configuration as the mutants) running `prog`"""
    name = "zcmp_fixed_wb1.vcd" if prog == "zcmp_lost.elf" else f"rand_fixed_{prog[:-4]}.vcd"
    p = os.path.join(EXT, "vcd", name)
    return p if os.path.exists(p) else None


def main(wid, nw):
    out = open(os.path.join(ROOT, "results", "ibex2", f"past_end_{wid}.jsonl"), "w")
    for path in sorted(glob.glob(os.path.join(ROOT, "results", "ibex2", "validate", "*.json")))[wid::nw]:
        rec = json.load(open(path))
        mid = os.path.basename(path)[:-5]
        m = json.load(open(os.path.join(ROOT, "results", "mut", f"{mid}.json")))
        s, _ = iv.session(mid, m)
        s.after_recording = "hold"
        for name, r0 in rec["patches"].items():
            pf = glob.glob(os.path.join(EXT, "ibex2_patches", mid, f"{name}__*"))[0]
            tgt = next(f for f in s.files if os.path.basename(f) == os.path.basename(pf).split("__", 1)[1])
            t0 = time.time()
            r = validate_patch(s, pf, target=tgt, max_runs=600_000)
            t = r["tests"]["failing"]
            row = dict(id=mid, patch=name, verdict=r["verdict"], before=r0["verdict"], seconds=round(time.time() - t0, 2),
                       edges=t.get("edges"), finished_at=t.get("finished_at"), past_end="assumes" in t,
                       reason=t.get("reason"), failure=(t.get("failure") or {}).get("msg"))
            g = golden(m["prog"])
            if name == "true" and g and r["verdict"] != "INVALID":
                row["exactness"] = exactness(s, pf, tgt, s.failing_vcd, g, max_runs=600_000, past_end=True)
            out.write(json.dumps(row, default=str) + "\n"); out.flush()
            print(json.dumps(row, default=str), flush=True)


def summary():
    import collections, statistics
    rows = [json.loads(l) for p in sorted(glob.glob(os.path.join(ROOT, "results", "ibex2", "past_end_[0-9]*.jsonl")))
            for l in open(p)]
    print(f"{len(rows)} patches of {len({r['id'] for r in rows})} mutants")
    for name in ("true", "wrong"):
        rs = [r for r in rows if r["patch"] == name]
        print(f"  {name:5}  before: {dict(collections.Counter(r['before'] for r in rs))}  now: {dict(collections.Counter(r['verdict'] for r in rs))}")
    changed = [r for r in rows if r["before"] != "OPEN" and r["verdict"] != r["before"]]
    print("  decided verdicts that changed (must be none):", [(r["id"], r["patch"]) for r in changed])
    opened = [r for r in rows if r["before"] == "OPEN"]
    print(f"  were OPEN: {len(opened)}; decided past the end of the recording: {sum(r['verdict'] != 'OPEN' for r in opened)};"
          f" median {statistics.median(r['seconds'] for r in opened if r['verdict'] != 'OPEN')} s")
    for r in opened:
        ex = r.get("exactness") or {}
        print(f"    {r['id']} {r['patch']:5} {r['verdict']:9} recording {r['edges']} edges, patched run ends at "
              f"{r['finished_at']}; vs real reference recording: {ex.get('mismatches', '-')} mismatches / {ex.get('edges', '-')} edges"
              + (f"; {r['reason']}" if r['verdict'] == 'OPEN' else "") + (f"; {r['failure']}" if r['failure'] else ""))
    ex = [r for r in rows if r.get("exactness") and "mismatches" in r["exactness"]]
    print(f"  true fixes vs real recordings of the reference design: {len(ex)}, "
          f"{sum(r['exactness']['mismatches'] == 0 for r in ex)} with 0 mismatches, "
          f"mismatching: {[(r['id'], r['exactness']['mismatches']) for r in ex if r['exactness']['mismatches']]}")


if __name__ == "__main__":
    summary() if sys.argv[1] == "summary" else main(int(sys.argv[1]), int(sys.argv[2]))
