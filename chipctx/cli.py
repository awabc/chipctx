"""chipctx: sound, cycle-bounded slices of an elaborated SystemVerilog design for LLM agents.

usage: python -m chipctx.cli <ibex_root> <target_signal> [-k CYCLES] [--order learned|hops|bfs|tokens|fanin|dataflow] [--budget TOKENS]
"""
import argparse, sys, os
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
from chipctx.graph import build_graph
from chipctx.slice import Cone, render_lines, ntok, file_tokens, line_tokens
from chipctx.targets.ibex import ibex

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("root"); ap.add_argument("target")
    ap.add_argument("-k", type=int, default=1); ap.add_argument("--order", default="hops")
    ap.add_argument("--budget", type=int, default=0, help="stop rendering after this many tokens (causal order)")
    ap.add_argument("--repo", help="git repo, for change-window slicing")
    ap.add_argument("--good", help="last revision where the failing test passed")
    ap.add_argument("--bad", help="revision checked out at <root> (first failing)")
    a = ap.parse_args()
    top, files, inc, defs, params = ibex(a.root)
    g = build_graph(top, files, inc, defs, params)
    if a.order == "learned":
        from chipctx.slice import learned_order
        c = Cone(g, [a.target], a.k, mode="hops")
        c.order = learned_order(g, c, os.path.join(os.path.dirname(__file__), "..", "results", "prior_ibex.npz"), a.k)
    else:
        c = Cone(g, [a.target], a.k, mode=a.order)
    window_note = ""
    if a.good:
        import subprocess, re
        out = subprocess.run(["git", "-C", a.repo, "diff", "-U0", a.good, a.bad, "--", "rtl/"],
                             capture_output=True, text=True).stdout
        changed, cur = set(), None
        for ln in out.split("\n"):
            if ln.startswith("+++ "):
                cur = None if ln.endswith("/dev/null") else os.path.realpath(os.path.join(a.root, ln[6:]))
            m = re.match(r"@@ -\S+ \+(\d+)(?:,(\d+))? @@", ln)
            if m and cur:
                st, n = int(m.group(1)), int(m.group(2) or 1)
                changed |= {(cur, l) for l in range(st, st + max(n, 1))}
        keep = [d for d in c.order if g.drivers[d].lines & changed]
        rest = [d for d in c.order if not (g.drivers[d].lines & changed)]
        window_note = (f"# change window {a.good[:10]}..{a.bad[:10]}: {len(keep)} of {len(c.order)} cone drivers changed; "
                       f"they are shown first (sound if the bug was introduced in this window)\n")
        c.order = keep + rest
        if not a.budget:
            a.budget = 10 ** 9
            upto_window = len(keep)
    upto = None
    if a.budget:
        tok, upto, seen = 0, 0, set()
        for did in c.order:
            new = g.drivers[did].lines - seen; seen |= new
            tok += sum(line_tokens(f, l) for f, l in new)
            if tok > a.budget: break
            upto += 1
    if a.good and a.budget == 10 ** 9:
        upto = upto_window
    body = render_lines(c.lines(upto), root=a.root)
    design = sum(file_tokens(f) for f in g.files)
    hdr = (f"# chipctx slice of {a.target}  cycles<={a.k}  order={a.order}\n"
           f"# provenance: every line below is AST_EXACT (verbatim source selected from the elaborated design)\n"
           f"# drivers shown {upto or len(c.order)}/{len(c.order)} in cone; frontier nodes {len(c.frontier)}\n" + window_note)
    print(hdr + body)
    print(f"\n# tokens: slice {ntok(body)}  |  full design {design}", file=sys.stderr)

if __name__ == "__main__":
    main()
