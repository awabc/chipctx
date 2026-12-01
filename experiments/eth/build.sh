#!/bin/bash
# build.sh <filelist> <outdir> [TB] : Verilator build of the testbench (default tb_eth.sv) + design, then
# run it once with the default seed; leaves <outdir>/sim.vcd. More tests: run.sh. TB=none: the filelist has it.
set -e
FL=$1; mkdir -p "$2"; OUT=$(cd "$2" && pwd)
HERE=$(cd "$(dirname "$0")" && pwd)
TB=${3:-$HERE/tb_eth.sv}
[ "$TB" = none ] && TB=""          # the filelist already contains the testbench
verilator --binary --timing --trace --build-jobs ${JOBS:-4} -CFLAGS -O0 -Wno-fatal -Wno-lint -Wno-style -Wno-TIMESCALEMOD \
  -DVCDFILE="\"$OUT/sim.vcd\"" -DNFRAMES=${NFRAMES:-24} -DTAIL=${TAIL:-600} \
  --top-module tb -Mdir $OUT/obj $TB $(cat $FL) -o tbsim > $OUT/build.log 2>&1
(cd $OUT && ./obj/tbsim > run.log 2>&1 || true)
