"""Single-token RTL edit operators, shared by mutation analysis (experiments/ibex/mutate.py)
and automatic repair search (chipctx/repair_search.py).

ops_for(line) -> [(op name, start, end, replacement)] over the code part of one source line:
  drop_and / drop_or / drop_land : remove one '& term' / '| term' / '&& term'
  and_or / land_lor              : swap '&' <-> '|', '&&' <-> '||'
  eq_ne                          : swap '==' <-> '!='
  neg_if                         : if (c) -> if (!(c))   (condition on one line)
  const                          : 1'b0 <-> 1'b1
"""
import re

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


def wrong_edit(m, lines, seed=None):
    """A plausible WRONG fix for single-line mutant m (dict with line, start, new, before, id): a different
    single-token edit of the mutated line that does not touch the mutated span (so it cannot undo the
    mutation), else an edit of a nearby line. Returns (line number, new text) or None."""
    import random
    ops = ops_for(lines[m["line"] - 1])
    random.Random(seed if seed is not None else m["id"]).shuffle(ops)
    for op in ops:
        if op[1] <= m["start"] + len(m["new"]) and op[2] >= m["start"]:
            continue
        s = lines[m["line"] - 1]; new = s[:op[1]] + op[3] + s[op[2]:]
        if new.strip() != m["before"].strip() and new != s:
            return m["line"], new
    for dl in (1, -1, 2, -2, 3, -3):
        ln = m["line"] + dl
        if 0 < ln <= len(lines) and ops_for(lines[ln - 1]):
            op = ops_for(lines[ln - 1])[0]; s = lines[ln - 1]
            return ln, s[:op[1]] + op[3] + s[op[2]:]
    return None
