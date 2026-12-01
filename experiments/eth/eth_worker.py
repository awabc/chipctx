"""Ethernet MAC mutants, benchmark v1 (testbench tb_eth_v1.sv, golden-diff reference): build, diff against
the golden run, explain (dyn_generic). Benchmark v2: eth2_*.py.
  python3 experiments/eth/eth_worker.py WID NW"""
import json, os, shutil, subprocess, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT); sys.path.insert(0, os.path.join(ROOT, "experiments", "ibex"))
from mutate import apply_copy
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))
OUT = f"{ROOT}/results/ethmut"; GOLD = f"{EXT}/eth/golden/sim.vcd"


def main(wid, nw):
    os.makedirs(OUT, exist_ok=True)
    files = [l.strip() for l in open(f"{HERE}/files_golden.f") if l.strip()]
    for m in [json.loads(l) for l in open(f"{HERE}/mutants.jsonl")][wid::nw]:
        rp = f"{OUT}/{m['id']}.json"
        if os.path.exists(rp):
            continue
        d = f"{EXT}/ethmut/{m['id']}"
        shutil.rmtree(d, ignore_errors=True)
        q = apply_copy(m, f"{d}/src")
        fl = f"{d}/files.f"
        open(fl, "w").write("\n".join(q if f == m["file"] else f for f in files) + "\n")
        rec = dict(m, mutated_file=q)
        r = subprocess.run([f"{HERE}/build.sh", fl, f"{d}/sim", f"{HERE}/tb_eth_v1.sv"], capture_output=True, text=True,
                           env=dict(os.environ, JOBS="4"))     # v1 testbench: reproduces results/ethmut
        vcd = f"{d}/sim/sim.vcd"
        if not os.path.exists(vcd):
            rec["status"] = "build_or_run_fail"
        else:
            o = f"{OUT}/{m['id']}_eval.json"
            rr = subprocess.run([sys.executable, f"{ROOT}/experiments/dyn/dyn_generic.py", "--filelist", fl, "--top", "eth_mac_10g_fifo",
                                 "--golden", GOLD, "--vcd", vcd, "--fix", f"{os.path.basename(q)}:{m['line']}", "--out", o],
                                capture_output=True, text=True, timeout=3600)
            if rr.returncode:
                rec["status"] = "eval_error"; rec["err"] = rr.stderr[-800:]
            elif not os.path.exists(o):
                rec["status"] = "survived"
            else:
                rec["status"] = "killed"
        shutil.rmtree(f"{d}/sim/obj", ignore_errors=True)       # keep sources + VCD for rescoring
        json.dump(rec, open(rp, "w"), indent=1)
        print(m["id"], rec["status"], flush=True)


if __name__ == "__main__":
    main(int(sys.argv[1]), int(sys.argv[2]))
