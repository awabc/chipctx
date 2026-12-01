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
