"""Ethernet v2: reference-free patch validation (testbench in the loop, spec = scoreboard; no golden run).
For each killed mutant: the true fix, a wrong single-token edit (same rule as patch_eval.py), the
unpatched design, and every "fix" the old (golden-based) repair search accepted away from the mutated
line (results/ethrepair: the overfitting cases). With --resim, every patch is also rebuilt and
re-simulated (ground truth for the replay verdicts).
  python3 experiments/eth/eth2_validate.py WID NW [--resim]   -> results/eth2/validate/<id>.json"""
import glob, json, os, random, sys, time
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
from chipctx.session import Session
from chipctx.validate import validate_patch, resimulate
from chipctx.edits import wrong_edit
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))
OUT = os.path.join(ROOT, "results", "eth2", "validate")


def exactness(s, patched, target, test_vcd, golden_vcd, max_runs=3_000_000):
    """Ground truth without re-simulation: the true fix IS the reference design, so replaying it on the
    buggy recording must reproduce the reference design's own recording of the same test, signal for
    signal, over the replay's exact range. Returns the number of (signal, edge) mismatches."""
    from chipctx.validate import changed_lines, materialize
    from chipctx.vcd import VCD
    pt = materialize(patched)
    files = [pt if os.path.realpath(f) == os.path.realpath(target) else f for f in s.files]
    e = s.engine(test_vcd, files=files, fresh_vcd=True)
    gold = VCD(golden_vcd, clock=None); gold.set_clocks(e.clocks())
    gold.early = {gold.code_of[n] for n, c in e.vcd.code_of.items() if c in e.vcd.early and n in gold.code_of}
    ch = e.replay({}, e.vcd.ncycles - 1, always=e.patched_units(pt, changed_lines(target, pt)), k_start=-1, max_runs=max_runs)
    through = e.replayed_through if e.finished_at is None else min(e.replayed_through, e.finished_at - 1)
    names = [n for n in e.vcd.code_of if n in gold.code_of and not e.is_automatic(n)]
    bad, first = 0, None
    for k in range(0, through + 1):
        chk = ch.get(k, {})
        for n in names:
            g = gold.raw(n, k)
            if g is None or "x" in g:
                continue
            v = chk.get(n)
            if v is None:
                r = e.vcd.raw(n, k)
                if r is None or r == g or "x" in r:
                    continue
                bad += 1
            else:
                try:
                    if e._bits(v)[1] == int(g, 2):
                        continue
                except Exception:
                    continue
                bad += 1
            if first is None:
                first = (n, k)
    return dict(edges=through + 1, signals=len(names), mismatches=bad, first=first, horizon=e.horizon)


def old_overfits(mid):
    out = []
    for fam in ("ops", "nonin"):
        p = os.path.join(ROOT, "results", "ethrepair", f"{mid}_{fam}.json")
        if os.path.exists(p):
            r = json.load(open(p))
            if r.get("found") and not r.get("at_true_line"):
                out.append((fam, r["file"], r["line"], r["original"], r["edit"]))
    return out


def one(mid, resim):
    d = f"{EXT}/eth2/mut/{mid}"
    m = json.load(open(f"{d}/done.json"))
    s = Session.from_case(f"{d}/case.json")
    buggy = m["mutated_file"]; L = open(buggy).read().split("\n")
    pd = f"{d}/patches"; os.makedirs(pd, exist_ok=True)
    cands = []
    T = list(L); T[m["line"] - 1] = m["before"]; cands.append(("true", buggy, T, m["before"].strip()))
    w = wrong_edit(m, L)
    if w:
        W = list(L); W[w[0] - 1] = w[1]; cands.append(("wrong", buggy, W, f"line {w[0]}: {w[1].strip()}"))
    cands.append(("unpatched", buggy, L, ""))
    for i, (fam, fname, line, orig, edit) in enumerate(old_overfits(mid)):
        tgt = next((f for f in s.files if os.path.basename(f) == fname), None)
        src = open(tgt).read().split("\n")
        if src[line - 1].strip() != orig.strip():
            continue
        P = list(src); ind = src[line - 1][:len(src[line - 1]) - len(src[line - 1].lstrip())]
        P[line - 1] = ind + edit.strip()
        cands.append((f"overfit_{fam}", tgt, P, f"{fname}:{line}: {edit.strip()}"))
    res = dict(id=mid, file=os.path.basename(buggy), line=m["line"], op=m["op"], failing_test=os.path.basename(s.failing_vcd),
               patches={})
    for name, tgt, P, desc in cands:
        pf = f"{pd}/{name}__{os.path.basename(tgt)}"; open(pf, "w").write("\n".join(P))
        r = validate_patch(s, pf, target=tgt, stop_on_fail=True)
        r["edit"] = desc
        if resim and name != "unpatched":
            r["resim_truth"] = resimulate(s, pf, tgt)
        res["patches"][name] = r
        if name == "true":
            r["exactness"] = exactness(s, pf, tgt, s.failing_vcd, f"{EXT}/eth2/golden/{os.path.basename(s.failing_vcd)}")
        print(mid, name, r["verdict"], r["seconds"], "s", ("resim ok=%s" % r["resim_truth"]["ok"]) if "resim_truth" in r else "",
              ("exactness mismatches=%s over %s edges" % (r["exactness"]["mismatches"], r["exactness"]["edges"])) if "exactness" in r else "",
              flush=True)
    json.dump(res, open(f"{OUT}/{mid}.json", "w"), indent=1, default=str)


def main(wid, nw, resim):
    os.makedirs(OUT, exist_ok=True)
    kills = json.load(open(os.path.join(ROOT, "results", "eth2", "kills.json")))
    ids = sorted(k for k, v in kills.items() if v["status"] == "killed")[wid::nw]
    for mid in ids:
        if not os.path.exists(f"{OUT}/{mid}.json"):
            one(mid, resim)


if __name__ == "__main__":
    a = [x for x in sys.argv[1:] if not x.startswith("--")]
    main(int(a[0]), int(a[1]), "--resim" in sys.argv)
