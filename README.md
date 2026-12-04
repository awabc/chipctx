# chipctx: context for LLM agents verifying chip designs

chipctx turns **one failing simulation** of a SystemVerilog/Verilog design into a small causal
explanation an LLM agent can read, and **judges a proposed fix by replaying the recorded run**,
without recompiling and **without a golden (previous good) design**: the testbench is replayed
together with the design, and the testbench's own spec (a scoreboard, an ISA model) decides.
Verdicts are sound: REJECTED and CERTIFIED agree with real re-simulation, and anything replay cannot
decide is reported as OPEN at a computed horizon. Built on [slang](https://github.com/MikePopoloski/slang).

Status: research prototype. Every number below is measured, and the limits are listed.

## Results at a glance (round 5: no golden run)

Patch validation by testbench-in-the-loop replay ([`docs/round5.md`](docs/round5.md)):

| | true fixes | wrong single-token edits | ground truth |
|---|---|---|---|
| 10G Ethernet MAC, 46 mutants, 4 tests each (2 clocks, seeds, error injection) | 45 CERTIFIED, 1 OPEN, 0 rejected | 35 REJECTED (median 1.4 s), 3 CERTIFIED, 4 INVALID, 1 OPEN | re-simulation agrees with all 97 REJECTED / CERTIFIED verdicts |
| Ibex CPU system, 39 mutants, ISA model as the spec | 28 CERTIFIED, 11 OPEN, 0 rejected | 23 REJECTED (median 2.8 s), 1 CERTIFIED, 1 INVALID, 3 OPEN | all 23 rejected edits fail in real simulation, the certified one passes; true-fix replays reproduce real recordings exactly (11/11) |

- The scoreboard spec found a bug in the round-4 Ethernet testbench (every beat accepted twice)
  that the golden diff had hidden for a whole round, because the golden run had it too.
- 8 of 14 "fixes" that round 4's repair search accepted (masking an error flag) are now rejected.
- Reference-free repair search: 3,392 candidate edits rejected, 8 certified (all confirmed by
  re-simulation), but only 1 at the bug: the rest pass every test, a test-adequacy limit.
- Localization from the spec's symptom, no reference run: the why-slice reaches the mutated line in
  40/45 Ethernet mutants at 1.7k tokens (geomean), vs 6.3k for the file containing the bug and
  39k for the design; a golden diff gives 1.2k.
- Exactness is tested, not assumed: whole-design null replay, a golden cross-check against real
  recordings, and determinism across hash seeds found 18+ replay semantics bugs, now fixed.

**Round 6** ([`docs/round6.md`](docs/round6.md)): **5 real bugs from Ibex's history**, each with a failing
test judged by an ISA model (no golden run). The counterfactual tree reaches the real fix's lines in
213–3,471 tokens of 146k–201k-token designs. 4 of 5 real upstream fixes are CERTIFIED and 1 is OPEN, and every
replayed real fix reproduces the fixed revision's real recording exactly, about 2,000 signals at every
edge, including two multi-file fixes that add ports. Replay is compiled to integer code (identical to the
reference evaluator, checked unit by unit), and any patch is replayed, including parameter,
generate-condition and declaration changes.

Earlier results (round 4, golden-run reference; 3 real Ibex bugs explained in 0.7k–2.3k tokens of a
199k-token design): [`docs/round4.md`](docs/round4.md). Rounds 1–3 (static slicing, learned
ordering, change windows over 61 real Ibex fixes): [`docs/history.md`](docs/history.md).

**Not shown yet:** no LLM agent has been run with these tools; mutants are simpler than real bugs.
Certifying a fix costs ~30 s of compiled Python replay (refuting one about a second), vs ~80 s to rebuild and re-run these small designs; industrial scale is untested (see `docs/HANDOFF.md`).

## Quick start

```
pip install -e .                       # pyslang, numpy, scipy, scikit-learn
(cd tok && npm ci)                     # offline o200k token counting (needs node)
python3 tests/test_tiny.py && python3 tests/test_fields.py && python3 tests/test_limits.py && python3 tests/test_replay.py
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
| `chipctx_symptom` | what failed first per the spec, with expected values |
| `chipctx_validate_patch` | REJECTED / CERTIFIED / OPEN for a patched source file |

A **case file** names the design, the failing run, other recorded tests and the spec (a checker,
or a golden run); see `chipctx/session.py` and `tests/handshake/case_data.json`. From the shell:
`python -m chipctx.validate <case.json> <patched file> [--resim]`.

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
  session.py             case file -> design, recordings, spec, configured engines
  spec.py                specs over recorded or replayed traces (scoreboard, pulse counts, golden diff)
  validate.py            sound patch verdicts by testbench-in-the-loop replay (+ re-simulation)
  reference.py           filelists, case paths, first divergence from a golden run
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
