"""Evaluate dynamic causal slicing ("why-slice") on a failing simulation.

  python3 dyn_eval.py --build <verilator build dir (TRACE=1)> --vcd <failing run .vcd>
                      --elf <test.elf> --fix rtl/ibex_if_stage.sv:418 [--fix ...] [-k 3]

1. Automatic symptom: first RVFI event that disagrees with the ISA reference (chipctx.iss).
2. why-slice backwards from that (signal, cycle) through the recorded execution.
3. Tokens until a driver containing a fix line appears, for the why-slice and for the
   static cycle-bounded cone (same graph, same symptom), plus total slice sizes.
"""
import argparse, json, os, sys, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
from chipctx.simtarget import from_vc, find_vc
from chipctx.graph import build_graph
from chipctx.slice import Cone, ordered_tokens_until, file_tokens
from chipctx.vcd import VCD
from chipctx.symptom import first_divergence, interface_symptom, verified_register_values, expected_iface
import re
from chipctx.dyn import Engine


class Order:
    def __init__(self, order):
        self.order = order


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--build", required=True); ap.add_argument("--vcd", required=True)
    ap.add_argument("--elf", required=True); ap.add_argument("--fix", action="append", required=True)
    ap.add_argument("-k", type=int, default=3); ap.add_argument("--window", type=int, default=200)
    ap.add_argument("--out"); ap.add_argument("--prune", action="store_true")
    ap.add_argument("--symptom", default="rvfi", choices=["rvfi", "iface"])
    ap.add_argument("--trust", action="store_true", help="cut at register values verified by the ISA reference")
    ap.add_argument("--order", default="bfs", choices=["bfs", "tokens", "surprise"])
    ap.add_argument("--repair", action="store_true", help="temporal value replacement: follow only error-carrying inputs")
    a = ap.parse_args()
    t0 = time.time()
    top, files, inc, defs, params = from_vc(find_vc(a.build))
    missing = [f for f in files if not os.path.exists(f)]
    if missing:
        sys.exit(f"missing {len(missing)} source files, e.g. {missing[0]}")
    g = build_graph(top, files, inc, defs, params, field_sensitive=False)
    design = sum(file_tokens(f) for f in g.files)
    fixset = set()
    for fx in a.fix:
        rel, ln = fx.rsplit(":", 1)
        for f in g.files:
            if f.endswith("/" + rel):
                fixset.add((f, int(ln)))
    fix_drv = {d.id for d in g.drivers if d.lines & fixset}
    vcd = VCD(a.vcd)
    sym = first_divergence(a.elf, vcd)
    res = dict(vcd=os.path.basename(a.vcd), design_tokens=design, fix_lines=sorted(f"{os.path.basename(f)}:{l}" for f, l in fixset),
               fix_drivers=len(fix_drv), symptom=sym)
    if not sym or not sym["signals"]:
        print(json.dumps(res, indent=1, default=str)); return
    targets, kk = sym["signals"], sym["cycle"]
    if a.symptom == "iface":
        isym = interface_symptom(sym, vcd)
        res["iface_symptom"] = isym
        targets, kk = isym["signals"], isym["cycle"]
    trusted = None
    if a.trust:
        V = verified_register_values(a.elf, sym)
        pat = re.compile(r"register_file_i\.(?:rf_reg\[(\d+)\]|g_rf_flops\[(\d+)\]\.rf_reg_q)$")
        def trusted(key, k):
            m = pat.search(key)
            if not m:
                return False
            r = int(m.group(1) or m.group(2))
            v = vcd.int(key, k)
            return v is not None and v in V[r]
    eng = Engine(g, vcd, cycle_window=a.window, prune=a.prune, trusted=trusted, order=a.order)
    # the instruction memory is part of the environment: let the search invert it
    from chipctx.iss import load_elf
    mem = load_elf(a.elf); T = "ibex_simple_system.u_top.u_ibex_top."
    image = {}
    for addr in sorted(mem):
        if addr % 4 == 0:
            image[addr] = sum(mem.get(addr + i, 0) << (8 * i) for i in range(4))
    for addr in list(image):                      # 16-bit aligned fetches too
        if addr + 2 in mem:
            image[addr + 2] = sum(mem.get(addr + 2 + i, 0) << (8 * i) for i in range(4))
    eng.add_memory_port(T + "instr_rdata_i", T + "instr_addr_o", T + "instr_req_o", T + "instr_gnt_i", T + "instr_rvalid_i", image)
    t1 = time.time()
    terminals = None
    if a.repair:
        from chipctx.symptom import control_targets
        ct = control_targets(sym, vcd)
        if ct is not None:
            tx, kk0 = ct, sym["cycle"]                    # control-flow / event divergence: RVFI level
            isym = dict(cycle=kk0, signals=[t for t, _ in ct])
        else:
            isym = res.get("iface_symptom") or interface_symptom(sym, vcd)
            tx = expected_iface(sym, isym, vcd)
        res["repair_targets"] = [(t, str(v)) for t, v in tx]
        res["divergence_kind"] = sym.get("kind", "value")
        order, info, terminals = eng.repair(tx, isym["cycle"])
        targets, kk = isym["signals"], isym["cycle"]
    else:
        order, info = eng.why(targets, kk)
    sym = dict(sym, signals=targets, cycle=kk)
    t2 = time.time()
    hit, pos = ordered_tokens_until(g, Order(order), fix_drv)
    novel_hit = ordered_tokens_until(g, Order(eng.novel_order), fix_drv)[0] if hasattr(eng, "novel_order") else None
    total, _ = ordered_tokens_until(g, Order(order), {order[-1]}) if order else (0, 0)
    first_fix = next((d for d in order if d in fix_drv), None)
    res["why"] = dict(drivers=len(order), total_tokens=total, tokens_until_fix=hit, fix_rank=pos,
                      fix_cycle_back=(sym["cycle"] - info[first_fix][0]) if first_fix is not None else None,
                      fix_depth=info[first_fix][1] if first_fix is not None else None,
                      runs=eng.stats["runs"], fallback_runs=eng.stats["fallback"],
                      values_vcd=eng.stats["v_vcd"], values_computed=eng.stats["v_computed"],
                      values_unknown=eng.stats["v_unknown"], nodes=eng.stats["nodes"], seconds=round(t2 - t1, 1),
                      novel_tokens_until_fix=novel_hit, novel_drivers=eng.stats["novel_drivers"],
                      prune=a.prune, reads=eng.stats["reads"], reads_kept=eng.stats["reads_kept"],
                      trusted_cuts=eng.stats["trusted_cuts"], order=a.order, symptom=a.symptom, trust=a.trust)
    if terminals is not None:
        res["why"]["terminals"] = [(t[0].replace("ibex_simple_system.u_top.u_ibex_top.", ""), t[1], t[2]) for t in terminals[:30]]
        res["why"]["n_terminals"] = len(terminals)
        res["why"]["repairs"] = eng.stats["repairs"]; res["why"]["ov_runs"] = eng.stats["ov_runs"]
        fixed = [t for t in terminals if any(d in fix_drv for d in eng.g.drivers_of.get(t[0]) or [])]
        eng.fix_lines = fixset
        text, nt = eng.narrative(kk, root_prefix="ibex_simple_system.u_top.u_ibex_top.", fix_drv=fix_drv)
        from chipctx.slice import ntok
        res["why"]["narrative_tokens_until_fix"] = nt
        res["why"]["narrative_tokens_total"] = ntok(text)
        res["why"]["narrative_steps"] = len(eng.rnodes)
        eng.fix_set = fix_drv
        ttext, tt, tsteps = eng.narrative_tree(kk, root_prefix="ibex_simple_system.u_top.u_ibex_top.", fix_drv=fix_drv)
        stext, st_, _ = eng.narrative_search(kk, root_prefix="ibex_simple_system.u_top.u_ibex_top.")
        res["why"]["search_tokens_until_fix"] = st_
        res["why"]["tree_tokens_until_fix"] = tt
        res["why"]["tree_tokens_total"] = ntok(ttext)
        res["why"]["tree_steps"] = tsteps
        if a.out:
            open(a.out.replace(".json", ".narrative.txt"), "w").write(text)
            open(a.out.replace(".json", ".tree.txt"), "w").write(ttext)
        res["why"]["fix_is_terminal"] = bool(fixed)
    res["static"] = {}
    for k in range(0, a.k + 1):
        c = Cone(g, sym["signals"], k, mode="hops")
        h, p = ordered_tokens_until(g, c, fix_drv)
        tot, _ = ordered_tokens_until(g, c, {c.order[-1]}) if c.order else (0, 0)
        res["static"][f"k{k}"] = dict(drivers=len(c.order), total_tokens=tot, tokens_until_fix=h, fix_in_cone=bool(fix_drv & set(c.order)))
    res["seconds_total"] = round(time.time() - t0, 1)
    # show the causal chain up to the fix (for inspection)
    chain = []
    for d in order[:(pos or 40)]:
        dr = g.drivers[d]
        f, l = min(dr.lines) if dr.lines else ("?", 0)
        chain.append(f"{os.path.basename(f)}:{l} [{dr.kind}] -{sym['cycle'] - info[d][0]}cyc")
    res["chain_head"] = chain
    print(json.dumps(res, indent=1, default=str))
    if a.out:
        json.dump(res, open(a.out, "w"), indent=1, default=str)


if __name__ == "__main__":
    main()
