"""Ethernet benchmark v2: write a case file per built mutant (testbench-in-the-loop, spec = the
testbench's scoreboard, no golden run) and record which tests the spec kills it with.
  python3 experiments/eth/eth2_cases.py [ids...]      -> $EXT/eth2/mut/<id>/case.json, results/eth2/kills.json"""
import glob, json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
from chipctx.session import Session
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))
TESTS = ["sim", "seed2", "seed3", "inj"]
DEFINES = ['VCDFILE=\\"sim.vcd\\"', "NFRAMES=24", "TAIL=600"]
SPEC = os.path.join(HERE, "spec_eth.py") + ":checker"


def case_for(d, failing):
    files = [l.strip() for l in open(f"{d}/files.f") if l.strip()] + [os.path.join(HERE, "tb_eth.sv")]
    open(f"{d}/files_tb.f", "w").write("\n".join(files) + "\n")
    return dict(filelist="files_tb.f", top="tb", dut="tb.dut", failing_vcd=f"{failing}.vcd", checker=SPEC,
                tests=[dict(name=t, vcd=f"{t}.vcd") for t in TESTS if os.path.exists(f"{d}/{t}.vcd")],
                defines=DEFINES,
                resim=dict(build=f"{HERE}/build.sh {{filelist}} {{outdir}} none",
                           run=f"{HERE}/run.sh {{outdir}} {{name}} {{args}}",
                           tests=[dict(name="sim", args=""), dict(name="seed2", args="+verilator+seed+2"),
                                  dict(name="seed3", args="+verilator+seed+3"), dict(name="inj", args="+errinj=00a50a52")]))


def main(ids):
    out = {}
    kf = os.path.join(ROOT, "results", "eth2", "kills.json")
    if os.path.exists(kf):
        out = json.load(open(kf))
    for d in sorted(glob.glob(f"{EXT}/eth2/mut/e*")):
        mid = os.path.basename(d)
        if ids and mid not in ids or not os.path.exists(f"{d}/done.json"):
            continue
        m = json.load(open(f"{d}/done.json"))
        if not m.get("built"):
            out[mid] = dict(status="build_or_run_fail"); continue
        c = case_for(d, "sim")
        json.dump(c, open(f"{d}/case.json", "w"), indent=1)
        s = Session.from_case(f"{d}/case.json")
        fails = {}
        for t in c["tests"]:
            f = s.symptom(s.engine(os.path.join(d, t["vcd"])))
            fails[t["name"]] = f.to_json() if f else None
        first = next((t for t in TESTS if fails.get(t)), None)
        if first:
            c["failing_vcd"] = f"{first}.vcd"
            json.dump(c, open(f"{d}/case.json", "w"), indent=1)
        out[mid] = dict(status="killed" if first else "survived", failing_test=first, failures=fails,
                        file=os.path.basename(m["file"]), line=m["line"], op=m["op"])
        print(mid, out[mid]["status"], first, (fails.get(first) or {}).get("msg", "")[:90], flush=True)
    os.makedirs(os.path.dirname(kf), exist_ok=True)
    json.dump(out, open(kf, "w"), indent=1)


if __name__ == "__main__":
    main(set(sys.argv[1:]))
