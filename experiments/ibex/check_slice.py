"""Does the change-window slice from a *bisected* commit contain the fix?

Builds the sound cycle-bounded cone of `target` on the checkout at revision REV. The
change window is the set of lines at REV whose `git blame` lands in the bisected range
(GOOD, BAD], so it works both when REV is the introducing commit itself and when the
engineer debugs a later revision (e.g. the buggy parent of the fix). Window drivers are
shown first, then the rest of the cone (sound fallback, 100% recall).

  python3 bisect/check_slice.py --repo R --rev REV --good G --bad B \
      --fix rtl/ibex_if_stage.sv:418 [--fix ...] [--target ibex_top.rvfi_insn] [-k 2]
"""
import argparse, os, subprocess, sys, json
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")
sys.path.insert(0, ROOT)
sys.path.insert(0, os.path.join(ROOT, "experiments", "static"))
from chipctx.graph import build_graph
from chipctx.slice import Cone, ordered_tokens_until, file_tokens, learned_order
from chipctx.targets.ibex import ibex
from experiment import checkout


def sh(*a):
    return subprocess.run(a, capture_output=True, text=True).stdout


def window_lines(repo, rev, good, bad, root, files):
    commits = set(sh("git", "-C", repo, "rev-list", f"{good}..{bad}").split())
    out = set()
    for f in files:
        rel = os.path.relpath(f, root)
        if rel.startswith(".."):
            continue  # stubs outside the checkout
        cur = None
        for ln in sh("git", "-C", repo, "blame", "--porcelain", rev, "--", rel).split("\n"):
            p = ln.split(" ")
            if len(p) >= 3 and len(p[0]) == 40 and p[1].isdigit():
                cur = p[0]
                if cur in commits:
                    out.add((f, int(p[2])))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo", required=True); ap.add_argument("--rev", required=True)
    ap.add_argument("--good", required=True); ap.add_argument("--bad", required=True)
    ap.add_argument("--fix", action="append", required=True, help="rel/path:line at REV")
    ap.add_argument("--target", action="append"); ap.add_argument("-k", type=int, default=2)
    a = ap.parse_args()
    targets = a.target or ["ibex_top.rvfi_insn"]
    root = os.path.realpath(checkout(sh("git", "-C", a.repo, "rev-parse", a.rev).strip()))
    top, files, inc, defs, params = ibex(root)
    g = build_graph(top, files, inc, defs, params)
    design = sum(file_tokens(f) for f in g.files)
    fix = {(os.path.join(root, p.rsplit(":", 1)[0]), int(p.rsplit(":", 1)[1])) for p in a.fix}
    fix_drv = {i for i, d in enumerate(g.drivers) if d.lines & fix}
    win = window_lines(a.repo, a.rev, a.good, a.bad, root, g.files)
    res = dict(rev=a.rev[:10], window=f"{a.good}..{a.bad}", design_tokens=design,
               fix_drivers=len(fix_drv), window_lines=len(win), rows=[])
    for t in targets:
        for order in ["hops", "learned"]:
            c = Cone(g, [t], a.k, mode="hops")
            if order == "learned":
                c.order = learned_order(g, c, os.path.join(ROOT, "results", "prior_ibex.npz"), a.k)
            in_cone = fix_drv & set(c.order)
            base, _ = ordered_tokens_until(g, c, fix_drv)
            keep = [d for d in c.order if g.drivers[d].lines & win]
            rest = [d for d in c.order if d not in set(keep)]
            hit_in_window = bool(set(keep) & fix_drv)
            c.order = keep
            wtok = ordered_tokens_until(g, c, {keep[-1]})[0] if keep else 0  # whole window
            c.order = keep + rest
            until, pos = ordered_tokens_until(g, c, fix_drv)
            res["rows"].append(dict(target=t, order=order, k=a.k, cone_drivers=len(rest) + len(keep),
                                    fix_in_cone=bool(in_cone), window_drivers=len(keep),
                                    fix_in_window=hit_in_window, window_tokens=wtok,
                                    tokens_until_fix_no_window=base, tokens_until_fix_window_first=until,
                                    fix_rank=pos))
    print(json.dumps(res, indent=1))


if __name__ == "__main__":
    main()
