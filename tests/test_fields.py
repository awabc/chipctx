import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
from chipctx.graph import build_graph
from chipctx.slice import Cone
g = build_graph("fields", [os.path.join(os.path.dirname(__file__), "fields.sv")])
assert g.n_errors == 0, g.errors
def ins(t, k=3):
    return {n.split(".")[-1].split("|")[0] for n in Cone(g, ["fields." + t], k).node_dist if n.split(".")[-1].split("|")[0].endswith("_i")}
checks = {"fa_o": {"x_i"}, "whole_o": {"x_i", "y_i"}, "arr2_o": {"z_i"}, "arrv_o": {"y_i", "z_i", "idx_i"},
          "mixed_o": {"z_i"}, "wf_o": {"x_i", "y_i"}, "ff_o": {"y_i", "clk_i"}}
bad = {t: (ins(t), want) for t, want in checks.items() if ins(t) != want}
assert not bad, bad
g2 = build_graph("fields", [os.path.join(os.path.dirname(__file__), "fields.sv")], field_sensitive=False)
assert {n.split(".")[-1] for n in Cone(g2, ["fields.fa_o"], 3).node_dist if n.endswith("_i")} == {"x_i", "y_i"}
print("field-sensitivity tests passed (precise where provable, conservative otherwise)")
