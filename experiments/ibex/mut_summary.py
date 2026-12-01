"""Aggregate mutation-analysis results (results/mut/*.json).

Per killed mutant, tokens until the mutated line is visible for each method. A method that
never reaches it is charged the full design (the agent falls back to reading everything).
"""
import glob, json, math, os, statistics, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
from chipctx.slice import file_tokens

EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "ext")))
R = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "results", "mut")


def geo(xs):
    xs = [max(1, x) for x in xs]
    return math.exp(sum(map(math.log, xs)) / len(xs)) if xs else float("nan")


def main():
    recs = [json.load(open(f)) for f in sorted(glob.glob(f"{R}/m???.json"))]
    status = {}
    for r in recs:
        status[r["status"]] = status.get(r["status"], 0) + 1
    rows = []
    for r in recs:
        if r["status"] != "killed":
            continue
        try:
            w = json.load(open(f"{R}/{r['id']}_why.json")); p = json.load(open(f"{R}/{r['id']}_repair.json"))
        except FileNotFoundError:
            continue
        if not p.get("fix_drivers"):
            continue
        D = p["design_tokens"]
        src = glob.glob(f"{EXT}/mutkeep/{r['id']}/build/**/{r['file']}", recursive=True)
        oracle = file_tokens(src[0]) if src else None
        st = [p["static"][k]["tokens_until_fix"] for k in ("k1", "k2", "k3")]
        static = next((x for x in st if x is not None), None)
        row = dict(id=r["id"], op=r["op"], file=os.path.basename(r["file"]), design=D, oracle_file=oracle,
                   static=static, why=w["why"]["tokens_until_fix"], repair_src=p["why"]["tokens_until_fix"],
                   tree=p["why"].get("tree_tokens_until_fix"), search=p["why"].get("search_tokens_until_fix"),
                   cyc=p["why"].get("fix_cycle_back"))
        rows.append(row)
    print("status:", status, "| scored killed mutants:", len(rows))
    if not rows:
        return
    D = statistics.median(r["design"] for r in rows)
    print(f"{'method':14} {'found':>7} {'median':>8} {'geomean':>8}  (misses charged full design)")
    for m in ["static", "why", "repair_src", "tree", "search", "oracle_file"]:
        vals = [r[m] if r[m] is not None else r["design"] for r in rows]
        found = sum(r[m] is not None for r in rows)
        print(f"{m:14} {found:>3}/{len(rows):<3} {statistics.median(vals):8.0f} {geo(vals):8.0f}")
    # hybrid: read the counterfactual tree up to budget B; if the bug is not localized by then,
    # continue with the why-slice (then the static cone). Misses cost the full design.
    for B in (1000, 2000, 4000):
        vals, found = [], 0
        for r in rows:
            if r["tree"] is not None and r["tree"] <= B:
                vals.append(r["tree"]); found += 1
            elif r["why"] is not None:
                vals.append(B + r["why"]); found += 1
            elif r["static"] is not None:
                vals.append(B + r["static"]); found += 1
            else:
                vals.append(r["design"])
        print(f"{'hybrid B=' + str(B):14} {found:>3}/{len(rows):<3} {statistics.median(vals):8.0f} {geo(vals):8.0f}")
    t_vs_o = [r for r in rows if r["tree"] is not None and r["oracle_file"]]
    print(f"tree beats the fix-file oracle on {sum(r['tree'] < r['oracle_file'] for r in t_vs_o)}/{len(rows)}; "
          f"tree beats static on {sum((r['tree'] or 1e9) < (r['static'] or 1e9) for r in rows)}/{len(rows)}")
    print(f"design median {D:.0f} tok")
    json.dump(rows, open(f"{R}/summary_rows.json", "w"), indent=1)
    for r in rows:
        print(f"  {r['id']} {r['op']:9} {r['file'][:24]:24} static={r['static']} why={r['why']} repair={r['repair_src']} "
              f"tree={r['tree']} oracle={r['oracle_file']} cyc={r['cyc']}")


if __name__ == "__main__":
    main()
