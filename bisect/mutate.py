"""Single-line RTL mutants for fault-localization evaluation.

  python3 mutate.py list  <ibex checkout> N SEED   > mutants.jsonl
  python3 mutate.py apply <ibex checkout> <mutant json>

Operators (each keeps the line count, so the mutated line number is the fix line):
  drop_and / drop_or : remove one '& term' / '| term'          (missing-condition bugs, like Zcmp)
  and_or             : swap one binary '&' <-> '|'
  eq_ne              : swap '==' <-> '!='
  neg_if             : if (c) -> if (!(c))                      (condition on one line)
  const              : 1'b0 <-> 1'b1
Lines in RVFI/tracer/assertion/debug-only code and comments are excluded.
"""
import json, os, random, re, sys

FILES = ["ibex_if_stage", "ibex_id_stage", "ibex_controller", "ibex_decoder", "ibex_compressed_decoder",
         "ibex_alu", "ibex_load_store_unit", "ibex_wb_stage", "ibex_ex_block", "ibex_multdiv_fast",
         "ibex_prefetch_buffer", "ibex_fetch_fifo", "ibex_cs_registers", "ibex_core", "ibex_counter"]
TERM = r"~?\s*\(?[A-Za-z_][\w\.]*(?:\[[^\]]*\])?\)?"


def ops_for(line):
    s = line.split("//")[0]
    out = []
    for m in re.finditer(r"(?<![&|])\s&\s*(" + TERM + r")(?![\w\.\[])", s):
        out.append(("drop_and", m.start(), m.end(), ""))
    for m in re.finditer(r"(?<![&|])\s\|\s*(" + TERM + r")(?![\w\.\[])", s):
        out.append(("drop_or", m.start(), m.end(), ""))
    for m in re.finditer(r"(?<=\s)&(?=\s)", s):
        out.append(("and_or", m.start(), m.end(), "|"))
    for m in re.finditer(r"(?<=\s)\|(?=\s)", s):
        out.append(("and_or", m.start(), m.end(), "&"))
    for m in re.finditer(r"\s&&\s*(" + TERM + r")(?![\w\.\[])", s):
        out.append(("drop_land", m.start(), m.end(), ""))
    for m in re.finditer(r"&&|\|\|", s):
        out.append(("land_lor", m.start(), m.end(), "||" if m.group() == "&&" else "&&"))
    for m in re.finditer(r"==|!=", s):
        out.append(("eq_ne", m.start(), m.end(), "!=" if m.group() == "==" else "=="))
    m = re.search(r"\bif\s*\((.*)\)\s*(begin)?\s*$", s)
    if m and m.group(1).count("(") == m.group(1).count(")"):
        out.append(("neg_if", m.start(1), m.end(1), "!(" + m.group(1) + ")"))
    for m in re.finditer(r"1'b[01]", s):
        out.append(("const", m.start(), m.end(), "1'b1" if m.group() == "1'b0" else "1'b0"))
    return out


def candidates(root):
    res = []
    for f in FILES:
        p = os.path.join(root, "rtl", f + ".sv")
        if not os.path.exists(p):
            continue
        skip = 0
        for i, line in enumerate(open(p), 1):
            t = line.strip()
            if re.match(r"`ifdef\s+(RVFI|INC_ASSERT)|`ifndef\s+SYNTHESIS", t):
                skip += 1; continue
            if skip and t.startswith("`endif"):
                skip -= 1; continue
            if skip or not t or t.startswith(("//", "`", "input", "output", "logic", "parameter", "localparam",
                                                 "import", "module", ")", "typedef")):
                continue
            if re.search(r"rvfi|ASSERT|debug|dbg|pmp|tracer|icache|lockstep|dummy|scramble|ecc|intg", t, re.I):
                continue
            if not ("=" in t or t.startswith(("if", "end else if", "else if", "assign"))):
                continue
            for op in ops_for(line):
                res.append(dict(file=f"rtl/{f}.sv", line=i, op=op[0], start=op[1], end=op[2], new=op[3],
                                before=line.rstrip("\n")))
    return res


