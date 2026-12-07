"""Real Ibex bugs (results/ibex_real, mined by realbugs.py): localization from the ISA-model symptom and
validation of the REAL upstream fix and of wrong variants of it, by testbench-in-the-loop replay of the
buggy revision's whole simple system. No golden run.
  python3 experiments/ibex/realbugs_eval.py WID NW         -> results/ibex_real/eval/<commit>.json"""
import glob, json, os, random, re, subprocess, sys, time, difflib
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
from chipctx.simtarget import from_vc, find_vc
from chipctx.session import Session
from chipctx.symptom import IsaSpec, elf_word_image
from chipctx.validate import validate_patch
from chipctx.edits import ops_for
from chipctx.slice import ordered_tokens_until, file_tokens
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))
IN = os.path.join(ROOT, "results", "ibex_real")
OUT = os.path.join(IN, "eval")


class Order:
    def __init__(self, order):
        self.order = order


def prog_path(name):
    for d in ("rand_imc", "rand_tlite", "rand_trap", "rand", "."):
        p = os.path.join(HERE, d, name)
        if os.path.exists(p):
            return p
    raise FileNotFoundError(name)


def session(keep, prog, top):
    vtop, files, inc, defs, params = from_vc(find_vc(os.path.join(keep, "build")))
    s = Session(files, vtop, os.path.join(keep, prog + ".vcd"), dut=top, defines=defs, incdirs=inc, params=params,
                checker=IsaSpec(prog_path(prog), top=top))
    g = s.graph()
    mems = [k for k in g.symbols if k.startswith(vtop + ".u_ram") and k.endswith(".mem")]
    img = elf_word_image(prog_path(prog))
    if mems:
        s.engine_hooks.append(lambda e: e.init_memory(mems[0], img, 32, depth=e.g.symbols[mems[0]].type.range.width))
    return s, files


def fix_lines(old, new):
    """lines of `old` (1-based) the fix changes; pure insertions anchor at the next old line"""
    a, b = old.split("\n"), new.split("\n")
    out = set()
    for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b).get_opcodes():
        if tag == "equal":
            continue
        out |= set(range(i1 + 1, i2 + 1)) if i2 > i1 else {min(i1 + 1, len(a))}
    return out


def record_fixed(F, cfgrec, prog, tag):
    """build the fix commit (traced) and run the failing program on it; returns the waveform path"""
    out = f"{EXT}/ibex_real_gold/{F}/{prog}.vcd"
    if os.path.exists(out):
        return out
    wt = f"{EXT}/wt_rbe{os.getpid()}"
    if not os.path.isdir(wt):
        subprocess.run(f"git -C {EXT}/ibex worktree add -q --detach {wt} {F}", shell=True, check=True)
    subprocess.run(f"git checkout -q -f --detach {F} && git clean -qfd", shell=True, cwd=wt, check=True)
    cfg = "" if tag == "default" else "--WritebackStage=1"
    os.makedirs(os.path.dirname(out), exist_ok=True)
    env = dict(os.environ, SIM_ARGS=cfg, TRACE="1", BUILD_BASE=f"{EXT}/ibex_real_gold/{F}", MAX_CYCLES="6000", TRACE_OUT=out)
    subprocess.run([f"{HERE}/run_test.sh", prog_path(prog)], cwd=wt, env=env, capture_output=True)
    return out if os.path.exists(out) else None


def exactness_multi(s, pm, golden_vcd, max_runs=3_000_000, past_end=False):
    """exactness() for a multi-file patch: mismatches against the real recording of the fixed design.
    past_end: replay on past the end of the recording (chipctx/extend.py) and compare that part too."""
    from chipctx.validate import materialize, changed_lines, patch_units
    from chipctx.vcd import VCD
    pmm = {os.path.realpath(t): materialize(p) for t, p in pm.items()}
    e = s.engine(s.failing_vcd, files=[pmm.get(os.path.realpath(f), f) for f in s.files], fresh_vcd=True)
    gold = VCD(golden_vcd, clock=None); gold.set_clocks(e.clocks())
    gold.early = {gold.code_of[n] for n, c in e.vcd.code_of.items() if c in e.vcd.early and n in gold.code_of}
    units, problems = patch_units(s, e, {p: changed_lines(t, p) for t, p in pm.items()})
    if past_end:
        from chipctx import extend
        n = e.vcd.ncycles
        path, problems = extend.extended_recording(e, max(4 * n, 2000))
        if problems:
            return dict(skipped=f"cannot extend the recording: {problems[0]}")
        e = s.engine(path, files=[pmm.get(os.path.realpath(f), f) for f in s.files], fresh_vcd=True)
        units, _ = patch_units(s, e, {p: changed_lines(t, p) for t, p in pm.items()})
        e.full_from = n
        max_runs += 4 * len(e.units) * (e.vcd.ncycles - n)
    ch = e.replay({}, e.vcd.ncycles - 1, always=units, k_start=-1, max_runs=max_runs)
    through = e.replayed_through if e.finished_at is None else min(e.replayed_through, e.finished_at - 1)
    through = min(through, e.vcd.ncycles - 2, gold.ncycles - 2)
    names = [n for n in e.vcd.code_of if n in gold.code_of and not e.is_automatic(n) and e.relevant(n)]
    from chipctx.spec import Trace
    tr = Trace(e, ch)
    bad, first, seqbad = 0, None, 0
    for k in range(0, through + 1):
        for n in names:
            g = gold.raw(n, k)
            if g is None or "x" in g:
                continue
            if tr.int(n, k) != int(g, 2):
                bad += 1; first = first or (n, k)
                if any(e.units[w]["seq"] for w in e.writer_units(n)):
                    seqbad += 1
    return dict(edges=through + 1, signals=len(names), mismatches=bad, register_mismatches=seqbad, first=first, horizon=e.horizon)


