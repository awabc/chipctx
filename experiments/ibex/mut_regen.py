"""Recreate the elaborated sources (.vc + src tree) of killed Ibex mutants with
`fusesoc --setup` (no compilation), so they can be rescored. Usage: python3 experiments/ibex/mut_regen.py"""
import glob, json, os, shutil, subprocess, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, HERE)
from mutate import apply
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "ext"))); BASE = "6418433401"; WT = f"{EXT}/wt_regen"
if not os.path.isdir(WT):
    subprocess.run(["git", "-C", f"{EXT}/ibex", "worktree", "add", "-q", "--detach", WT, BASE], check=True)
for f in sorted(glob.glob(f"{ROOT}/results/mut/m???.json")):
    r = json.load(open(f))
    if r["status"] != "killed":
        continue
    keep = f"{EXT}/mutkeep/{r['id']}/build"
    if glob.glob(f"{keep}/**/ibex_top.sv", recursive=True):
        continue
    subprocess.run(f"git -C {WT} checkout -q -- . && git -C {WT} checkout -q {BASE}", shell=True, check=True)
    apply(WT, r)
    shutil.rmtree(keep, ignore_errors=True)
    p = subprocess.run(["fusesoc", "--cores-root=.", "run", "--target=sim", "--setup", f"--build-root={keep}",
                        "lowrisc:ibex:ibex_simple_system", "--WritebackStage=1"], cwd=WT, capture_output=True, text=True)
    ok = bool(glob.glob(f"{keep}/**/ibex_top.sv", recursive=True))
    print(r["id"], "ok" if ok else "FAIL " + p.stderr[-300:], flush=True)
subprocess.run(f"git -C {WT} checkout -q -- .", shell=True)