def candidates_files(files):
    """same operators over an arbitrary (Verilog or SystemVerilog) file list."""
    res = []
    for p in files:
        skip = 0
        in_fn = False
        for i, line in enumerate(open(p, errors="ignore"), 1):
            t = line.strip()
            if re.match(r"^function\b", t):
                in_fn = True
            if in_fn:
                if t.startswith("endfunction"):
                    in_fn = False
                continue                       # constant mask generators etc.
            if re.match(r"`ifdef|`ifndef", t):
                skip += 1; continue
            if skip and t.startswith("`endif"):
                skip -= 1; continue
            if skip or not t or t.startswith(("//", "/*", "*", "`", "input", "output", "inout", "reg ", "wire ", "integer",
                                                 "parameter", "localparam", "genvar", "module", ")", "(", "#")):
                continue
            if not ("=" in t or t.startswith(("if", "end else if", "else if", "assign"))):
                continue
            for op in ops_for(line):
                res.append(dict(file=p, line=i, op=op[0], start=op[1], end=op[2], new=op[3], before=line.rstrip("\n")))
    return res


def apply_copy(m, outdir):
    """write a mutated copy of m['file'] into outdir; return its path."""
    L = open(m["file"], errors="ignore").read().split("\n")
    s = L[m["line"] - 1]
    assert s == m["before"], "file changed"
    L[m["line"] - 1] = s[:m["start"]] + m["new"] + s[m["end"]:]
    os.makedirs(outdir, exist_ok=True)
    q = os.path.join(outdir, os.path.basename(m["file"]))
    open(q, "w").write("\n".join(L))
    return q


def apply(root, m):
    p = os.path.join(root, m["file"])
    L = open(p).read().split("\n")
    s = L[m["line"] - 1]
    assert s == m["before"], "file changed"
    L[m["line"] - 1] = s[:m["start"]] + m["new"] + s[m["end"]:]
    open(p, "w").write("\n".join(L))
    return L[m["line"] - 1]


if __name__ == "__main__":
    if sys.argv[1] == "list":
        root, n, seed = sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
        c = candidates(root)
        R = random.Random(seed)
        # stratify: at most one mutant per line, sample lines uniformly
        bylines = {}
        for m in c:
            bylines.setdefault((m["file"], m["line"]), []).append(m)
        keys = sorted(bylines)
        R.shuffle(keys)
        for i, kk in enumerate(keys[:n]):
            m = R.choice(bylines[kk]); m["id"] = f"m{i:03d}"
            print(json.dumps(m))
        print(f"# {len(c)} candidate mutations on {len(bylines)} lines", file=sys.stderr)
    elif sys.argv[1] == "list_files":
        files = [l.strip() for l in open(sys.argv[2]) if l.strip()]
        n, seed = int(sys.argv[3]), int(sys.argv[4])
        c = candidates_files(files)
        if len(sys.argv) > 5:                      # restrict to live elaborated code: top module name
            sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
            from chipctx.graph import build_graph
            g = build_graph(sys.argv[5], files, [], [], {}, field_sensitive=False)
            live = set()
            for d in g.drivers:
                if not d.dead and d.kind not in ("param", "fn", "inst"):
                    live |= {(os.path.realpath(f), l) for f, l in d.lines}
            c = [m for m in c if (os.path.realpath(m["file"]), m["line"]) in live]
        R = random.Random(seed)
        bylines = {}
        for m in c:
            bylines.setdefault((m["file"], m["line"]), []).append(m)
        keys = sorted(bylines); R.shuffle(keys)
        for i, kk in enumerate(keys[:n]):
            m = R.choice(bylines[kk]); m["id"] = f"e{i:03d}"
            print(json.dumps(m))
        print(f"# {len(c)} candidate mutations on {len(bylines)} lines", file=sys.stderr)
    elif sys.argv[1] == "apply":
        print(apply(sys.argv[2], json.loads(sys.argv[3])))
