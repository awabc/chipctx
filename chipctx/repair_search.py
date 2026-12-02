"""Automatic localization by validated repair (search_session: reference-free, spec + testbench-in-the-loop
replay; search: the original golden-run version, kept to reproduce results/ethrepair): walk the execution why-slice's statements in causal
order, try small edits, validate each by replay (failing run + reference run), stop at the
first edit that passes. Output: a localized line, a candidate fix, and its replay certificate.

Template families
  ops   : single-token edits (negate condition, ==/!=, &&/||, &/|, flip 1'b constant, drop a term)
  nonin : edits that cannot simply undo such a mutation: pick one arm of a ?: mux, add a term
          '&& X' / '&& !X' / '|| X' with a 1-bit signal of the same module that the slice reads
"""
import json, os, re, sys, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from chipctx.graph import build_graph
from chipctx.vcd import VCD
from chipctx.dyn import Engine
from chipctx.patchcheck import check_patch, check_on_reference
from chipctx.edits import ops_for
from chipctx.reference import first_output_divergence, load_case, read_filelist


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


def search_session(session, families=("ops", "nonin"), max_lines=25, max_checks=400, workdir=None, resim=False):
    """Reference-free repair search: statements of the execution why-slice from the spec's symptom, in
    causal order (DUT code only); small edits of each, validated by testbench-in-the-loop replay of every
    recorded test (chipctx.validate). Stops at the first CERTIFIED edit; OPEN edits (undecided beyond a
    horizon) are collected and, with resim=True, decided by re-simulation."""
    from chipctx.validate import validate_patch
    import tempfile
    t0 = time.time()
    workdir = workdir or tempfile.mkdtemp(prefix="chipctx_repair_")
    os.makedirs(workdir, exist_ok=True)
    sym = session.symptom()
    if sym is None or not sym.targets:
        return dict(found=False, reason="no signal-level symptom", seconds=round(time.time() - t0, 1))
    g = session.graph()
    e = session.engine(prune=True)
    order, _ = e.why([t for t, _ in sym.targets], sym.k)
    design = {os.path.realpath(f) for f in session.files}
    lines, seen, mod_sigs = [], set(), {}
    for d in order:
        dr = g.drivers[d]
        if not (dr.inst == session.dut or dr.inst.startswith(session.dut + ".")):
            continue                               # never edit the testbench
        for f, l in sorted(dr.lines):
            if (f, l) in seen or os.path.realpath(f) not in design:
                continue
            seen.add((f, l)); lines.append((f, l, dr.inst))
        for n in dr.deps:
            info = g.nodes.get(n)
            if info and info.type_str in ("logic", "reg", "wire", "bit", "logic[0:0]") and n.startswith(dr.inst + "."):
                mod_sigs.setdefault(dr.inst, []).append(n[len(dr.inst) + 1:])
    checks, opens, verdicts = 0, [], {}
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
            pf = os.path.join(workdir, f"c{checks:04d}_" + os.path.basename(f)); open(pf, "w").write("\n".join(P))
            checks += 1
            r = validate_patch(session, pf, target=f, stop_on_fail=True)
            verdicts[r["verdict"]] = verdicts.get(r["verdict"], 0) + 1
            cand = dict(file=os.path.basename(f), line=l, rank=rank, edit=new.strip(), original=line.strip(), patch=pf,
                        seconds_to_decide=r["seconds"])
            if r["verdict"] == "CERTIFIED":
                return dict(found=True, certified=True, **cand, checks=checks, verdicts=verdicts, opens=opens,
                            seconds=round(time.time() - t0, 1), symptom_edge=sym.k)
            if r["verdict"] == "OPEN":
                opens.append(dict(cand, horizons={t: x.get("horizon") for t, x in r["tests"].items()}))
                if resim:
                    from chipctx.validate import resimulate
                    rs = resimulate(session, pf, f)
                    opens[-1]["resim_ok"] = rs["ok"]
                    if rs["ok"]:
                        return dict(found=True, certified=True, by_resim=True, **cand, checks=checks, verdicts=verdicts,
                                    opens=opens, seconds=round(time.time() - t0, 1), symptom_edge=sym.k)
    return dict(found=False, checks=checks, verdicts=verdicts, opens=opens, lines_tried=min(len(lines), max_lines),
                seconds=round(time.time() - t0, 1))


if __name__ == "__main__":
    c = load_case(sys.argv[1])
    fam = tuple(sys.argv[2].split(",")) if len(sys.argv) > 2 else ("ops", "nonin")
    if c.get("checker") or not c.get("golden_vcd"):
        from chipctx.session import Session
        print(json.dumps(search_session(Session.from_case(sys.argv[1]), fam, resim="--resim" in sys.argv), indent=1))
    else:                                          # legacy: golden-run reference (check A + check B)
        files = read_filelist(c["filelist"])
        ref = read_filelist(c.get("reference_filelist", c["filelist"]))
        print(json.dumps(search(files, c["top"], c.get("vcd_prefix", "tb.dut"), c["golden_vcd"], c["failing_vcd"], ref, fam,
                                defines=c.get("defines", [])), indent=1))
