# experiments

The scripts that produced every number in the README and in `docs/`. Raw results are committed
under [`results/`](../results); the summary scripts read only those, so they run without the large
inputs.

Large inputs (Ibex checkouts, Verilator builds, recordings: about 10 GB) live outside the repo in
`../ext`, or wherever `CHIPCTX_EXT` points. Scripts that take `WORKER NWORKERS` split their work so
several copies can run in parallel.

## Ibex, a RISC-V CPU core ([`ibex/`](ibex))

The spec is a small instruction-set model (`chipctx/iss.py`) compared against the core's retired
instructions. No golden run is used.

| script | what |
|---|---|
| `realbugs.py` | mines real bugs from Ibex's history: builds each fix and its parent, and keeps those where a test fails before and passes after |
| `realbugs_eval.py` | for each real bug: explanation, and verdicts on the real fix and on wrong variants of it → `results/ibex_real/eval/` |
| `mutate.py`, `mut_worker.py`, `mut_summary.py` | injected single-token bugs: generate, build, check which tests catch them → `results/mut/` |
| `ibex2_validate.py`, `ibex2_summary.py` | verdicts on each injected bug's true fix and a wrong fix → `results/ibex2/` |
| `past_end.py` | every injected-bug patch again with replay past the end of the recording, plus true fixes vs real reference recordings → `results/ibex2/past_end_*.jsonl`; `past_end.py summary` prints the table |
| `realbugs_past_end.py` | the 5 real bugs again with replay past the end → `results/ibex_real/past_end.jsonl` |
| `resim_patch.py` | ground truth for one injected-bug patch: Verilator rebuild and re-run against the ISA model |
| `gen_prog.py`, `rand*/` | the random test programs |
| bisect material (`*.S`, `run_test.sh`, `check_slice.py`, ...) | the real `git bisect` study of change-window slicing, described in [`ibex/README.md`](ibex/README.md) |

## Ethernet, a 10G MAC ([`eth/`](eth))

The spec is the testbench's own scoreboard. Each bug is recorded with four tests (three seeds plus
error injection).

| script | what |
|---|---|
| `eth2_build.py`, `eth2_cases.py` | build each injected bug, record its four tests, write its case file |
| `eth2_validate.py`, `eth2_summary.py` | verdicts on the true fix, a wrong fix, the unpatched design, and earlier "fixes" → `results/eth2/validate/` |
| `eth2_resim.py` | ground truth: rebuild each patched design in Verilator, re-run all four tests, compare with the verdict |
| `eth2_localize.py` | explanation quality: tokens read until the bug line is visible |
| `eth2_repair.py` | automatic repair: try edits along the explanation, keep the first CERTIFIED |
| `eth_*.py`, `patch_eval.py`, `repair_eval.py`, `tb_eth_v1.sv` | the first version of the benchmark (golden-run based) |

## UVM ([`uvm/`](uvm))

The starting point of [`docs/uvm-plan.md`](../docs/uvm-plan.md).

| script | what |
|---|---|
| `stage_dut.sv`, `stage_tb.sv`, `build.sh` | a small real UVM bench (Accellera UVM, reactive driver, scoreboard) built and recorded with Verilator into `$CHIPCTX_EXT/uvm_stage` |
| `feasibility.py stage\|ibex` | what chipctx sees of the stage bench today, and whether Ibex's own UVM environment elaborates |

## Partial recordings ([`sparse/`](sparse))

| script | what |
|---|---|
| `recon.py eth\|ibex <bug>` | reduce a recording to state + inputs, rebuild it, and check every rebuilt value against the full recording |
| `sweep.py eth\|ibex W N` | re-validate every recorded patch on rebuilt recordings and compare with the full-recording verdict → `results/sparse/` |

## Earlier approaches

- [`dyn/`](dyn): the first dynamic explanation studies (`dyn_eval.py` on Ibex, `dyn_generic.py` on
  any design with a golden run; `tests/test_limits.py` uses the latter).
- [`static/`](static): static cone-of-influence slicing and ranking ([`docs/static-context.md`](../docs/static-context.md)).
