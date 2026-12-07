"""Ground truth for one Ibex mutant patch: rebuild the patched design with Verilator, run the mutant's
program, and compare its retired instructions with the ISA model (pass = no divergence).

  python3 experiments/ibex/resim_patch.py <mutant id> <patch name: true|wrong>   -> one JSON line"""
import glob, json, os, shutil, subprocess, sys, time
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT); sys.path.insert(0, HERE)
from chipctx.vcd import VCD
from chipctx.symptom import first_divergence
from mut_worker import BASE, EXT, PROGS, sh


def main(mid, name):
    m = json.load(open(os.path.join(ROOT, "results", "mut", f"{mid}.json")))
    pf = glob.glob(os.path.join(EXT, "ibex2_patches", mid, f"{name}__*"))[0]
    prog = next(p for p in PROGS if os.path.basename(p) == m["prog"])
    wt = os.path.join(EXT, "wt_resim")
    if not os.path.isdir(wt):
        sh(f"git -C {EXT}/ibex worktree add -q --detach {wt} {BASE}")
    sh(f"git -C {wt} checkout -q -- rtl && git -C {wt} checkout -q {BASE}")
    shutil.copy(pf, os.path.join(wt, m["file"]))          # the whole patched file (mutant + patch)
    bb = os.path.join(EXT, "resimbuild", f"{mid}_{name}")
    shutil.rmtree(bb, ignore_errors=True)
    vcd = os.path.join(bb, "run.vcd")
    t0 = time.time()
    env = dict(os.environ, SIM_ARGS="--WritebackStage=1", TRACE="1", BUILD_BASE=bb, MAX_CYCLES="6000", TRACE_OUT=vcd)
    r = subprocess.run([os.path.join(HERE, "run_test.sh"), prog], cwd=wt, env=env, capture_output=True, text=True)
    sh(f"git -C {wt} checkout -q -- rtl")
    if "BUILD FAILED" in r.stderr or not os.path.exists(vcd):
        res = dict(id=mid, patch=name, resim="build_fail", seconds=round(time.time() - t0, 1))
    else:
        d = first_divergence(prog, VCD(vcd))
        res = dict(id=mid, patch=name, resim="pass" if d is None else "fail", seconds=round(time.time() - t0, 1),
                   divergence=None if d is None else {k: d[k] for k in ("index", "cycle", "expected", "got")})
    shutil.rmtree(bb, ignore_errors=True)
    print(json.dumps(res, default=str))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
