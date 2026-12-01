"""Automatic localization by validated repair: walk the execution why-slice's statements in causal
order, try small edits, validate each by replay (failing run + reference run), stop at the
first edit that passes. Output: a localized line, a candidate fix, and its replay certificate.

Template families
  ops   : single-token edits (negate condition, ==/!=, &&/||, &/|, flip 1'b constant, drop a term)
  nonin : edits that cannot simply undo such a mutation: pick one arm of a ?: mux, add a term
          '&& X' / '&& !X' / '|| X' with a 1-bit signal of the same module that the slice reads
"""
import json, os, re, sys, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "bisect"))
from chipctx.graph import build_graph
from chipctx.vcd import VCD
from chipctx.dyn import Engine
from chipctx.patchcheck import check_patch, check_on_reference
from mutate import ops_for


def ternary_edits(line):
    m = re.search(r"(=\s*)(.+?)\?(.+?):(.+?);", line)
    if not m:
        return []
    out = []
    for arm in (m.group(3), m.group(4)):
        out.append(line[:m.start(2)] + arm.strip() + line[m.end(4):])
    return out


def term_edits(line, sigs):
    out = []
    m = re.search(r"\bif\s*\((.*)\)\s*(begin)?\s*$", line.split("//")[0])
    if m:
        c = m.group(1)
        for x in sigs:
            for t in (f"({c}) && !{x}", f"({c}) && {x}", f"({c}) || {x}"):
                out.append(line[:m.start(1)] + t + line[m.end(1):])
        return out
    m = re.search(r"(<?=\s*)([^;]+);", line.split("//")[0])
    if m and "?" not in m.group(2):
        for x in sigs:
            for t in (f"({m.group(2).strip()}) & ~{x}", f"({m.group(2).strip()}) | {x}"):
                out.append(line[:m.start(2)] + t + line[m.end(2):])
    return out


def search(files, top, prefix, golden, failing, ref_files, families=("ops", "nonin"), max_lines=25, max_checks=400,
           defines=(), workdir="/tmp/chipctx_repair"):
    t0 = time.time()
    os.makedirs(workdir, exist_ok=True)
    g = build_graph(top, files, [], list(defines), {}, field_sensitive=False)
    gold, fail = VCD(golden, clock=None), VCD(failing, clock=None)
    for v in (gold, fail):
        v.alias(prefix, top)
    e = Engine(g, fail, cycle_window=400, prune=True); e.dut_path = top
    for v in (gold, fail):
        v.set_clocks(e.clocks())
    e.mark_inputs_early(others=[gold])
    from dyn_generic import first_output_divergence
    k0, targets = first_output_divergence(g, top, gold, fail)
    order, _ = e.why([t for t, _ in targets], k0)
    # statement lines in causal order (the assignment / condition / binding itself)
    lines, seen = [], set()
    mod_sigs = {}
    for d in order:
        dr = g.drivers[d]
        for f, l in sorted(dr.lines):
            if (f, l) in seen or not any(os.path.realpath(f) == os.path.realpath(x) for x in files):
                continue
            seen.add((f, l)); lines.append((f, l, dr.inst))
        for n in dr.deps:
            info = g.nodes.get(n)
            if info and info.type_str in ("logic", "reg", "wire", "bit", "logic[0:0]") and n.startswith(dr.inst + "."):
                mod_sigs.setdefault(dr.inst, []).append(n[len(dr.inst) + 1:])
    checks, tried = 0, []
    for rank, (f, l, inst) in enumerate(lines[:max_lines]):
        src = open(f, errors="ignore").read().split("\n")
        line = src[l - 1]
        edits = []
        if "ops" in families:
            edits += [line[:o[1]] + o[3] + line[o[2]:] for o in ops_for(line)]
        if "nonin" in families:
            sigs = [x for x in dict.fromkeys(mod_sigs.get(inst, [])) if "." not in x and x not in line][:6]
            edits += ternary_edits(line) + term_edits(line, sigs)
        for new in dict.fromkeys(edits):
            if new == line or checks >= max_checks:
                continue
            P = list(src); P[l - 1] = new
            pf = os.path.join(workdir, os.path.basename(f)); open(pf, "w").write("\n".join(P))
            checks += 1
            try:
                a = check_patch(files, top, prefix, golden, failing, pf, f, defines=defines)
            except Exception:
                continue                     # edit does not elaborate: not a candidate
            if not a.get("ok"):
                continue
            rf = next((x for x in ref_files if os.path.basename(x) == os.path.basename(f)), None)
            try:
                b = check_on_reference(ref_files, top, prefix, golden, pf, rf, defines=defines) if rf else {"ok": True}
            except Exception:
                continue
            if b.get("ok"):
                return dict(found=True, file=os.path.basename(f), line=l, rank=rank, edit=new.strip(), original=line.strip(),
                            checks=checks, seconds=round(time.time() - t0, 1), symptom_edge=k0)
    return dict(found=False, checks=checks, lines_tried=min(len(lines), max_lines), seconds=round(time.time() - t0, 1))


if __name__ == "__main__":
    c = json.load(open(sys.argv[1]))
    files = [l.strip() for l in open(c["filelist"]) if l.strip()]
    ref = [l.strip() for l in open(c.get("reference_filelist", c["filelist"])) if l.strip()]
    fam = tuple(sys.argv[2].split(",")) if len(sys.argv) > 2 else ("ops", "nonin")
    print(json.dumps(search(files, c["top"], c.get("vcd_prefix", "tb.dut"), c["golden_vcd"], c["failing_vcd"], ref, fam,
                            defines=c.get("defines", [])), indent=1))
