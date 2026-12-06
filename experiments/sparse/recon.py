"""Partial recordings: reduce a full recording to state + inputs (chipctx.sparse.classify / strip_vcd),
expand it again (chipctx.sparse.expand), and compare every dropped signal at every state with the
full recording.
  python3 experiments/sparse/recon.py eth <mutant> | ibex <mutant>   -> one JSON line"""
import json, os, sys, time
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT); sys.path.insert(0, os.path.join(ROOT, "experiments", "ibex"))
from chipctx.session import Session
from chipctx import sparse
from chipctx.vcd import VCD
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))


def load(kind, mid):
    if kind == "eth":
        return Session.from_case(f"{EXT}/eth2/mut/{mid}/case.json")
    import ibex2_validate as iv
    m = json.load(open(f"{ROOT}/results/mut/{mid}.json"))
    return iv.session(mid, m)[0]


reduce_and_expand, compare = sparse.reduce_and_expand, sparse.compare


def main(kind, mid):
    s = load(kind, mid)
    out = os.path.join(EXT, "sparse", kind, mid); os.makedirs(out, exist_ok=True)
    red, exp, st, full, keep = reduce_and_expand(s, s.failing_vcd, out)
    t0 = time.time()
    res, bad, names = compare(full, keep, exp)
    absent = [n for n in names if not VCD(exp, clock=None).has(n)][:8] if res["absent"] else []
    print(json.dumps(dict(case=f"{kind} {mid}", **st, names_dropped=len(names), **res)))
    for x in bad:
        print("   MISMATCH", x)
    for x in absent:
        print("   ABSENT", x)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
