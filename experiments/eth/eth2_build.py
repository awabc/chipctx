"""Ethernet benchmark v2: build every mutant against testbench v2 (tb_eth.sv) and record four tests:
sim (default seed), seed2, seed3 and inj (+errinj=00a50a52). Keeps sources, VCDs and the simulator
binary (to re-run), drops the C++ objects.
  python3 experiments/eth/eth2_build.py WID NW      (or: golden)"""
import json, os, shutil, subprocess, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT); sys.path.insert(0, os.path.join(ROOT, "experiments", "ibex"))
from mutate import apply_copy
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))
OUT = f"{EXT}/eth2"
TESTS = [("seed2", ["+verilator+seed+2"]), ("seed3", ["+verilator+seed+3"]), ("inj", ["+errinj=00a50a52"])]


def build_and_run(fl, d):
    subprocess.run([f"{HERE}/build.sh", fl, d], capture_output=True, text=True, env=dict(os.environ, JOBS="2"))
    if not os.path.exists(f"{d}/obj/tbsim"):
        return False
    for name, args in TESTS:
        subprocess.run([f"{HERE}/run.sh", d, name] + args, capture_output=True)
    shutil.move(f"{d}/obj/tbsim", f"{d}/tbsim")
    shutil.rmtree(f"{d}/obj", ignore_errors=True)
    os.makedirs(f"{d}/obj"); shutil.move(f"{d}/tbsim", f"{d}/obj/tbsim")
    return os.path.exists(f"{d}/sim.vcd")


def main(wid, nw):
    files = [l.strip() for l in open(f"{HERE}/files_golden.f") if l.strip()]
    for m in [json.loads(l) for l in open(f"{HERE}/mutants.jsonl")][wid::nw]:
        d = f"{OUT}/mut/{m['id']}"
        if os.path.exists(f"{d}/done.json"):
            continue
        shutil.rmtree(d, ignore_errors=True)
        q = apply_copy(m, f"{d}/src")
        fl = f"{d}/files.f"
        open(fl, "w").write("\n".join(q if f == m["file"] else f for f in files) + "\n")
        ok = build_and_run(fl, d)
        json.dump(dict(m, mutated_file=q, built=ok), open(f"{d}/done.json", "w"), indent=1)
        print(m["id"], "ok" if ok else "BUILD/RUN FAIL", flush=True)


if __name__ == "__main__":
    if sys.argv[1] == "golden":
        d = f"{OUT}/golden"
        print("golden", build_and_run(f"{HERE}/files_golden.f", d))
    else:
        main(int(sys.argv[1]), int(sys.argv[2]))
