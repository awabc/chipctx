#!/bin/bash
# build.sh <filelist> <outdir> : Verilator build of tb_eth.sv + design; run; leaves <outdir>/sim.vcd
set -e
FL=$1; OUT=$2; mkdir -p $OUT
HERE=$(cd "$(dirname "$0")" && pwd)
verilator --binary --timing --trace --build-jobs ${JOBS:-4} -CFLAGS -O0 -Wno-fatal -Wno-lint -Wno-style -Wno-TIMESCALEMOD \
  -DVCDFILE="\"$OUT/sim.vcd\"" -DNFRAMES=${NFRAMES:-24} -DTAIL=${TAIL:-600} \
  --top-module tb -Mdir $OUT/obj $HERE/tb_eth.sv $(cat $FL) -o tbsim > $OUT/build.log 2>&1
(cd $OUT && ./obj/tbsim > run.log 2>&1 || true)
