"""What chipctx sees of a UVM testbench today (the starting point of docs/uvm-plan.md).

  python3 experiments/uvm/feasibility.py stage   the UVM stage bench: units, recorded processes and their
                                                  reads/writes (needs experiments/uvm/build.sh's recordings)
  python3 experiments/uvm/feasibility.py ibex    elaborate Ibex's own UVM environment (dv/uvm/core_ibex)
                                                  with slang, then build chipctx's graph

Needs $CHIPCTX_EXT/uvm-core (Accellera UVM) and, for `ibex`, $CHIPCTX_EXT/ibex."""
import os, re, sys, time, collections
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
EXT = os.environ.get("CHIPCTX_EXT", os.path.abspath(os.path.join(ROOT, "..", "ext")))
U = os.path.join(EXT, "uvm-core", "src")


def stage():
    from chipctx.session import Session
    rec = os.path.join(EXT, "uvm_stage")
    s = Session([f"{U}/uvm_pkg.sv", f"{HERE}/stage_dut.sv", f"{HERE}/stage_tb.sv"], "tb", f"{rec}/bug.vcd", dut="tb.dut",
                defines=["UVM_NO_DPI"], incdirs=[U], golden_vcd=f"{rec}/good.vcd")
    e = s.engine()
    print("elaboration errors:", e.g.n_errors, e.g.errors[:2])
    print("units:", dict(collections.Counter((x["kind"], "recorded" if x.get("rec") else "replayed") for x in e.units.values())))
    print("recorded (non-replayable) processes:")
    for r in e.recorded:
        r = r if isinstance(r, dict) else vars(r)
        print(f"  {os.path.basename(r['lines'][0][0])}:{r['lines'][0][1]}  {r['reason']:22}  affects={r['affects']}  "
              f"reads={None if r['reads'] is None else sorted(r['reads'])}  writes={sorted(r['writes'])}")
    print("signals the UVM driver reads or writes through its virtual interface: tb.vif.in_ready (read), "
          "tb.vif.in_valid, tb.vif.in_data (written)")


def ibex():
    from chipctx.graph import elaborate, build_graph
    IBEX = os.path.join(EXT, "ibex"); core = f"{IBEX}/dv/uvm/core_ibex"
    env = dict(PRJ_DIR=IBEX, LOWRISC_IP_DIR=f"{IBEX}/vendor/lowrisc_ip")
    files, inc = [f"{U}/uvm_pkg.sv"], [U]
    # the defines dv/uvm/core_ibex/scripts/compile_tb.py passes to the simulator
    defs = ["UVM", "UVM_NO_DPI", "DM_ADDR=1A11_0000", "DM_ADDR_MASK=0000_0FFF", "BOOT_ADDR=8000_0000",
            "DEBUG_MODE_HALT_ADDR=8000_0000", "DEBUG_MODE_EXCEPTION_ADDR=8000_0008"]
    for f in ("ibex_dv_defines.f", "ibex_dv.f"):
        for line in open(f"{core}/{f}"):
            line = re.sub(r"//.*", "", line).strip()
            if not line:
                continue
            line = re.sub(r"\$\{(\w+)\}", lambda m: env[m.group(1)], line)
            if line.startswith("+incdir+"):
                inc += line[8:].split("+")
            elif line.startswith("+define+"):
                defs.append(line[8:])
            elif line.endswith((".sv", ".svh", ".v")):
                files.append(line)                       # skip the DPI C sources
    t = time.time()
    d, comp, errs, msgs = elaborate("core_ibex_tb_top", files, inc, defs)
    print(f"slang: {len(files)} files elaborated in {time.time() - t:.1f} s, {len(errs)} errors")
    for m in msgs:
        print("  " + m.strip().split("\n")[0][:200])
    try:
        g = build_graph("core_ibex_tb_top", files, inc, defs)
        print("chipctx graph:", len(g.drivers), "drivers,", len(g.recorded), "recorded processes")
    except Exception as ex:
        print(f"chipctx graph: fails ({type(ex).__name__}: {ex})")


if __name__ == "__main__":
    {"stage": stage, "ibex": ibex}[sys.argv[1]]()
