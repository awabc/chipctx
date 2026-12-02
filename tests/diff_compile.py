"""Differential check of compiled units against the reference evaluator (Run): every unit of a session,
executed on recorded values at a sample of edges; written keys and values must agree exactly.
  python3 tests/diff_compile.py <case.json> [edges...]"""
import os, sys, random
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
from chipctx.dyn import Run, Engine
from chipctx.compile import run_compiled


def check(e, ks, verbose=True):
    comp = bad = runs = fb = 0
    issues = []
    for uid, u in e.units.items():
        if u.get("rec"):
            continue
        c = e.compiler.unit(uid)
        if c is None:
            continue
        comp += 1
        for k in ks:
            if u["seq"] and not e.ticks(uid, k + 1):
                continue
            ref = Run(e, uid, k)
            if ref.fallback or ref.inexact:
                continue
            try:
                f = run_compiled(e, uid, c, k, None)
            except Exception:
                fb += 1
                continue
            runs += 1
            rv = {key: Engine._bits(v)[1] for key, v in ref.values.items() if not e.is_automatic(key) and key in ref.final}
            fv = {key: v.v for key, v in f.values.items() if not e.is_automatic(key)}
            if rv != fv or bool(ref.finished) != bool(f.finished):
                bad += 1
                d = {kk: (rv.get(kk), fv.get(kk)) for kk in set(rv) | set(fv) if rv.get(kk) != fv.get(kk)}
                issues.append((e._unit_name(uid), k, list(d.items())[:3]))
    if verbose:
        for i in issues[:12]:
            print("  MISMATCH", i)
        print(f"units {len(e.units)}, compiled {comp}, unsupported {e.compiler.stats['unsupported']}; executions compared {runs}, "
              f"mismatches {bad}, runtime fallbacks {fb}")
        reasons = {}
        for uid, r in e.compiler.reasons.items():
            reasons[r.split(':')[0][:50]] = reasons.get(r.split(':')[0][:50], 0) + 1
        print("  unsupported reasons:", dict(sorted(reasons.items(), key=lambda x: -x[1])[:10]))
    return bad


if __name__ == "__main__":
    from chipctx.session import Session
    s = Session.from_case(sys.argv[1])
    e = s.engine()
    ks = [int(x) for x in sys.argv[2:]] or sorted(random.Random(0).sample(range(1, e.vcd.ncycles - 2), min(12, e.vcd.ncycles - 3)))
    sys.exit(1 if check(e, ks) else 0)
