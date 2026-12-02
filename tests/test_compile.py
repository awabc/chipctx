"""Compiled replay (chipctx/compile.py) must agree exactly with the reference evaluator (Run):
  1. every compiled unit, executed on recorded values at every edge, writes the same keys and values;
  2. a whole patched replay produces the identical change set with compilation on and off."""
import os, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE)); sys.path.insert(0, HERE)
from chipctx.session import Session
from chipctx.dyn import Engine
from chipctx.validate import changed_lines, materialize
from diff_compile import check


def replay_set(s, patched, target, fast):
    pt = materialize(patched)
    e = s.engine(s.failing_vcd, files=[pt if f == target else f for f in s.files], fresh_vcd=True)
    e.fast = fast
    ch = e.replay({}, e.vcd.ncycles - 1, always=e.patched_units(pt, changed_lines(target, pt)), k_start=-1, max_runs=10 ** 7)
    return {(k, key): Engine._bits(v)[1] for k in ch for key, v in ch[k].items() if not e.is_automatic(key)}


def main():
    cases = {"handshake": "handshake/case_data.json", "dualport": "dualport/case.json", "limits": "limits/case.json",
             "packed2d": "packed2d/case.json"}
    d = tempfile.mkdtemp()
    for name, c in cases.items():
        s = Session.from_case(os.path.join(HERE, c))
        e = s.engine()
        assert check(e, list(range(0, e.vcd.ncycles - 1)), verbose=False) == 0, name
        assert e.compiler.stats["unsupported"] == 0, (name, e.compiler.reasons)
    s = Session.from_case(os.path.join(HERE, cases["handshake"])); src = s.files[0]
    p = os.path.join(d, "hs.sv"); open(p, "w").write(open(src).read().replace("q <= in_data + 8'd2;", "q <= in_data + 8'd1;"))
    assert replay_set(s, p, src, True) == replay_set(s, p, src, False)
    s = Session.from_case(os.path.join(HERE, cases["dualport"])); src = s.files[0]
    p = os.path.join(d, "dp.sv"); open(p, "w").write(open(src).read().replace("b_data + 8'd1;", "b_data;"))
    assert replay_set(s, p, src, True) == replay_set(s, p, src, False)
    s = Session.from_case(os.path.join(HERE, cases["packed2d"])); src = s.files[0]
    p = os.path.join(d, "p2.sv"); open(p, "w").write(open(src).read().replace("q[i] <= wd + 8'd1;", "q[i] <= wd;"))
    assert replay_set(s, p, src, True) == replay_set(s, p, src, False)
    from chipctx.validate import validate_patch
    assert validate_patch(s, p, target=src)["verdict"] == "CERTIFIED"
    open(p, "w").write(open(src).read().replace("q[i] <= wd + 8'd1;", "q[i] <= wd + 8'd2;"))
    assert validate_patch(s, p, target=src)["verdict"] == "REJECTED"
    print("compiled replay: every unit agrees with the reference at every edge; patched replays identical")


if __name__ == "__main__":
    main()
