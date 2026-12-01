"""Run a slice of the mutant list: build, kill-check against the ISS on every program,
and for killed mutants run dyn_eval (why-slice and value replacement).

  python3 experiments/ibex/mut_worker.py WORKER_ID NWORKERS
"""
import json, os, shutil, subprocess, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
from chipctx.vcd import VCD
from chipctx.symptom import first_divergence

EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "ext")))
BASE = "6418433401"
PROGS = [f"{HERE}/zcmp_lost.elf"] + [f"{HERE}/rand/p{i}.elf" for i in range(1, 13)]
OUT = f"{ROOT}/results/mut"


def sh(cmd, **kw):
    return subprocess.run(cmd, shell=True, capture_output=True, text=True, **kw)


def main(wid, nw):
    os.makedirs(OUT, exist_ok=True)
    wt = f"{EXT}/wt_mut{wid}"
    if not os.path.isdir(wt):
        sh(f"git -C {EXT}/ibex worktree add -q --detach {wt} {BASE}")
    M = [json.loads(l) for l in open(f"{HERE}/mutants.jsonl")]
    for m in M[wid::nw]:
        res_path = f"{OUT}/{m['id']}.json"
        if os.path.exists(res_path):
            continue
        sh(f"git -C {wt} checkout -q -- rtl && git -C {wt} checkout -q {BASE}")
        sys.path.insert(0, HERE)
        from mutate import apply
        rec = dict(m)
        rec["after"] = apply(wt, m)
        bb = f"{EXT}/mutbuild/{m['id']}"
        env = dict(os.environ, SIM_ARGS="--WritebackStage=1", TRACE="1", BUILD_BASE=bb, MAX_CYCLES="6000")
        rec["status"] = "survived"
        for prog in PROGS:
            vcd = f"{bb}/{os.path.basename(prog)}.vcd"
            r = subprocess.run([f"{HERE}/run_test.sh", prog], cwd=wt, env=dict(env, TRACE_OUT=vcd),
                               capture_output=True, text=True)
            if "BUILD FAILED" in r.stderr:
                rec["status"] = "build_fail"; break
            if not os.path.exists(vcd):
                continue
            d = first_divergence(prog, VCD(vcd))
            if d is None:
                continue
            rec["prog"] = os.path.basename(prog); rec["divergence"] = {k: d[k] for k in ("index", "cycle", "expected", "got")}
            if d["cycle"] is None:
                rec["status"] = "killed_nosymptom"; break
            rec["status"] = "killed"
            build = [os.path.join(bb, x) for x in os.listdir(bb) if os.path.isdir(os.path.join(bb, x))][0]
            # keep what rescoring needs (sources, .vc, failing waveform), not the compiled model
            keep = f"{EXT}/mutkeep/{m['id']}"
            shutil.rmtree(keep, ignore_errors=True)
            for root_, dirs, files in os.walk(build):
                for fn in files:
                    if fn.endswith((".vc", ".sv", ".svh", ".v", ".vh", ".vlt")):
                        src = os.path.join(root_, fn); dst = os.path.join(keep, "build", os.path.relpath(src, bb))
                        os.makedirs(os.path.dirname(dst), exist_ok=True); shutil.copy2(src, dst)
            shutil.copy2(vcd, f"{keep}/fail.vcd"); rec["prog_path"] = prog
            for mode, extra in [("why", ["--prune", "--symptom", "iface"]), ("repair", ["--repair", "--order", "surprise"])]:
                o = f"{OUT}/{m['id']}_{mode}.json"
                rr = subprocess.run([sys.executable, f"{ROOT}/dyn_eval.py", "--build", build, "--vcd", vcd, "--elf", prog,
                                     "--fix", f"{m['file']}:{m['line']}", "--out", o] + extra,
                                    capture_output=True, text=True, timeout=1800)
                rec[f"{mode}_ok"] = rr.returncode == 0
                if rr.returncode:
                    rec[f"{mode}_err"] = rr.stderr[-600:]
            break
        json.dump(rec, open(res_path, "w"), indent=1, default=str)
        shutil.rmtree(bb, ignore_errors=True)
        print(m["id"], rec["status"], flush=True)
    sh(f"git -C {wt} checkout -q -- rtl")


if __name__ == "__main__":
    main(int(sys.argv[1]), int(sys.argv[2]))
