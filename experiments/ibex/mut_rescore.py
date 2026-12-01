"""Rescore every killed mutant from its kept artifacts (sources, .vc, failing VCD) with the
current engine, so all mutants are measured by one code version.

  python3 experiments/ibex/mut_rescore.py [NPROC]
"""
import glob, json, os, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "ext")))
R = f"{ROOT}/results/mut"


def one(rec):
    keep = f"{EXT}/mutkeep/{rec['id']}"
    if not os.path.exists(f"{keep}/fail.vcd"):
        return rec["id"], "no artifacts"
    out = []
    for mode, extra in [("why", ["--prune", "--symptom", "iface"]), ("repair", ["--repair", "--order", "surprise"])]:
        r = subprocess.run([sys.executable, f"{ROOT}/dyn_eval.py", "--build", f"{keep}/build", "--vcd", f"{keep}/fail.vcd",
                            "--elf", rec["prog_path"], "--fix", f"{rec['file']}:{rec['line']}",
                            "--out", f"{R}/{rec['id']}_{mode}.json"] + extra, capture_output=True, text=True, timeout=3600)
        out.append(f"{mode}:{'ok' if r.returncode == 0 else 'ERR ' + r.stderr[-200:]}")
    return rec["id"], " ".join(out)


if __name__ == "__main__":
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 4
    recs = [json.load(open(f)) for f in sorted(glob.glob(f"{R}/m???.json"))]
    recs = [r for r in recs if r["status"] == "killed"]
    with ThreadPoolExecutor(n) as ex:
        for i, msg in ex.map(one, recs):
            print(i, msg, flush=True)
