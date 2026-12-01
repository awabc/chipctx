#!/bin/bash
# git-bisect-run test for Ibex: build simple_system at HEAD with Verilator, run a
# self-checking program, and map the result to bisect exit codes.
#
#   cd <ibex checkout> && git bisect run <chipctx>/experiments/ibex/run_test.sh <test.elf>
#
# Exit 0  = good (program printed PASS, or ILLEGAL with ILLEGAL_IS_GOOD=1)
# Exit 1  = bad  (program printed FAIL)
# Exit 125 = skip (build failure, timeout, unexpected trap / output)
#
# Only the build harness is changed (Verilator 5.054 lint relaxations, Homebrew libelf
# paths, one testbench-wrapper initializer) and it is reverted before exiting; the
# core RTL under test (rtl/) is never touched.
set -u
ELF=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
ILLEGAL_IS_GOOD=${ILLEGAL_IS_GOOD:-1}
# Large local data (builds, venvs) lives outside the repo; default: <chipctx>/../ext
CHIPCTX_EXT=${CHIPCTX_EXT:-$(cd "$(dirname "$0")/../../.." && pwd)/ext}
BUILD_BASE=${BUILD_BASE:-$CHIPCTX_EXT/builds}
REV=$(git rev-parse --short=10 HEAD)
# Extra fusesoc core parameters, e.g. SIM_ARGS="--WritebackStage=1"; separate build per config.
SIM_ARGS=${SIM_ARGS:-}
CFG=$(echo "$SIM_ARGS" | tr -c 'A-Za-z0-9=\n' '_' | tr -d '\n')
# TRACE=1: VCD-tracing build (no FST, no struct splitting); waveform copied to $TRACE_OUT.
TRACE=${TRACE:-0}
[ "$TRACE" = 1 ] && CFG=${CFG}_vcd
BUILD=$BUILD_BASE/$REV${CFG:+_$CFG}
LOG=$BUILD.log
CORE=examples/simple_system/ibex_simple_system.core
TB=examples/simple_system/rtl/ibex_simple_system.sv
mkdir -p "$BUILD_BASE"

restore() { git checkout -q -- "$CORE" "$TB" 2>/dev/null; }
trap restore EXIT

SIM=$(find "$BUILD" -name Vibex_simple_system -type f -perm +111 2>/dev/null | head -1)
if [ -z "$SIM" ]; then
  TRACE=$TRACE python3 - "$CORE" "$TB" "$(cd "$(dirname "$0")" && pwd)/elf_shim.h" <<'EOF'
import sys, re
p = sys.argv[1]; s = open(p).read()
s = s.replace('- "--unroll-count 72"',
              '- "--unroll-count 72"\n          - "-Wno-fatal"')
s = s.replace('-DTOPLEVEL_NAME=ibex_simple_system -g',
              '-DTOPLEVEL_NAME=ibex_simple_system -g -I/opt/homebrew/include/libelf -I/opt/homebrew/include'
              + (' -include ' + sys.argv[3] if 'rawchunk' not in open('/opt/homebrew/include/libelf/libelf.h').read() else ''))
s = s.replace('-LDFLAGS "-pthread -lutil -lelf"', '-LDFLAGS "-pthread -lutil -L/opt/homebrew/lib -lelf"')
s = re.sub(r"-std=c\+\+1[14]\b", "-std=c++17", s)   # Verilator 5 runtime needs >= C++14
import os
if os.environ.get("TRACE") == "1":
    s = re.sub(r"\n\s*- '--trace-fst'[^\n]*", "", s)
    s = re.sub(r"\n\s*- '--trace-structs'[^\n]*", "", s)
    s = s.replace("-DVM_TRACE_FMT_FST ", "")
open(p, "w").write(s)
# Verilator 5.054 rejects `logic clk_sys = 1'b0;` + `assign clk_sys = ...` (CONTASSINIT,
# not suppressible). Testbench wrapper only, not the core under test.
t = sys.argv[2]; s = open(t).read()
s = re.sub(r"logic\s+clk_sys\s*=\s*1'b0\s*,", "logic clk_sys,", s)
open(t, "w").write(s)
EOF
  # Use the FuseSoC this revision pins: lowRISC fork (@ot) before Dec 2025, upstream 2.4.3 after.
  FUSESOC=fusesoc
  VENV_OT=${VENV_OT:-$CHIPCTX_EXT/venv_ot}
  if grep -q "fusesoc.git@ot" python-requirements.txt 2>/dev/null; then
    FUSESOC=$VENV_OT/bin/fusesoc
    export PATH="$VENV_OT/bin:$PATH"   # its python3 has setuptools' distutils shim for old helper scripts
  fi
  echo "[$REV] building with $FUSESOC" >&2
  "$FUSESOC" --cores-root=. run --target=sim --setup --build --build-root="$BUILD" \
      lowrisc:ibex:ibex_simple_system $SIM_ARGS > "$LOG" 2>&1
  SIM=$(find "$BUILD" -name Vibex_simple_system -type f -perm +111 2>/dev/null | head -1)
  if [ -z "$SIM" ]; then echo "[$REV] BUILD FAILED (see $LOG) -> skip" >&2; exit 125; fi
fi
restore

RUN=$(mktemp -d)
TFLAG=; [ "$TRACE" = 1 ] && TFLAG=-t
(cd "$RUN" && "$SIM" --meminit=ram,"$ELF" --term-after-cycles=${MAX_CYCLES:-200000} $TFLAG > sim.out 2>&1)
if [ "$TRACE" = 1 ]; then cp "$RUN/sim.vcd" "${TRACE_OUT:-$BUILD_BASE/$REV.vcd}"; fi
OUT=$(cat "$RUN/ibex_simple_system.log" 2>/dev/null)
echo "[$REV${CFG:+ $CFG}] output: $(echo "$OUT" | tr '\n' ' ')" >&2
echo "$REV $(basename "$ELF") $SIM_ARGS: $(echo "$OUT" | tr '\n' ' ')" >> "$BUILD_BASE/results.txt"
rm -rf "$RUN"
case "$OUT" in
  *PASS*) exit 0 ;;
  *FAIL*) exit 1 ;;
  *ILLEGAL*) [ "$ILLEGAL_IS_GOOD" = 1 ] && exit 0 || exit 125 ;;
  *) exit 125 ;;
esac
