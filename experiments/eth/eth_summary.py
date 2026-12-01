"""Rescore (optional) and summarize Ethernet-MAC mutants.
  python3 experiments/eth/eth_summary.py [--rescore N]"""
import glob, json, math, os, statistics, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext"))); R = f"{ROOT}/results/ethmut"; GOLD = f"{EXT}/eth/golden/sim.vcd"


def geo(xs):
    xs = [max(1, x) for x in xs]
    return math.exp(sum(map(math.log, xs)) / len(xs))


def rescore(rec):
    d = f"{EXT}/ethmut/{rec['id']}"
    o = f"{R}/{rec['id']}_eval.json"
    r = subprocess.run([sys.executable, f"{ROOT}/experiments/dyn/dyn_generic.py", "--filelist", f"{d}/files.f", "--top", "eth_mac_10g_fifo",
                        "--golden", GOLD, "--vcd", f"{d}/sim/sim.vcd", "--fix", f"{os.path.basename(rec['mutated_file'])}:{rec['line']}",
                        "--out", o], capture_output=True, text=True, timeout=3600)
    return rec["id"], r.returncode


def main():
    recs = [json.load(open(f)) for f in sorted(glob.glob(f"{R}/e???.json"))]
    if "--rescore" in sys.argv:
        n = int(sys.argv[sys.argv.index("--rescore") + 1])
        with ThreadPoolExecutor(n) as ex:
            for i, rc in ex.map(rescore, [r for r in recs if r["status"] == "killed"]):
                if rc:
                    print("rescore failed", i)
    st = {}
    for r in recs:
        st[r["status"]] = st.get(r["status"], 0) + 1
    rows = []
    for r in recs:
        if r["status"] != "killed" or not os.path.exists(f"{R}/{r['id']}_eval.json"):
            continue
        e = json.load(open(f"{R}/{r['id']}_eval.json"))
        if not e.get("fix_drivers"):
            continue
        static = next((e["static"][k] for k in ("k1", "k2", "k3", "k4") if e["static"][k] is not None), None)
        rows.append(dict(id=r["id"], op=r["op"], file=os.path.basename(r["file"]), design=e["design_tokens"],
                         static=static, why=e["why"]["tokens_until_fix"], repair=e["repair"]["tokens_until_fix"],
                         tree=e["repair"]["tree_tokens_until_fix"], search=e["repair"].get("search_tokens_until_fix"),
                         oracle=e["oracle_file"]))
    print("status:", st, "| scored:", len(rows), "| design tokens:", rows[0]["design"] if rows else None)
    print(f"{'method':12} {'found':>7} {'median':>8} {'geomean':>8}")
    for m in ["static", "why", "repair", "tree", "search", "oracle"]:
        vals = [x[m] if x[m] is not None else x["design"] for x in rows]
        print(f"{m:12} {sum(x[m] is not None for x in rows):>3}/{len(rows):<3} {statistics.median(vals):8.0f} {geo(vals):8.0f}")
    for B in (500, 1000, 2000):
        vals = []
        for x in rows:
            if x["tree"] is not None and x["tree"] <= B:
                vals.append(x["tree"])
            elif x["why"] is not None:
                vals.append(B + x["why"])
            elif x["static"] is not None:
                vals.append(B + x["static"])
            else:
                vals.append(x["design"])
        print(f"{'hybrid B=' + str(B):12} {'':>7} {statistics.median(vals):8.0f} {geo(vals):8.0f}")
    json.dump(rows, open(f"{R}/summary_rows.json", "w"), indent=1)


if __name__ == "__main__":
    main()
