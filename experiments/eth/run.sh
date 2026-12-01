#!/bin/bash
# run.sh <outdir> <name> [plusargs...] : run an existing build (build.sh) as another test;
# leaves <outdir>/<name>.vcd.  e.g. run.sh out seed2 +verilator+seed+2 ; run.sh out inj +errinj=00000a52
set -e
mkdir -p "$1"; OUT=$(cd "$1" && pwd); NAME=$2; shift 2
(cd $OUT && ./obj/tbsim +vcd=$OUT/$NAME.vcd "$@" > $NAME.log 2>&1 || true)
