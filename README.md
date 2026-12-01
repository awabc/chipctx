# chipctx: context for LLM agents verifying chip designs

chipctx turns **one failing simulation** of a SystemVerilog/Verilog design into a small causal
explanation an LLM agent can read, and **validates a proposed fix by replaying the recorded run
in seconds**, without recompiling. It is built on [slang](https://github.com/MikePopoloski/slang)
and works on any design with a golden (previous good) run or an ISA reference.

Status: research prototype. Every number below is measured, and the limits are listed.

## Results at a glance

Tokens an agent reads until the buggy line is visible (o200k tokenizer):

| | design size | static cone | why-slice (replay) | fix-file oracle |
|---|---|---|---|---|
| 3 real Ibex bugs | ≈199k | 46k–91k | counterfactual tree: **0.7k–2.3k** | 2.7k–11.7k |
| 37 Ibex mutants | 199k | 47k (37/37) | 24.6k (29/37); hybrid 11.8k (37/37) | 7.7k |
| 56 Ethernet MAC mutants (2 clocks) | 39k | 3.0k (46/56) | **1.3k (51/56)** | 6.0k |

Patch validation by replay on 56 Ethernet mutants: **55/56 true fixes accepted, 50/51 wrong
patches rejected, median 3.1 s** (vs 1.5–4 min to rebuild and re-simulate with Verilator).

Details, method and caveats: [`docs/round4.md`](docs/round4.md). The earlier static-slicing rounds
(learned ordering, change-window slicing over 61 real Ibex fixes) are in
[`docs/history.md`](docs/history.md).

**Not shown yet:** no LLM agent has been run with these tools; mutants are simpler than real bugs;
there are only 3 real bugs.

## Quick start

```
pip install -e .                       # pyslang, numpy, scipy, scikit-learn
(cd tok && npm ci)                     # offline o200k token counting (needs node)
python3 tests/test_tiny.py && python3 tests/test_fields.py && python3 tests/test_limits.py
```

Explain a failing run and check patches from an agent (Claude Code shown):

```
claude mcp add chipctx -- python3 -m chipctx.mcp_server
# then point the tools at a case file, e.g. tests/limits/case.json
```

| MCP tool | what it does |
|---|---|
| `chipctx_explain` | counterfactual explanation of the first output mismatch vs the reference |
| `chipctx_why` | one causal step: the executed statement, its inputs, and which input change would fix it |
| `chipctx_value` | a signal's value at an edge (failing and reference run) |
| `chipctx_check_patch` | replay-validate a patched source file |

A **case file** names the filelist, top module, VCD scope, golden and failing VCDs, and
defines. Relative paths resolve against the case file; see `chipctx/reference.py`.

Static cone slicing (rounds 1–3) on Ibex:
```
python -m chipctx.cli <ibex_root> ibex_top.rvfi_insn -k 2 --order learned --budget 8000
```

## Layout

```
chipctx/                 the library
  dyn.py                 replay engine: re-execution, why-slice, counterfactual repair, forward replay
  graph.py               slang AST -> statement-level dependency graph
  slice.py               cycle-bounded static cone, orderings, rendering, token counting
  vcd.py                 multi-clock VCD reader
  reference.py           case files, filelists, first divergence from the golden run
  patchcheck.py          replay-based patch validation (failing run + reference run)
  repair_search.py       small edits along the why-slice, each validated by replay
  edits.py               single-token RTL edit operators (shared with mutation analysis)
  iss.py, symptom.py     RV32IMC+Zcmp ISS and ISA-divergence symptom (Ibex)
  explain.py, cli.py     command-line entry points
  mcp_server.py          MCP server for agents (stdio, no dependencies)
  fold.py, filelist.py   RTL folding (negative result), dependency-closed filelists
  targets/ibex.py        Ibex elaboration recipe (+ stubs/)
experiments/
  static/                rounds 1–3: bug mining, features, learned prior, change windows, stats
  dyn/                   round 4 evaluation drivers (dyn_eval: Ibex/ISS, dyn_generic: golden-diff)
  ibex/                  Ibex harness: real git bisect, test programs, mutation analysis
  eth/                   10G Ethernet MAC testbench and mutation / patch / repair evaluations
results/                 raw results per bug and mutant, explanations, demo slices
tests/                   hand-checkable soundness and engine tests
docs/                    round 4 write-up, history of rounds 1–3, session handoff notes
tok/                     node token counter (gpt-tokenizer, o200k_base)
```

## External data

Ibex checkouts, simulator builds and Ethernet mutant builds are large and live outside the repo,
in `../ext` by default (override with `CHIPCTX_EXT`). The summary scripts read only `results/`:

```
python3 experiments/ibex/mut_summary.py     # Ibex mutants
python3 experiments/eth/eth_summary.py      # Ethernet mutants
python3 experiments/static/stats.py         # learned ordering, CV and temporal split
python3 experiments/static/regression.py    # change-window slicing
```

Run scripts from the repository root.
