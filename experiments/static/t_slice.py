import sys
from chipctx.graph import build_graph
from chipctx.slice import Cone, render_context, ntok, file_tokens
from chipctx.targets.ibex import ibex
top, files, inc, defs, params = ibex(sys.argv[1])
g = build_graph(top, files, inc, defs, params)
print("errors", g.n_errors, g.errors[:1]); print(g.stats())
design = sum(file_tokens(f) for f in g.files)
print("design tokens (files with live nodes):", design, "files", len(g.files))
outs = [p for (n,dirn,p) in g.instances["ibex_top"]["ports"] if dirn=="Out"]
print(len(outs), "top outputs", outs[:6])
for tgt in ["ibex_top.data_addr_o", "ibex_top.rvfi_rd_wdata", "ibex_top.alert_major_internal_o"]:
    for k in [0,1,2,1000]:
        c = Cone(g, [tgt], k); txt = render_context(g, c, root=sys.argv[1])
        print(f"{tgt:38} k={k:<4} drivers={len(c.drivers):5} tokens={ntok(txt):7}  ({100*ntok(txt)/design:.1f}% of design)")
c = Cone(g, outs, 1000); print("ALL outputs, unbounded:", len(c.drivers), "drivers of", len(g.drivers), ntok(render_context(g,c)))
