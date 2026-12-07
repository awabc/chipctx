#!/bin/bash
# Build the UVM stage bench with Verilator (correct and BUG variants) and record one run of each.
#   experiments/uvm/build.sh [outdir]      needs $CHIPCTX_EXT/uvm-core (git clone https://github.com/accellera-official/uvm-core)
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
EXT=${CHIPCTX_EXT:-$(cd "$HERE/../../.." && pwd)/ext}
U=$EXT/uvm-core/src
OUT=${1:-$EXT/uvm_stage}
mkdir -p "$OUT"
for v in good bug; do
  D=""; [ $v = bug ] && D="-DBUG"
  verilator --binary --timing --trace -Wno-fatal -Wno-lint -Wno-style -Wno-SYMRSVDWORD -Wno-DECLFILENAME \
    +define+UVM_NO_DPI $D -I"$U" "$U/uvm_pkg.sv" "$HERE/stage_dut.sv" "$HERE/stage_tb.sv" --top-module tb \
    -Mdir "$OUT/obj_$v" -o sim -j 8 > "$OUT/build_$v.log" 2>&1
  "$OUT/obj_$v/sim" +UVM_TESTNAME=test +vcd="$OUT/$v.vcd" > "$OUT/run_$v.log" 2>&1 || true
  echo "$v: $(grep -E '^UVM_ERROR :' "$OUT/run_$v.log")  recording: $OUT/$v.vcd"
done
