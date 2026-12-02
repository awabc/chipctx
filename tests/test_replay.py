"""Forward replay and reference-free patch validation (committed VCDs; no simulator needed).

  1. Null replay is exact: re-executing every replayable unit of the design and testbench over a
     recording reproduces it with zero differences (multi-clock + latch + untraced RAM; reactive
     testbench).
  2. Patch verdicts are sound and decided where they can be:
       - a fix that never changes what the testbench reads: CERTIFIED over the whole run, also when
         the patch adds a signal and a continuous assignment the recording does not have
       - a wrong fix: REJECTED; the unpatched design: REJECTED
       - a fix that changes a value the stimulus process waits on (in_ready): OPEN, with the horizon
         at the first edge where that value changes, never a false certificate or rejection
       - golden-run reference (limits case): true fix CERTIFIED, wrong fix REJECTED
       - a memory written by two processes (dual-port RAM): fix CERTIFIED, wrong REJECTED
  2'. Structural patches (parameter value, generate condition, declaration width) are replayed.
  3. Replay is deterministic: identical under different Python hash seeds.
"""
import os, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
from chipctx.session import Session
from chipctx.validate import validate_patch


def null_replay(s, vcd):
    e = s.engine(vcd, fresh_vcd=True)
    ch = e.replay({}, e.vcd.ncycles - 1, always=[u for u, x in e.units.items() if not x.get("rec")], k_start=0,
                  max_runs=10 ** 8)
    assert e.replayed_through == e.vcd.ncycles - 1, (vcd, e.replayed_through, e.horizon)
    n = sum(len(x) for x in ch.values())
    assert n == 0, f"null replay of {os.path.basename(vcd)} changed {n} values, e.g. {sorted(ch.items())[:1]}"
    return e.vcd.ncycles


def patched(src, old, new, d):
    text = open(src).read()
    assert text.count(old) == 1, old
    os.makedirs(d, exist_ok=True)
    p = os.path.join(d, os.path.basename(src))
    open(p, "w").write(text.replace(old, new))
    return p


