"""Summarize Ethernet benchmark v2 (results/eth2): reference-free patch validation and localization.
  python3 experiments/eth/eth2_summary.py"""
import collections, glob, json, math, os, statistics
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
R = os.path.join(ROOT, "results", "eth2")


def geo(xs):
    xs = [max(1, x) for x in xs]
    return math.exp(sum(map(math.log, xs)) / len(xs)) if xs else float("nan")


def main():
    kills = json.load(open(f"{R}/kills.json"))
    st = collections.Counter(v["status"] for v in kills.values())
    print(f"mutants: {len(kills)}  killed by the spec: {st['killed']}  survived: {st['survived']}  build fail: {st['build_or_run_fail']}")
    print("  failing test:", dict(collections.Counter(v.get("failing_test") for v in kills.values() if v["status"] == "killed")))
    V = [json.load(open(f)) for f in sorted(glob.glob(f"{R}/validate/e*.json"))]
    print(f"\npatch validation (n = {len(V)} killed mutants)")
    for name in ("true", "wrong", "unpatched", "overfit_ops", "overfit_nonin"):
        rs = [v["patches"][name] for v in V if name in v["patches"]]
        if not rs:
            continue
        c = collections.Counter(r["verdict"] for r in rs)
        secs = [r["seconds"] for r in rs]
        print(f"  {name:14s} n={len(rs):3d}  " + "  ".join(f"{k}={c[k]}" for k in sorted(c)) +
              f"   median {statistics.median(secs):.1f}s")
        for verdict in ("REJECTED", "CERTIFIED"):
            ss = [r["seconds"] for r in rs if r["verdict"] == verdict]
            if ss:
                print(f"      {verdict:9s} median {statistics.median(ss):.1f}s  max {max(ss):.1f}s")
    ex = [v["patches"]["true"]["exactness"] for v in V if "mismatches" in v["patches"].get("true", {}).get("exactness", {})]
    if ex:
        bad = [x for x in ex if x["mismatches"]]
        print(f"  exactness (true fix replay vs the reference design's own recording, signals in the spec's cone): "
              f"{len(ex) - len(bad)}/{len(ex)} with 0 mismatches over {sum(x['edges'] for x in ex)} edges x signals checked"
              + (f"; mismatching: {[(v['id'], x['mismatches']) for v, x in zip(V, ex) if x['mismatches']]}" if bad else ""))
    opens = [(v["id"], v["patches"]["true"]["tests"]) for v in V if v["patches"].get("true", {}).get("verdict") == "OPEN"]
    if opens:
        hz = [min((t.get("horizon") or 10**9) for t in tests.values() if t["verdict"] == "open") for _, tests in opens]
        print(f"  true-fix OPEN: {len(opens)} (horizon edge median {statistics.median(hz)}); reasons:",
              dict(collections.Counter(next(t.get('reason', '')[:40] for t in tests.values() if t['verdict'] == 'open') for _, tests in opens)))
    S = [json.load(open(f)) for f in sorted(glob.glob(f"{R}/resim/e*.json"))]
    if S:
        rows = [(x["id"], n, p) for x in S for n, p in x["patches"].items()]
        dec = [r for r in rows if r[2]["agree"] is not None]
        bad = [(i, n, p["replay"], p["resim"]) for i, n, p in dec if not p["agree"]]
        print(f"\nground truth by re-simulation (Verilator rebuild + 4 tests), {len(S)} mutants, {len(rows)} patches:")
        print(f"  REJECTED/CERTIFIED verdicts that agree with re-simulation: {len(dec) - len(bad)}/{len(dec)}" + (f"  DISAGREE: {bad}" if bad else ""))
        op = [(i, n, p["resim"]) for i, n, p in rows if p["agree"] is None]
        print(f"  OPEN verdicts decided by re-simulation: {len(op)}: " + ", ".join(f"{i} {n} -> {r}" for i, n, r in op))
        rs = [p["resim_seconds"] for _, _, p in rows]
        print(f"  re-simulation time: median {statistics.median(rs):.0f}s (build + 4 runs)")
    L = [json.load(open(f)) for f in sorted(glob.glob(f"{R}/localize/e*.json"))]
    if L:
        print(f"\nlocalization: tokens until the mutated line is visible (n = {len(L)}); hits = reached the line")
        rows = [("checker (no reference)", "checker"), ("golden diff", "golden")]
        for label, key in rows:
            for meth, f in (("counterfactual tree", lambda r: r["repair"]["tree_tokens_until_fix"]),
                            ("why-slice", lambda r: r["why"]["tokens_until_fix"]),
                            ("static cone k=2", lambda r: r["static"]["k2"])):
                vals = [f(x[key]) for x in L if key in x]
                hits = [v for v in vals if v is not None]
                print(f"  {label:24s} {meth:20s} hits {len(hits):2d}/{len(L)}  geomean of hits {geo(hits):7.0f}")
        no_sym = [x["id"] for x in L if not x.get("checker")]
        print("  no signal-level checker symptom:", no_sym)
        print("  fix-file oracle geomean:", round(geo([x["oracle_file"] for x in L])), " design:", L[0]["design_tokens"])


if __name__ == "__main__":
    main()
