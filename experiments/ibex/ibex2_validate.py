"""Ibex: reference-free patch validation of the mutants (results/mut) by testbench-in-the-loop replay of
the whole simple system (CPU + RAM with the program image + bus + simulator control), spec = the ISA
model (chipctx.symptom.IsaSpec) on the replayed RVFI stream. No golden run.
For each killed mutant: the true fix and a wrong single-token edit.
  python3 experiments/ibex/ibex2_validate.py WID NW [MAX_RUNS]   -> results/ibex2/validate/<id>.json"""
import glob, json, os, sys, time
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
from chipctx.simtarget import from_vc, find_vc
from chipctx.session import Session
from chipctx.symptom import IsaSpec, elf_word_image, TOP
from chipctx.validate import validate_patch
from chipctx.edits import wrong_edit
from chipctx.crosscheck import exactness
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))
OUT = os.path.join(ROOT, "results", "ibex2", "validate")
MEM = "ibex_simple_system.u_ram.u_ram.mem"


def session(mid, m):
    elf = os.path.join(HERE, "rand", m["prog"]) if m["prog"].startswith("p") else os.path.join(HERE, m["prog"])
    top, files, inc, defs, params = from_vc(find_vc(f"{EXT}/mutkeep/{mid}/build"))
    s = Session(files, top, f"{EXT}/mutkeep/{mid}/fail.vcd", dut=TOP, defines=defs, incdirs=inc, params=params,
                checker=IsaSpec(elf))
    img = elf_word_image(elf)
    s.engine_hooks.append(lambda e: e.init_memory(MEM, img, 32, depth=e.g.symbols[MEM].type.range.width))
    return s, files


def one(mid, max_runs):
    m = json.load(open(os.path.join(ROOT, "results", "mut", f"{mid}.json")))
    s, files = session(mid, m)
    buggy = next(f for f in files if f.endswith(m["file"]))
    L = open(buggy).read().split("\n")
    assert L[m["line"] - 1].strip() == m["after"].strip()
    sym = s.symptom()
    res = dict(id=mid, file=m["file"], line=m["line"], op=m["op"], prog=m["prog"], edges=s.engine().vcd.ncycles,
               symptom=sym.to_json() if sym else None, patches={})
    pd = os.path.join(EXT, "ibex2_patches", mid); os.makedirs(pd, exist_ok=True)
    cands = []
    T = list(L); T[m["line"] - 1] = m["before"]; cands.append(("true", T, m["before"].strip()))
    w = wrong_edit(m, L)
    if w:
        W = list(L); W[w[0] - 1] = w[1]; cands.append(("wrong", W, f"line {w[0]}: {w[1].strip()}"))
    for name, P, desc in cands:
        pf = os.path.join(pd, f"{name}__{os.path.basename(buggy)}"); open(pf, "w").write("\n".join(P))
        r = validate_patch(s, pf, target=buggy, max_runs=max_runs)
        r["edit"] = desc
        res["patches"][name] = r
        gv = os.path.join(EXT, "vcd", f"rand_fixed_{m['prog'][:-4]}.vcd")
        if name == "true" and os.path.exists(gv):        # real recording of the reference design, same program
            r["exactness"] = exactness(s, pf, buggy, s.failing_vcd, gv, max_runs=max_runs)
        t = r["tests"]["failing"]
        print(mid, name, r["verdict"], r["seconds"], "s", t.get("replayed_through"), "/", t.get("edges"),
              (t.get("failure") or {}).get("msg", "")[:70], t.get("reason", "")[:60],
              ("exactness mismatches=%s over %s edges" % (r["exactness"]["mismatches"], r["exactness"]["edges"])) if "exactness" in r else "",
              flush=True)
    json.dump(res, open(os.path.join(OUT, f"{mid}.json"), "w"), indent=1, default=str)


def main(wid, nw, max_runs):
    os.makedirs(OUT, exist_ok=True)
    ids = sorted(os.path.basename(p)[:-5] for p in glob.glob(os.path.join(ROOT, "results", "mut", "m???.json"))
                 if json.load(open(p)).get("status") == "killed" and os.path.isdir(f"{EXT}/mutkeep/{os.path.basename(p)[:-5]}"))
    for mid in ids[wid::nw]:
        if not os.path.exists(os.path.join(OUT, f"{mid}.json")):
            one(mid, max_runs)


if __name__ == "__main__":
    main(int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]) if len(sys.argv) > 3 else 600_000)
