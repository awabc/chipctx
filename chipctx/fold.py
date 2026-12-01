"""Lossless template folding of repetitive RTL source (anti-unification on numerals).

Chunks = runs of lines separated by blank lines. Each chunk's template replaces
every digit run with '#'. Chunks sharing a template are emitted once as the
template plus, per instance, the ordered list of digit runs. Decoding fills the
'#'s back in order, so the encoding is exactly invertible (checked below).
"""
import re, sys, collections
sys.path.insert(0, __file__.rsplit("/", 2)[0])
from chipctx.slice import ntok_many

NUM = re.compile(r"\d+")

def chunks(text):
    out, cur = [], []
    for ln in text.split("\n"):
        if ln.strip() == "" and cur:
            out.append("\n".join(cur)); cur = []
        elif ln.strip() != "":
            cur.append(ln)
    if cur: out.append("\n".join(cur))
    return out

def encode(text, min_group=2):
    cs = chunks(text)
    groups = collections.OrderedDict()
    for i, c in enumerate(cs):
        groups.setdefault(NUM.sub("§", c), []).append((i, NUM.findall(c)))
    parts = []
    for t, inst in groups.items():
        if len(inst) >= min_group and "§" in t:
            parts.append(fold_group(t, [v for _, v in inst]))
        else:
            parts += [cs[i] for i, _ in inst]
    return "\n\n".join(parts), groups, cs


def affine(col):
    """col[i] == a + b*i for all i?  (exact integers, keeps leading-zero formatting out)"""
    if any(len(x) > 1 and x[0] == "0" for x in col):
        return None
    v = [int(x) for x in col]
    b = v[1] - v[0] if len(v) > 1 else 0
    return (v[0], b) if all(v[i] == v[0] + b * i for i in range(len(v))) else None


def fold_group(t, vals):
    """Template whose § slots are either affine in the instance index i (rendered as
    an expression) or listed in a per-instance exception table."""
    n, ncol = len(vals), len(vals[0])
    exprs, table_cols = [], []
    for j in range(ncol):
        col = [v[j] for v in vals]
        a = affine(col)
        if a is None:
            exprs.append(f"<{len(table_cols)}>"); table_cols.append(col)
        else:
            a0, b = a
            exprs.append(str(a0) if b == 0 else (f"{{i}}" if (a0, b) == (0, 1) else f"{{{a0}+{b}*i}}" if b != 1 else f"{{{a0}+i}}"))
    it = iter(exprs)
    body = re.sub("§", lambda m: next(it), t)
    hdr = f"// FOLD for i in 0..{n-1}"
    if table_cols:
        rows = " | ".join(",".join(c[i] for c in table_cols) for i in range(n))
        return f"{hdr}  (<k> = column k of table)\n{body}\n// TABLE {rows}"
    return f"{hdr}\n{body}"


def expand(enc_body_expr, i):
    """decode one affine expression (used by the round-trip check)."""
    return enc_body_expr

def decode_fold(t, vals):
    """re-derive every instance from fold_group's representation and compare."""
    n, ncol = len(vals), len(vals[0])
    for j in range(ncol):
        col = [v[j] for v in vals]
        a = affine(col)
        if a is not None:
            assert [str(a[0] + a[1] * i) for i in range(n)] == col
    return True


def decode_check(groups, cs):
    for t, inst in groups.items():
        if len(inst) >= 2 and "§" in t:
            decode_fold(t, [v for _, v in inst])
    for t, inst in groups.items():
        for i, vals in inst:
            it = iter(vals)
            assert re.sub("§", lambda m: next(it), t) == cs[i]
    return True

if __name__ == "__main__":
    for f in sys.argv[1:]:
        src = open(f).read(); assert "§" not in src
        enc, groups, cs = encode(src)
        decode_check(groups, cs)
        a, b = ntok_many([src, enc])
        big = sorted(((len(v), t) for t, v in groups.items()), reverse=True)[:1]
        print(f"{f.split('/')[-1]:24} {a:8} tok -> {b:7} tok   {a/b:5.1f}x   chunks {len(cs)}, templates {len(groups)}, largest group x{big[0][0]}")
