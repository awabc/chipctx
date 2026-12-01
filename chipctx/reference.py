"""Golden-run reference: case files, filelists, and the first output that diverges from the
reference run (the design-agnostic symptom).

Case file (JSON):
  {"filelist": "files.f", "top": "dut", "vcd_prefix": "tb.dut",
   "golden_vcd": "golden.vcd", "failing_vcd": "bug.vcd",
   "reference_filelist": "...",  # optional: the reference (good) RTL, for patch check B
   "defines": []}
Relative paths in a case file are resolved against the case file's directory, and relative
entries in a filelist against the filelist's directory. `$VARS` and `~` are expanded.
"""
import json, os


def _resolve(p, base):
    p = os.path.expanduser(os.path.expandvars(p))
    return p if os.path.isabs(p) else os.path.normpath(os.path.join(base, p))


def read_filelist(path):
    base = os.path.dirname(os.path.abspath(path))
    return [_resolve(l.strip(), base) for l in open(path) if l.strip() and not l.lstrip().startswith(("#", "//"))]


def load_case(path):
    c = json.load(open(path))
    base = os.path.dirname(os.path.abspath(path))
    for k in ("filelist", "reference_filelist", "golden_vcd", "failing_vcd"):
        if c.get(k):
            c[k] = _resolve(c[k], base)
    return c


def first_output_divergence(g, top, gold, fail):
    """First edge k at which any output port of `top` differs between the golden and failing
    VCDs (ignoring X in the golden run). Returns (k, [(port key, golden ConstantValue)])."""
    import pyslang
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
