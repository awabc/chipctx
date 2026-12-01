"""Regression test for the dynamic engine's 'limits': two async clocks, an untraced
1024-entry dual-clock RAM, and a latch between the bug and the symptom.
Builds tests/limits/limits.sv with Verilator (golden and -DBUG), then checks that the
counterfactual explanation reaches the bug line and flags it as the origin."""
import json, os, subprocess, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
D = os.path.join(HERE, "limits")


def build(v, bug):
    vcd = os.path.join(D, f"{v}.vcd")
    if os.path.exists(vcd):
        return vcd
    subprocess.run(["verilator", "--binary", "--timing", "--trace", "-Wno-fatal", "-Wno-lint", "-Wno-style"]
                   + (["-DBUG"] if bug else []) + [f'-DVCDFILE="{vcd}"', "--top-module", "tb", "-Mdir",
                   os.path.join(D, f"obj_{v}"), os.path.join(D, "limits.sv"), "-o", "sim"], check=True, capture_output=True)
    subprocess.run([os.path.join(D, f"obj_{v}", "sim")], check=True, capture_output=True)
    return vcd


def main():
    g, b = build("golden", False), build("bug", True)
    assert "mem[" not in open(g).read(), "RAM must not be traced (that is the point)"
    fl = os.path.join(D, "files.f")          # relative entries resolve against the filelist's dir
    out = os.path.join(D, "result.json")
    subprocess.run([sys.executable, os.path.join(ROOT, "experiments", "dyn", "dyn_generic.py"), "--filelist", fl, "--top", "dut",
                    "--vcd-prefix", "tb.d", "--golden", g, "--vcd", b, "--define", "BUG", "--fix", "limits.sv:16",
                    "--out", out], check=True, capture_output=True)
    r = json.load(open(out))
    tree = open(out.replace(".json", ".tree.txt")).read()
    assert len(r["clocks"]) == 2, r["clocks"]
    assert r["repair"]["tree_tokens_until_fix"] is not None, "explanation must reach the bug line"
    assert r["repair"]["scan_steps"] > 0, "memory contents must be reconstructed"
    bug_line = [l for l in tree.split("\n") if "limits.sv:16" in l]
    assert bug_line and "nothing upstream explains it" in tree, tree
    print("limits test passed: 2 clocks, untraced RAM, latch;", r["repair"]["tree_tokens_until_fix"], "tokens to the bug")


if __name__ == "__main__":
    main()
