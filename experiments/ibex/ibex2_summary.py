"""Summarize Ibex reference-free patch validation (results/ibex2).  python3 experiments/ibex/ibex2_summary.py"""
import collections, glob, json, os, statistics
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))


def main():
    V = [json.load(open(f)) for f in sorted(glob.glob(os.path.join(ROOT, "results", "ibex2", "validate", "m*.json")))]
    print(f"Ibex mutants validated: {len(V)} (spec = ISA model on replayed RVFI; whole simple system replayed)")
    for name in ("true", "wrong"):
        rs = [v["patches"][name] for v in V if name in v["patches"]]
        c = collections.Counter(r["verdict"] for r in rs)
        print(f"  {name:6s} n={len(rs):3d}  " + "  ".join(f"{k}={c[k]}" for k in sorted(c)))
        for verdict in sorted(c):
            ss = [r["seconds"] for r in rs if r["verdict"] == verdict]
            print(f"      {verdict:9s} median {statistics.median(ss):6.1f}s  max {max(ss):6.1f}s")
        reasons = collections.Counter((r["tests"]["failing"].get("reason") or "")[:60] for r in rs if r["verdict"] == "OPEN")
        if reasons:
            print("      OPEN reasons:", dict(reasons))
    ex = [(v["id"], v["patches"]["true"]["exactness"]) for v in V if "mismatches" in v["patches"].get("true", {}).get("exactness", {})]
    if ex:
        bad = [(i, x["mismatches"], x["first"]) for i, x in ex if x["mismatches"]]
        print(f"  exactness vs real recordings of the reference design (random programs): "
              f"{len(ex) - len(bad)}/{len(ex)} with 0 mismatches in the spec's cone, {sum(x['edges'] for _, x in ex)} edges"
              + (f"; mismatching: {bad}" if bad else ""))
    rej_true = [v["id"] for v in V if v["patches"].get("true", {}).get("verdict") == "REJECTED"]
    print("  true fixes rejected (must be none):", rej_true)


if __name__ == "__main__":
    main()
