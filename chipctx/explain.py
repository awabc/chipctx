"""chipctx explain: a counterfactual causal explanation of a failing simulation, sized for an
LLM agent's context.

  python -m chipctx.explain --build <verilator build dir (has the .vc)> --vcd <failing run.vcd>
                            --elf <program.elf> [--budget 4000] [--window 200]

Steps
  1. symptom: first architectural event where RVFI disagrees with the ISA reference (chipctx.iss),
     mapped to the data bus / register-file write port, with its expected value.
  2. counterfactual search backwards through the recorded execution: at each (signal, cycle) keep
     only inputs whose single replacement (by a value the signal takes elsewhere in the run, or an
     algebraic delta) repairs the output; propagate the expected value and its care bits.
  3. render: depth-first explanation tree, most plausible branch first, infeasible branches
     (needing reset / instruction memory / other testbench inputs to change) removed, renaming
     hops folded, only executed source lines shown.
"""
import argparse, os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from chipctx.simtarget import from_vc, find_vc
from chipctx.graph import build_graph
from chipctx.vcd import VCD
from chipctx.symptom import first_divergence, interface_symptom, expected_iface
from chipctx.dyn import Engine
from chipctx.slice import ntok


def explain(build, vcd_path, elf, window=200, max_nodes=4000, root_prefix="ibex_simple_system.u_top.u_ibex_top."):
    top, files, inc, defs, params = from_vc(find_vc(build))
    g = build_graph(top, files, inc, defs, params, field_sensitive=False)
    vcd = VCD(vcd_path)
    div = first_divergence(elf, vcd)
    if div is None:
        return None, "no divergence from the ISA reference: the run passes"
    isym = interface_symptom(div, vcd)
    targets = expected_iface(div, isym, vcd)
    eng = Engine(g, vcd, cycle_window=window, order="surprise")
    eng.repair(targets, isym["cycle"], max_nodes=max_nodes)
    text, _, steps = eng.narrative_tree(isym["cycle"], root_prefix=root_prefix)
    head = (f"# failing run: architectural event #{div['index']} expected {div['expected']}, got {div['got']}\n"
            f"# observed at cycle {isym['cycle']} on {', '.join(t.rsplit('.', 1)[1] for t, _ in targets)}\n"
            f"# each step: [cycle offset] signal is <actual>, should be <expected>/<care bits>; "
            f"source = executed lines only\n")
    return head, text


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--build", required=True); ap.add_argument("--vcd", required=True); ap.add_argument("--elf", required=True)
    ap.add_argument("--budget", type=int, default=0, help="truncate the explanation to this many tokens")
    ap.add_argument("--window", type=int, default=200)
    a = ap.parse_args()
    head, text = explain(a.build, a.vcd, a.elf, a.window)
    if head is None:
        print(text); return
    if a.budget:
        out, lines = [], text.split("\n")
        for ln in lines:
            out.append(ln)
            if ntok("\n".join(out)) > a.budget:
                out.append(f"# ... truncated at {a.budget} tokens"); break
        text = "\n".join(out)
    print(head + text)


if __name__ == "__main__":
    main()
