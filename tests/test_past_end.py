"""Replay past the end of the recording (chipctx/extend.py), on tests/early: the bug trips a self-check
that ends the simulation at edge 89; the fixed design runs on to its normal end at edge 122.
  1. without "after_recording" a fix stays OPEN (the recording ends before the fixed run does);
  2. with "after_recording": "hold" the true fix is CERTIFIED (its run ends where the real fixed run
     does) and a fix that goes wrong only after edge 100 is REJECTED; Python and native agree;
  3. the replayed true fix, including the part past the end, equals the real recording of the fixed
     design (tests/early/golden.vcd), signal for signal;
  4. the declaration is checked: an irregular clock is refused."""
import os, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
from chipctx.session import Session
from chipctx.validate import validate_patch
from chipctx.crosscheck import exactness
from chipctx import extend

CASE = os.path.join(HERE, "early", "case.json")
BUG = "      acc <= acc + {8'd0, lfsr} + 16'd600;"
FIXES = {"true": "      acc <= acc + {8'd0, lfsr};",
         "wrong": "      acc <= acc + {8'd0, lfsr} + (cnt > 8'd100 ? 16'd1 : 16'd0);"}


def main():
    src = Session.from_case(CASE).files[0]
    d = tempfile.mkdtemp()
    paths = {}
    for name, text in FIXES.items():
        p = paths[name] = os.path.join(d, name, "early.sv")
        os.makedirs(os.path.dirname(p))
        open(p, "w").write(open(src).read().replace(BUG, text))
    expect = {(None, "true"): "OPEN", (None, "wrong"): "OPEN", ("hold", "true"): "CERTIFIED", ("hold", "wrong"): "REJECTED"}
    modes = ["0"] + (["1"] if _native() else [])
    for native in modes:
        os.environ["CHIPCTX_NATIVE"] = native
        for (hold, name), want in expect.items():
            s = Session.from_case(CASE)
            s.after_recording = hold
            r = validate_patch(s, paths[name], target=src)
            t = r["tests"]["failing"]
            assert r["verdict"] == want, (native, hold, name, r["verdict"], t)
            if hold:
                assert "after edge 89" in t["assumes"], t
            if (hold, name) == ("hold", "true"):
                assert t["finished_at"] == 122, t
    os.environ.pop("CHIPCTX_NATIVE", None)
    s = Session.from_case(CASE)
    ex = exactness(s, paths["true"], src, s.failing_vcd, os.path.join(HERE, "early", "golden.vcd"), past_end=True)
    assert ex["mismatches"] == 0 and ex["edges"] >= 120 and ex["recorded_edges"] == 90, ex
    irregular = [(t, "1" if i % 2 else "0") for i, t in enumerate([0, 5, 10, 15, 20, 26, 30, 35, 40, 45, 50, 55,
                                                                     60, 65, 70, 75, 80, 85])]
    assert extend.clock_pattern(irregular) is None
    assert extend.clock_pattern([(t, "1" if i % 2 else "0") for i, t in enumerate(range(0, 200, 5))]) == (5, 5, 195, "1")
    print(f"past the end: {len(expect) * len(modes)} verdicts as expected (engines: {','.join(modes)}), "
          f"true fix equals the real fixed run over {ex['edges']} edges x {ex['signals']} signals")


def _native():
    from chipctx import native
    from chipctx.vcd import VCD
    return native.available(type("E", (), {"vcd": VCD(os.path.join(HERE, "early", "golden.vcd"))})())


if __name__ == "__main__":
    main()
