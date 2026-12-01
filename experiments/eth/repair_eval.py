"""Automatic localization-by-validated-repair on Ethernet-MAC mutants, two template families.
  python3 experiments/eth/repair_eval.py FAMILY NPROC     (FAMILY = ops | nonin)"""
import glob, json, os, sys, statistics
from concurrent.futures import ProcessPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
from chipctx.repair_search import search
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext"))); GOLD = f"{EXT}/eth/golden/sim.vcd"; OUT = f"{ROOT}/results/ethrepair"


def one(args):
    rec, fam = args
    d = f"{EXT}/ethmut/{rec['id']}"
    o = f"{OUT}/{rec['id']}_{fam}.json"
    if os.path.exists(o):
        return json.load(open(o))
    files = [l.strip() for l in open(f"{d}/files.f") if l.strip()]
    ref = [l.strip() for l in open(f"{HERE}/files_golden.f") if l.strip()]
    r = search(files, "eth_mac_10g_fifo", "tb.dut", GOLD, f"{d}/sim/sim.vcd", ref, (fam,),
               max_lines=15, max_checks=120 if fam == "nonin" else 200, workdir=f"/tmp/chipctx_repair_{rec['id']}_{fam}")
    r.update(id=rec["id"], op=rec["op"], true_line=rec["line"], true_file=os.path.basename(rec["file"]))
    r["at_true_line"] = bool(r.get("found") and r["file"] == r["true_file"] and r["line"] == rec["line"])
    json.dump(r, open(o, "w"), indent=1)
    return r


if __name__ == "__main__":
    fam, n = sys.argv[1], int(sys.argv[2])
    os.makedirs(OUT, exist_ok=True)
    recs = [json.load(open(f)) for f in sorted(glob.glob(f"{ROOT}/results/ethmut/e???.json"))]
    recs = [r for r in recs if r["status"] == "killed"]
    with ProcessPoolExecutor(n) as ex:
        res = list(ex.map(one, [(r, fam) for r in recs]))
    f = [r for r in res if r.get("found")]
    print(f"[{fam}] validated fix found: {len(f)}/{len(res)} | at the mutated line: {sum(r['at_true_line'] for r in res)} | "
          f"median checks {statistics.median([r['checks'] for r in f]) if f else None} | "
          f"median seconds {statistics.median([r['seconds'] for r in f]) if f else None} | "
          f"median statement rank {statistics.median([r['rank'] for r in f]) if f else None}")
    for r in f:
        if not r["at_true_line"]:
            print("  alternative fix:", r["id"], r["file"], r["line"], "->", r["edit"][:90], "| true line", r["true_line"])