def one(rec):
    F = rec["commit"]
    tag, cfg = next((t, c) for t, c in rec["configs"].items() if c.get("bug_failing"))
    keep = f"{EXT}/ibex_real/{F}_{tag}"
    prog, info = sorted(rec["configs"][tag]["bug_failing"].items())[0]
    s, files = session(keep, prog, info["top"])
    res = dict(commit=F, subject=rec["subject"], date=rec["date"], config=tag, program=prog, rvfi_top=info["top"])
    sym = s.symptom()
    res["symptom"] = sym.to_json() if sym else None
    # the real fix: F's version of every changed RTL file present in the buggy build
    pm, fixset = {}, set()
    pd = f"{EXT}/ibex_real_patches/{F}"; os.makedirs(pd, exist_ok=True)
    for pf in rec["patch_files"]:
        tgt = [f for f in files if f.endswith("/" + pf)]
        if len(tgt) != 1:
            continue
        r = subprocess.run(["git", "-C", f"{EXT}/ibex", "show", f"{F}:{pf}"], capture_output=True, text=True)
        if r.returncode:
            continue
        old = open(tgt[0]).read()
        p = os.path.join(pd, "true", os.path.basename(pf)); os.makedirs(os.path.dirname(p), exist_ok=True)
        open(p, "w").write(r.stdout)
        pm[tgt[0]] = p
        fixset |= {(os.path.realpath(tgt[0]), l) for l in fix_lines(old, r.stdout)}
    res["fix_files"] = [os.path.basename(t) for t in pm]
    res["fix_line_count"] = len(fixset)
    if not pm:
        res["error"] = "fix files not in the build"; return res
    # localization from the ISA symptom, scored on the lines the real fix changes
    g = s.graph()
    fix_drv = {d.id for d in g.drivers if {(os.path.realpath(f), l) for f, l in d.lines} & fixset}
    res["fix_drivers"] = len(fix_drv)
    res["design_tokens"] = sum(file_tokens(f) for f in g.files)
    res["oracle_file"] = min(file_tokens(t) for t in pm)
    if sym and sym.targets:
        e = s.engine(order="surprise")
        e.fix_lines, e.fix_set = fixset, fix_drv
        order, _, _ = e.repair(sym.targets, sym.k, max_nodes=12000)
        _, tt, _ = e.narrative_tree(sym.k, root_prefix=info["top"] + ".")
        e2 = s.engine(prune=True)
        o2, _ = e2.why([t for t, _ in sym.targets], sym.k)
        res["localize"] = dict(tree_tokens_until_fix=tt, why_tokens_until_fix=ordered_tokens_until(g, Order(o2), fix_drv)[0])
    # validation: the real fix, then wrong variants (one single-token edit of a changed line of the fix)
    t = time.time(); r = validate_patch(s, pm, max_runs=800000); r["seconds"] = round(time.time() - t, 1)
    res["true"] = r
    wrongs = []
    for tgt, p in pm.items():
        new = open(p).read().split("\n")
        old = open(tgt).read()
        for l in sorted(fix_lines(old, open(p).read())):
            pass
        changed_new = [j + 1 for tg, i1, i2, j1, j2 in difflib.SequenceMatcher(None, old.split("\n"), new).get_opcodes()
                       if tg != "equal" for j in range(j1, j2)]
        for ln in changed_new:
            ops = ops_for(new[ln - 1]); random.Random(F + str(ln)).shuffle(ops)
            for op in ops[:1]:
                W = list(new); W[ln - 1] = new[ln - 1][:op[1]] + op[3] + new[ln - 1][op[2]:]
                wp = os.path.join(pd, f"wrong{len(wrongs)}", os.path.basename(tgt)); os.makedirs(os.path.dirname(wp), exist_ok=True)
                open(wp, "w").write("\n".join(W))
                wrongs.append((dict(pm, **{tgt: wp}), f"{os.path.basename(tgt)}:{ln}: {W[ln - 1].strip()[:90]}"))
            if len(wrongs) >= 2:
                break
    # ground truth: the fixed revision's own recording of the same program; the replayed real fix must
    # reproduce it (every traced signal in the spec's cone) wherever replay is exact
    try:
        gv = record_fixed(F, rec["configs"][tag], prog, tag)
        if gv:
            from chipctx.crosscheck import exactness
            res["exactness"] = exactness_multi(s, pm, gv)
    except Exception as ex:
        res["exactness"] = dict(error=str(ex)[:200])
    res["wrong"] = []
    for wm, desc in wrongs[:2]:
        t = time.time(); r = validate_patch(s, wm, max_runs=800000); r["seconds"] = round(time.time() - t, 1); r["edit"] = desc
        res["wrong"].append(r)
    return res


def main(wid, nw):
    os.makedirs(OUT, exist_ok=True)
    recs = [json.load(open(f)) for f in sorted(glob.glob(f"{IN}/*.json"))]
    for rec in [r for r in recs if r.get("killed")][wid::nw]:
        o = f"{OUT}/{rec['commit']}.json"
        if os.path.exists(o):
            continue
        res = one(rec)
        json.dump(res, open(o, "w"), indent=1, default=str)
        t = res.get("true", {})
        print(rec["commit"], rec["subject"][:50], "| exact", {k: v for k, v in (res.get("exactness") or {}).items() if k in ("edges", "mismatches", "register_mismatches")},
              "| symptom", (res.get("symptom") or {}).get("msg", "")[:50],
              "| loc", res.get("localize"), "| true", t.get("verdict"), t.get("seconds"),
              "| wrong", [w["verdict"] for w in res.get("wrong", [])], flush=True)


if __name__ == "__main__":
    main(int(sys.argv[1]), int(sys.argv[2]))
