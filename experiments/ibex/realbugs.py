"""Real Ibex bugs with a failing test judged by Ibex's own kind of checker (the ISA model).
For every functional bug fix F in results/ibex_fixes_v3.jsonl (the static-context study): build F and its parent B
with Verilator (traced), run every random test program, and compare each run with the ISS. A program
that diverges on B and matches on F is a real failing test for that bug: its waveform and B's
elaborated sources are kept for replay (results/ibex_real/<F>.json, $CHIPCTX_EXT/ibex_real/<F>/).
  python3 experiments/ibex/realbugs.py WID NW
Programs: random RV32IMC (rand_imc), with traps and CSRs but no bus faults (rand_tlite: portable to older
simple systems, whose bus does not fault on unmapped addresses), with bus faults too (rand_trap), RV32IMC+Zcmp
(rand), and the three hand-written bisect tests."""
import glob, json, os, shutil, subprocess, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT); sys.path.insert(0, os.path.join(ROOT, "experiments", "static"))
from chipctx.vcd import VCD
from chipctx.symptom import first_divergence
from analyze import EXCLUDE
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))
OUT = os.path.join(ROOT, "results", "ibex_real")
PROGS = sorted(glob.glob(f"{HERE}/rand_imc/q*.elf")) + sorted(glob.glob(f"{HERE}/rand_tlite/l*.elf")) + \
        sorted(glob.glob(f"{HERE}/rand_trap/t*.elf")) + \
        sorted(glob.glob(f"{HERE}/rand/p*.elf")) + \
        [f"{HERE}/{p}.elf" for p in ("zcmp_lost", "minstret_stall", "minstret_write")]
CONFIGS = ["", "--WritebackStage=1"]


def rvfi_top(vcd):
    tops = sorted((n.rsplit(".", 1)[0] for n in vcd.code_of if n.endswith(".rvfi_valid")), key=len)
    return tops[0] if tops else None


def run(wt, prog, bb, cfg, vcd_out):
    env = dict(os.environ, SIM_ARGS=cfg, TRACE="1", BUILD_BASE=bb, MAX_CYCLES="6000", TRACE_OUT=vcd_out)
    r = subprocess.run([f"{HERE}/run_test.sh", prog], cwd=wt, env=env, capture_output=True, text=True)
    if "BUILD FAILED" in r.stderr:
        return "build_failed"
    if not os.path.exists(vcd_out):
        return "no_waveform"
    v = VCD(vcd_out, clock=None)
    top = rvfi_top(v)
    if top is None:
        return "no_rvfi"
    v.set_clocks([n for n in v.code_of if n.endswith("u_top.clk_i") or n.endswith("u_core.clk_i")][:1] or [])
    d = first_divergence(prog, VCD(vcd_out), top=top)
    return "pass" if d is None else dict(index=d["index"], cycle=d["cycle"], top=top)


def one(wt, bug):
    F = bug["commit"]
    res = dict(commit=F, subject=bug["subject"], date=bug["date"], patch_files=bug["patch_files"], configs={})
    for cfg in CONFIGS:
        tag = cfg.replace("--", "").replace("=", "") or "default"
        c = res["configs"][tag] = {}
        sh = lambda cmd: subprocess.run(cmd, shell=True, cwd=wt, capture_output=True, text=True)
        sh(f"git checkout -q -f --detach {F} && git clean -qfd")
        bbF = f"{EXT}/ibex_real_build/{F}_{tag}_fix"
        passing = []
        for p in PROGS:
            vo = f"{bbF}/{os.path.basename(p)}.vcd"
            r = run(wt, p, bbF, cfg, vo)
            if r == "build_failed":
                c["fix"] = "build_failed"; break
            if r == "pass":
                passing.append(p)
            if os.path.exists(vo):
                os.remove(vo)
        if c.get("fix") == "build_failed" or not passing:
            c.setdefault("fix", "no passing program")
            shutil.rmtree(bbF, ignore_errors=True)
            continue
        c["fix_passing"] = [os.path.basename(p) for p in passing]
        sh(f"git checkout -q -f --detach {F}^ && git clean -qfd")
        bbB = f"{EXT}/ibex_real_build/{F}_{tag}_bug"
        fails = {}
        for p in passing:
            vo = f"{bbB}/{os.path.basename(p)}.vcd"
            r = run(wt, p, bbB, cfg, vo)
            if r == "build_failed":
                c["bug"] = "build_failed"; break
            if isinstance(r, dict):
                fails[os.path.basename(p)] = r
            elif os.path.exists(vo):
                os.remove(vo)
        c["bug_failing"] = fails
        if fails:
            keep = f"{EXT}/ibex_real/{F}_{tag}"
            shutil.rmtree(keep, ignore_errors=True)
            build = [os.path.join(bbB, x) for x in os.listdir(bbB) if os.path.isdir(os.path.join(bbB, x))][0]
            for rt, dirs, files in os.walk(build):
                for fn in files:
                    src = os.path.join(rt, fn)
                    if fn.endswith((".sv", ".svh", ".v", ".vh", ".vc", ".core", ".vlt")) and "/obj" not in rt:
                        dst = os.path.join(keep, "build", os.path.relpath(src, bbB))
                        os.makedirs(os.path.dirname(dst), exist_ok=True); shutil.copy2(src, dst)
            for name in fails:
                shutil.copy2(f"{bbB}/{name}.vcd", f"{keep}/{name}.vcd")
        shutil.rmtree(bbF, ignore_errors=True); shutil.rmtree(bbB, ignore_errors=True)
        if fails:
            break                  # one configuration with a real failing test is enough
    res["killed"] = any(c.get("bug_failing") for c in res["configs"].values())
    json.dump(res, open(f"{OUT}/{F}.json", "w"), indent=1)
    print(F, bug["date"], "FAILING TEST" if res["killed"] else "-", {t: (len(c.get("bug_failing", {})) if "bug_failing" in c else c.get("fix") or c.get("bug"))
                                                           for t, c in res["configs"].items()}, bug["subject"][:60], flush=True)


def main(wid, nw):
    os.makedirs(OUT, exist_ok=True)
    R = [json.loads(l) for l in open(os.path.join(ROOT, "results", "ibex_fixes_v3.jsonl"))]
    bugs = [r for r in R if r["status"] == "ok" and r["commit"] not in EXCLUDE]
    wt = f"{EXT}/wt_rb{wid}"
    if not os.path.isdir(wt):
        subprocess.run(f"git -C {EXT}/ibex worktree add -q --detach {wt} HEAD", shell=True, check=True)
    for b in bugs[wid::nw]:
        if not os.path.exists(f"{OUT}/{b['commit']}.json"):
            one(wt, b)


if __name__ == "__main__":
    main(int(sys.argv[1]), int(sys.argv[2]))
