"""Partial recordings (chipctx/sparse.py). For every test design and every recording:
  1. reduce it to state + inputs + clocks, and rebuild the dropped signals (native Engine::expand);
  2. every rebuilt value equals the full recording's, or is x (unknown), never a wrong value;
  3. patches get the same verdict on the rebuilt recordings as on the full ones.
Skipped (not failed) when the native core is not built."""
import os, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
from chipctx.session import Session
from chipctx.validate import validate_patch
from chipctx.vcd import VCD
from chipctx import native, sparse

CASES = {"handshake_data": "handshake/case_data.json", "handshake_ready": "handshake/case_ready.json",
         "dualport": "dualport/case.json", "limits": "limits/case.json", "packed2d": "packed2d/case.json",
         "structural_param": "structural/case_param.json", "combo": "combo/case.json"}
PATCHES = {   # case: [(original text, patched text, expected verdict)]
    "handshake_data": [("q <= in_data + 8'd2;", "q <= in_data + 8'd1;", "CERTIFIED"),
                       ("q <= in_data + 8'd2;", "q <= in_data + 8'd3;", "REJECTED")],
    "dualport": [("b_data + 8'd1;", "b_data;", "CERTIFIED")],
    "packed2d": [("q[i] <= wd + 8'd1;", "q[i] <= wd;", "CERTIFIED")],
    "combo": [("3'd2: alu = a ^ b;", "3'd2: alu = a | b;", "CERTIFIED"),
              ("3'd2: alu = a ^ b;", "3'd2: alu = a + b;", "REJECTED")],
}


def main():
    if not native.available(type("E", (), {"vcd": VCD(os.path.join(HERE, "handshake/golden.vcd"))})()):
        print("native core not built (python3 setup.py build_ext --inplace): skipped")
        return
    d = tempfile.mkdtemp()
    tot = dict(exact=0, unknown=0, mismatch=0)
    for name, c in CASES.items():
        s = Session.from_case(os.path.join(HERE, c))
        out = os.path.join(d, name)
        os.makedirs(out)
        exp = {}
        for test, vcd in s.all_tests():
            red, e, st, full, keep = sparse.reduce_and_expand(s, vcd, out)
            res, bad, names = sparse.compare(full, keep, e)
            assert res["mismatch"] == 0 and res["absent"] == 0, (name, test, bad)
            assert st["bytes_reduced"] < st["bytes_full"], (name, st)
            for k in tot:
                tot[k] += res[k]
            if name == "combo":        # nearly everything here is combinational: all of it rebuilt
                assert len(names) >= 14 and res["unknown"] == 0 and res["exact"] > 1000, (len(names), res)
            exp[vcd] = e
        for a, b, want in PATCHES.get(name, ()):
            src = s.files[0]
            p = os.path.join(d, name + "_" + os.path.basename(src))
            txt = open(src).read()
            assert a in txt, (name, a)
            open(p, "w").write(txt.replace(a, b))
            v_full = validate_patch(s, p, target=src)["verdict"]
            s2 = Session.from_case(os.path.join(HERE, c))
            s2.failing_vcd = exp[s2.failing_vcd]
            s2.tests = [dict(t, vcd=exp.get(t["vcd"], t["vcd"])) for t in s2.tests]
            v_sparse = validate_patch(s2, p, target=src)["verdict"]
            assert v_full == want and v_sparse == v_full, (name, b, v_full, v_sparse)
    assert tot["exact"] > 0 and tot["unknown"] <= tot["exact"] // 10, tot
    # 4. a case file that points at a reduced recording, with "partial_recordings": true
    import json
    c = json.load(open(os.path.join(HERE, "combo/case.json")))
    full = Session.from_case(os.path.join(HERE, "combo/case.json"))
    red = os.path.join(d, "combo_only", "bug.vcd")
    os.makedirs(os.path.dirname(red))
    keep = {code for code, why in sparse.classify(full.engine(fresh_vcd=True)).items() if why}
    sparse.strip_vcd(full.failing_vcd, red, keep)
    c.update(filelist=os.path.join(HERE, "combo", c["filelist"]), failing_vcd=red, partial_recordings=True,
             checker=os.path.join(HERE, "combo", c["checker"]))
    cp = os.path.join(d, "combo_only", "case.json")
    json.dump(c, open(cp, "w"))
    src = full.files[0]
    for b, want in (("3'd2: alu = a | b;", "CERTIFIED"), ("3'd2: alu = a + b;", "REJECTED")):
        p = os.path.join(d, "combo_only", "fix.sv")
        open(p, "w").write(open(src).read().replace("3'd2: alu = a ^ b;", b))
        s = Session.from_case(cp)
        assert s.failing_vcd.endswith(".expanded.vcd"), s.failing_vcd
        v = validate_patch(s, p, target=src)["verdict"]
        assert v == want, (b, v)
    print(f"partial recordings: {tot['exact']} rebuilt values exact, {tot['unknown']} unknown, 0 wrong; "
          f"verdicts identical on rebuilt recordings")


if __name__ == "__main__":
    main()
