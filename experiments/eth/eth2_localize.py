"""Ethernet v2: localization from the testbench's own checker (no golden run) vs from a golden diff,
on the same benchmark (testbench v2, top = tb, DUT = tb.dut).
Metric: tokens read until the mutated line is visible (as in dyn_generic.py).
  python3 experiments/eth/eth2_localize.py WID NW        -> results/eth2/localize/<id>.json"""
import json, os, sys, time
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
from chipctx.session import Session
from chipctx.spec import GoldenDiff, Trace
from chipctx.slice import Cone, ordered_tokens_until, file_tokens
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))
OUT = os.path.join(ROOT, "results", "eth2", "localize")


class Order:
    def __init__(self, order):
        self.order = order


def localize(s, targets, k0, fix_set, fix_lines):
    g = s.graph()
    e = s.engine(order="surprise")
    e.fix_lines, e.fix_set = fix_lines, fix_set
    t1 = time.time()
    order, _, _ = e.repair(targets, k0, max_nodes=12000)
    _, tt, steps = e.narrative_tree(k0, root_prefix=s.dut + ".")
    rep = dict(tree_tokens_until_fix=tt, tree_steps=steps, drivers=len(order),
               tokens_until_fix=ordered_tokens_until(g, Order(order), fix_set)[0], seconds=round(time.time() - t1, 1))
    e2 = s.engine(prune=True)
    o2, _ = e2.why([t for t, _ in targets], k0)
    why = dict(tokens_until_fix=ordered_tokens_until(g, Order(o2), fix_set)[0], drivers=len(o2))
    static = {f"k{k}": ordered_tokens_until(g, Cone(g, [t for t, _ in targets], k, mode="hops"), fix_set)[0] for k in (1, 2, 3, 4)}
    return dict(repair=rep, why=why, static=static)


def one(mid, kill):
    d = f"{EXT}/eth2/mut/{mid}"
    m = json.load(open(f"{d}/done.json"))
    s = Session.from_case(f"{d}/case.json")
    g = s.graph()
    buggy = os.path.realpath(m["mutated_file"])
    fix_lines = {(f, m["line"]) for f in g.files if os.path.realpath(f) == buggy}
    fix_set = {dr.id for dr in g.drivers if dr.lines & fix_lines}
    dut_files = sorted({f for f in g.files if not f.endswith("tb_eth.sv")})
    res = dict(id=mid, file=os.path.basename(buggy), line=m["line"], op=m["op"], failing_test=kill["failing_test"],
               design_tokens=sum(file_tokens(f) for f in dut_files), oracle_file=file_tokens(m["mutated_file"]),
               fix_drivers=len(fix_set))
    # (1) reference-free: the checker's first failure on the failing run
    sym = s.symptom()
    res["checker_symptom"] = sym.to_json() if sym else None
    if sym and sym.targets:
        res["checker"] = localize(s, sym.targets, sym.k, fix_set, fix_lines)
    # (2) golden diff on the same test: the first DUT output that differs from the golden recording
    gold = s.vcd(f"{EXT}/eth2/golden/{kill['failing_test']}.vcd")
    e = s.engine(others=[gold])
    outs = [k2 for _, dd, k2 in g.instances[s.dut]["ports"] if dd == "Out" and k2]
    f = GoldenDiff(gold, outs)(Trace(e))
    res["golden_symptom"] = f[0].to_json() if f else None
    if f:
        res["golden"] = localize(s, f[0].targets, f[0].k, fix_set, fix_lines)
    json.dump(res, open(f"{OUT}/{mid}.json", "w"), indent=1, default=str)
    c, gd = res.get("checker", {}), res.get("golden", {})
    print(mid, "checker: tree", c.get("repair", {}).get("tree_tokens_until_fix"), "why", c.get("why", {}).get("tokens_until_fix"),
          "| golden: tree", gd.get("repair", {}).get("tree_tokens_until_fix"), "why", gd.get("why", {}).get("tokens_until_fix"), flush=True)


def main(wid, nw):
    os.makedirs(OUT, exist_ok=True)
    kills = json.load(open(os.path.join(ROOT, "results", "eth2", "kills.json")))
    for mid in sorted(k for k, v in kills.items() if v["status"] == "killed")[wid::nw]:
        if not os.path.exists(f"{OUT}/{mid}.json"):
            one(mid, kills[mid])


if __name__ == "__main__":
    main(int(sys.argv[1]), int(sys.argv[2]))
