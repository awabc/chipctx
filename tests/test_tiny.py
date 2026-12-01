import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
from chipctx.graph import build_graph
from chipctx.slice import Cone
g = build_graph("top", [os.path.join(os.path.dirname(__file__), "tiny.sv")])
assert g.n_errors == 0, g.errors
def cone(t, k): return Cone(g, [t], k).node_dist.keys()
c0 = set(cone("top.out_o", 0)); c1 = set(cone("top.out_o", 1))
# combinational only: reaches the flop output but not across it
assert "top.stage1" in c0 and "top.u_leaf.q_q" in c0
assert "top.x_i" not in c0, "k=0 must not cross the register"
# one cycle back: data, select, enable, reset, clock all influence out_o
for s in ["top.x_i", "top.y_i", "top.sel_i", "top.go_i", "top.rst_ni", "top.mux", "top.u_leaf.en_i"]:
    assert s in c1, s
assert "top.unrelated_o" not in c1
# whole-variable granularity: pr.b is merged with pr.a (known over-approximation)
print("pr.b over-approximation present:", "top.y_i" in c1)
# full-cone check: unrelated output's cone is just y_i
u = set(cone("top.unrelated_o", 5)); assert u == {"top.unrelated_o", "top.y_i"}, u
print("tiny tests passed")
