import re, os, glob
from chipctx.filelist import resolve
STUBS = os.path.join(os.path.dirname(os.path.abspath(__file__)), "stubs")
OPENTITAN = dict(BaseIsa="ibex_pkg::BaseIsaRV32IorCHERIoT", RV32M="ibex_pkg::RV32MSingleCycle", RV32B="ibex_pkg::RV32BFull",
    RegFile="ibex_pkg::RegFileFF", BranchTargetALU=1, WritebackStage=1, ICache=1, ICacheECC=1, ICacheScramble=1,
    DbgTriggerEn=1, DbgHwBreakNum=4, SecureIbex=1, PMPEnable=1, PMPGranularity=0, PMPNumRegions=16,
    MHPMCounterNum=2, MHPMCounterWidth=32)

def ibex(root, top="ibex_top", config=OPENTITAN):
    globs = [f"{root}/rtl/*.sv", f"{root}/shared/rtl/*.sv",
             f"{root}/vendor/lowrisc_ip/ip/prim/rtl/*.sv", f"{root}/vendor/lowrisc_ip/ip/prim_generic/rtl/*.sv",
             f"{root}/vendor/lowrisc_ip/prim/rtl/*.sv", f"{root}/vendor/lowrisc_ip/prim_generic/rtl/*.sv",
             f"{root}/vendor/pulp_common_cells/rtl/*.sv", f"{STUBS}/*.sv"]
    files = resolve(top, globs, exclude=["tracer", "tracing", "/fpga/", "xilinx"])
    # prefer checkout's own clock gate over the stub
    names = {os.path.basename(f) for f in files if not f.startswith(STUBS)}
    files = [f for f in files if not (f.startswith(STUBS) and os.path.basename(f) in names)]
    files = sorted(files, key=lambda f: (0 if f.endswith("_pkg.sv") else 1))
    inc = sorted({os.path.dirname(p) for pat in ["**/prim_assert.sv", "**/dv_fcov_macros.svh", "**/prim_assert_*.svh",
                                                  "rtl/*.svh", "**/rtl/*.svh"]
                  for p in glob.glob(f"{root}/{pat}", recursive=True)} | {f"{root}/rtl"})
    toptxt = open(f"{root}/rtl/{top}.sv", errors="ignore").read()
    pkg = f"{root}/rtl/ibex_pkg.sv"
    pkgtxt = open(pkg, errors="ignore").read() if os.path.exists(pkg) else ""
    params = {}
    for k, v in (config or {}).items():
        if re.search(rf"parameter\s+[\w:\[\]\s\-]*\b{k}\b\s*=", toptxt):
            if "::" in str(v) and str(v).split("::")[1] not in pkgtxt:
                continue
            params[k] = v
    return top, files, inc, ["SYNTHESIS", "RVFI"], params
