"""Design-agnostic evaluation: no CPU, no ISA model. The golden (previous good) RTL run is
the reference: the first DUT output that differs from it is the symptom, and the golden
value is the expected value.

  python3 dyn_generic.py --filelist F --top TOP --vcd-prefix tb.dut --golden g.vcd --vcd fail.vcd \
      --fix rtl/x.v:LINE [--out o.json]
"""
import argparse, json, os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pyslang
from chipctx.graph import build_graph
from chipctx.slice import Cone, ordered_tokens_until, file_tokens, ntok
from chipctx.vcd import VCD
from chipctx.dyn import Engine


def fmt_cv(cv):
    try:
        return hex(Engine._bits(cv)[1])
    except Exception:
        return str(cv)


class Order:
    def __init__(self, order):
        self.order = order


def first_output_divergence(g, top, gold, fail):
    outs = [k2 for _, d, k2 in g.instances[top]["ports"] if d == "Out" and k2]
    for k in range(min(gold.ncycles, fail.ncycles)):
        bad = []
        for o in outs:
            a, b = gold.raw(o, k), fail.raw(o, k)
            if a is not None and b is not None and a != b and "x" not in a:
                bad.append((o, pyslang.ConstantValue(pyslang.SVInt(f"{len(a)}'b{a}"))))
        if bad:
            return k, bad
    return None, []


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--filelist", required=True); ap.add_argument("--top", required=True)
    ap.add_argument("--vcd-prefix", default="tb.dut"); ap.add_argument("--golden", required=True)
    ap.add_argument("--vcd", required=True); ap.add_argument("--fix", action="append", default=[])
    ap.add_argument("--window", type=int, default=400); ap.add_argument("--max-nodes", type=int, default=12000)
    ap.add_argument("--out"); ap.add_argument("--define", action="append", default=[])
    ap.add_argument("--state-only", action="store_true", help="use only flop/latch states + inputs from the waveform")
    a = ap.parse_args()
    t0 = time.time()
    files = [l.strip() for l in open(a.filelist) if l.strip()]
    g = build_graph(a.top, files, [], a.define, {}, field_sensitive=False)
    design = sum(file_tokens(f) for f in g.files)
    gold, fail = VCD(a.golden, clock=None), VCD(a.vcd, clock=None)
    for v in (gold, fail):
        v.alias(a.vcd_prefix, a.top)
    eng = Engine(g, fail, cycle_window=a.window, order="surprise")
    eng.dut_path = a.top
    clocks = eng.clocks()
    for v in (gold, fail):
        v.set_clocks(clocks)
    eng.mark_inputs_early(others=[gold])
    k0, targets = first_output_divergence(g, a.top, gold, fail)
    if a.state_only:
        hid, live_codes, total = eng.state_only()
    fixset = set()
    for fx in a.fix:
        rel, ln = fx.rsplit(":", 1)
        fixset |= {(f, int(ln)) for f in g.files if f.endswith("/" + rel) or os.path.basename(f) == os.path.basename(rel)}
    fix_drv = {d.id for d in g.drivers if d.lines & fixset}
    res = dict(top=a.top, design_tokens=design, clocks=clocks, edges=fail.ncycles, fix_drivers=len(fix_drv),
               symptom=dict(edge=k0, signals=[t for t, _ in targets], expected=[str(v) for _, v in targets]))
    if a.state_only:
        res["state_only"] = dict(hidden_names=hid, traced_codes_left=live_codes, traced_codes_total=total)
    if k0 is None:
        res["status"] = "no divergence"
        print(json.dumps(res, indent=1)); return
    # value replacement + explanation tree
    eng.fix_lines, eng.fix_set = fixset, fix_drv
    t1 = time.time()
    order, info, terms = eng.repair(targets, k0, max_nodes=a.max_nodes)
    text, tt, steps = eng.narrative_tree(k0, root_prefix=a.top + ".")
    stext, st_, ssteps = eng.narrative_search(k0, root_prefix=a.top + ".")
    hit, _ = ordered_tokens_until(g, Order(order), fix_drv)
    res["repair"] = dict(tokens_until_fix=hit, tree_tokens_until_fix=tt, tree_steps=steps, drivers=len(order),
                         search_tokens_until_fix=st_, search_steps=ssteps,
                         seconds=round(time.time() - t1, 1), runs=eng.stats["runs"], fallback=eng.stats["fallback"],
                         scan_steps=eng.stats["scan_steps"], values_computed=eng.stats["v_computed"])
    # BFS why-slice on the same symptom
    e2 = Engine(g, fail, cycle_window=a.window, prune=True); e2.dut_path = a.top
    e2.mark_inputs_early()
    if a.state_only:
        e2.state_only()
    o2, _ = e2.why([t for t, _ in targets], k0)
    res["why"] = dict(tokens_until_fix=ordered_tokens_until(g, Order(o2), fix_drv)[0], drivers=len(o2),
                      novel_tokens_until_fix=ordered_tokens_until(g, Order(e2.novel_order), fix_drv)[0],
                      novel_drivers=e2.stats["novel_drivers"])
    # certified decisions: flip a narrow control value the why-slice visited, replay forward,
    # accept it if every DUT output then matches the golden run up to k0 + H
    H = 6
    outs = [k2 for _, d, k2 in g.instances[a.top]["ports"] if d == "Out" and k2]
    def check(ch):
        lo = min(ch) if ch else k0
        for kk in range(lo, min(k0 + H, fail.ncycles - 1) + 1):
            for o in outs:
                gv = gold.raw(o, kk)
                if gv is None or "x" in gv:
                    continue
                rv = e2.replayed(ch, o, kk)
                if rv is None or Engine._bits(rv)[1] != int(gv, 2):
                    return False
        return True
    t2 = time.time()
    cert = e2.certify(check, k0, min(k0 + H, fail.ncycles - 1))
    res["certify"] = dict(n=len(cert), tests=e2.stats["certify_tests"], seconds=round(time.time() - t2, 1),
                          decisions=[(c[0][len(a.top) + 1:], c[1] - k0, str(c[3]), str(c[2])) for c in cert[:5]])
    if cert:
        key, kc, alt, cur = min(cert, key=lambda c: c[1])          # most upstream certified cause
        e3 = Engine(g, fail, cycle_window=a.window, order="surprise"); e3.dut_path = a.top
        e3.fix_lines, e3.fix_set = fixset, fix_drv
        e3.repair([(key, alt)], kc, max_nodes=a.max_nodes)
        ctext, ct, _ = e3.narrative_tree(kc, root_prefix=a.top + ".")
        head = (f"CERTIFIED (forward replay): if {key[len(a.top) + 1:]} at edge {kc - k0:+d} had been {fmt_cv(alt)} "
                f"instead of {fmt_cv(cur)}, every output matches the reference through edge +{H}.\n")
        res["certify"]["tree_tokens_until_fix"] = (ntok(head) + ct) if ct is not None else None
        if a.out:
            open(a.out.replace(".json", ".cert.txt"), "w").write(head + ctext)
    res["static"] = {}
    for k in (1, 2, 3, 4):
        c = Cone(g, [t for t, _ in targets], k, mode="hops")
        res["static"][f"k{k}"] = ordered_tokens_until(g, c, fix_drv)[0]
    ff = [f for f, _ in fixset]
    res["oracle_file"] = file_tokens(ff[0]) if ff else None
    res["seconds"] = round(time.time() - t0, 1)
    print(json.dumps(res, indent=1, default=str))
    if a.out:
        json.dump(res, open(a.out, "w"), indent=1, default=str)
        open(a.out.replace(".json", ".tree.txt"), "w").write(text)
        open(a.out.replace(".json", ".search.txt"), "w").write(stext)


if __name__ == "__main__":
    main()