def main():
    d = tempfile.mkdtemp(prefix="chipctx_test_")
    hs = os.path.join(HERE, "handshake")
    sd = Session.from_case(os.path.join(hs, "case_data.json"))
    sr = Session.from_case(os.path.join(hs, "case_ready.json"))
    sl = Session.from_case(os.path.join(HERE, "limits", "case.json"))
    # 1. null replay
    n = null_replay(sd, sd.failing_vcd) + null_replay(sr, sr.failing_vcd) + null_replay(sl, sl.failing_vcd)
    sg = Session(sd.files, "tb", os.path.join(hs, "golden.vcd"), dut="tb.d", defines=['VCDFILE=\\"x.vcd\\"'])
    n += null_replay(sg, sg.failing_vcd)
    print(f"null replay exact on 4 recordings ({n} edges)")
    # 2a. data bug: the fix never changes the handshake -> whole-run certificate
    src = sd.files[0]
    true = patched(src, "q <= in_data + 8'd2;", "q <= in_data + 8'd1;", d)
    r = validate_patch(sd, true, target=src)
    assert r["verdict"] == "CERTIFIED", r
    wrong = patched(src, "q <= in_data + 8'd2;", "q <= in_data + 8'd3;", d)
    assert validate_patch(sd, wrong, target=src)["verdict"] == "REJECTED"
    assert validate_patch(sd, src, target=src)["verdict"] == "REJECTED"
    # a clocked process reading its own clock as data sees the post-edge value (1 at a rising edge)
    ck = patched(src, "q <= in_data + 8'd2;", "q <= in_data + 8'd1;", d)
    t2 = open(ck).read().replace("else if (in_valid && in_ready) begin", "else if (in_valid && in_ready && clk) begin")
    open(ck, "w").write(t2)
    assert validate_patch(sd, ck, target=src)["verdict"] == "CERTIFIED"
    open(ck, "w").write(t2.replace("in_ready && clk)", "in_ready && !clk)"))
    assert validate_patch(sd, ck, target=src)["verdict"] in ("REJECTED", "OPEN")   # never accepts a beat: never certified
    # structural patch: a new signal (absent from the recording) and a new continuous assignment
    sp = patched(src, "  logic [7:0] q;\n", "  logic [7:0] q;\n  logic [7:0] inc;\n  assign inc = in_data + 8'd1;\n", d)
    text = open(sp).read().replace("q <= in_data + 8'd2;", "q <= inc;")
    open(sp, "w").write(text)
    assert validate_patch(sd, sp, target=src)["verdict"] == "CERTIFIED"
    open(sp, "w").write(text.replace("assign inc = in_data + 8'd1;", "assign inc = in_data + 8'd5;"))
    assert validate_patch(sd, sp, target=src)["verdict"] == "REJECTED"
    # 2b. ready bug: the fix changes in_ready, which the stimulus waits on -> OPEN at that edge
    r = validate_patch(sr, patched(src, "assign in_ready = 1'b1;", "assign in_ready = !full || out_ready;", d), target=src)
    t = r["tests"]["failing"]
    assert r["verdict"] == "OPEN" and "in_ready" in t["reason"], r
    e = sr.engine()
    first_full = next(k for k in range(e.vcd.ncycles) if e.vcd.int("tb.d.full", k) == 1 and e.vcd.int("tb.d.out_ready", k) == 0)
    assert t["horizon"] == first_full, (t["horizon"], first_full)
    # 2c. golden-run reference (limits case)
    ls = sl.files[0]
    true = patched(ls, "wdata = din[7] ? (scramble ^ 8'h04) : scramble;", "wdata = scramble;", d)
    assert validate_patch(sl, true, target=ls)["verdict"] == "CERTIFIED"
    wrong = patched(ls, "scramble ^ 8'h04", "scramble ^ 8'h08", d)
    assert validate_patch(sl, wrong, target=ls)["verdict"] == "REJECTED"
    # 2d. a memory written by two processes: each word comes from its latest write, by either port
    sp2 = Session.from_case(os.path.join(HERE, "dualport", "case.json"))
    null_replay(sp2, sp2.failing_vcd)
    dps = sp2.files[0]
    assert validate_patch(sp2, patched(dps, "mem[b_addr] <= b_data + 8'd1;", "mem[b_addr] <= b_data;", d), target=dps)["verdict"] == "CERTIFIED"
    assert validate_patch(sp2, patched(dps, "mem[b_addr] <= b_data + 8'd1;", "mem[b_addr] <= b_data + 8'd2;", d), target=dps)["verdict"] == "REJECTED"
    # 2e. structural patches: a parameter value, a generate condition, a declaration width
    for b, old, good, bad in (("param", "parameter logic [7:0] OFFSET = 8'd2", "parameter logic [7:0] OFFSET = 8'd1", "parameter logic [7:0] OFFSET = 8'd3"),
                              ("gen", "if (MODE != 1) begin : g_inc", "if (MODE == 1) begin : g_inc", "if (MODE == 2) begin : g_inc"),
                              ("width", "logic [3:0] cnt;", "logic [7:0] cnt;", "logic [4:0] cnt;")):
        ss = Session.from_case(os.path.join(HERE, "structural", f"case_{b}.json")); st = ss.files[0]
        assert validate_patch(ss, patched(st, old, good, os.path.join(d, b + "t")), target=st)["verdict"] == "CERTIFIED", b
        assert validate_patch(ss, patched(st, old, bad, os.path.join(d, b + "w")), target=st)["verdict"] == "REJECTED", b
    print("structural patches (parameter, generate condition, declaration width): fixes CERTIFIED, wrong ones REJECTED")
    # 3. determinism: verdicts and replayed values do not depend on Python's hash seed
    import subprocess, json as _j
    outs = set()
    for seed in ("1", "2", "3"):
        r = subprocess.run([sys.executable, __file__, "--digest"], capture_output=True, text=True,
                           env=dict(os.environ, PYTHONHASHSEED=seed), check=True)
        outs.add(r.stdout.strip().splitlines()[-1])
    assert len(outs) == 1, outs
    print("dual-port memory: null replay exact, fix CERTIFIED, wrong REJECTED; replay identical under 3 hash seeds")
    print(f"patch verdicts: data fix CERTIFIED (also as a structural patch with a new signal), wrong REJECTED, unpatched REJECTED; ready fix OPEN at edge {first_full} "
          f"(stimulus reads in_ready); limits fix CERTIFIED, wrong REJECTED")


def digest():
    """hash of a patched replay's changes (for the determinism check)"""
    import hashlib
    sp2 = Session.from_case(os.path.join(HERE, "dualport", "case.json"))
    dps = sp2.files[0]
    pt = patched(dps, "mem[b_addr] <= b_data + 8'd1;", "mem[b_addr] <= b_data;", tempfile.mkdtemp())
    from chipctx.validate import changed_lines, materialize
    pt = materialize(pt)
    e = sp2.engine(sp2.failing_vcd, files=[pt], fresh_vcd=True)
    ch = e.replay({}, e.vcd.ncycles - 1, always=e.patched_units(pt, changed_lines(dps, pt)), k_start=-1, max_runs=10 ** 7)
    print(hashlib.sha1(repr(sorted((k, key, str(v)) for k in ch for key, v in ch[k].items())).encode()).hexdigest())


if __name__ == "__main__":
    digest() if "--digest" in sys.argv else main()
