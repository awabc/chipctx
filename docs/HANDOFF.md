# HANDOFF (updated 2026-12-02, round 6): read this first

Round 6 (`docs/round6.md`): compiled replay (`chipctx/compile.py`, differential-tested by
`tests/test_compile.py`), any patch (`chipctx/structdiff.py`), 5 real Ibex bugs mined with ISA-model
failing tests (`experiments/ibex/realbugs.py`, `realbugs_eval.py`; ISS models traps now). Next: directed
stimulus for PMP / debug / interrupt bugs; a harness for pre-2020 revisions; the agent A/B.
Gotchas: element keys vs generate scopes (`dyn.is_elem` / `elem_base`), never memoise re-entrant
`value()` queries, zsh does not word-split `$var` in loops.

# HANDOFF (2026-12-01, round 5)

## State in one paragraph
Round 5 (`docs/round5.md`) removes the golden run. The testbench is replayed together with the
design. Processes replay cannot re-execute (stimulus, `#delay`, `$urandom`, I/O, DPI) come from the
recording, and replay is exact until it changes a value one of them reads (the horizon). A spec
(scoreboard, ISA model) judges the replayed run. Patch verdicts are REJECTED / CERTIFIED (both
sound) or OPEN past the horizon. Exactness is tested by whole-design null replay, by a golden
cross-check (the true fix replayed on the mutant's recording must reproduce the reference design's
real recording) and by determinism. These found 15 engine semantics bugs, now fixed (table in round5.md).

## Where the code is (new in round 5)
- `chipctx/session.py`: case file -> design, recordings, spec, configured engines (`engine_hooks`
  e.g. memory images). `chipctx/spec.py`: specs over traces. `chipctx/validate.py`: verdicts, `--resim`.
- `chipctx/dyn.py`: `refresh_relevance` (the spec's cone of influence, horizon keys, sinks),
  `replay(..., k_start=-1, monitor=...)` with `horizon`, `finished_at`, `replayed_through`.
- `chipctx/graph.py`: `replay_obstacle` / `g.recorded` (which processes are recorded, and why).
- `chipctx/symptom.py`: `IsaSpec`, `elf_word_image`. `chipctx/crosscheck.py`: golden cross-check.
- Ethernet v2: `experiments/eth/{tb_eth.sv, spec_eth.py, eth2_build.py, eth2_cases.py, eth2_validate.py,
  eth2_localize.py, eth2_summary.py}`. Builds and recordings in `$CHIPCTX_EXT/eth2`.
- Ibex: `experiments/ibex/{ibex2_validate.py, ibex2_summary.py}`.
- Tests: `tests/test_replay.py` (null replay, verdicts on a reactive handshake testbench, structural
  patch, golden-run case). `tests/handshake/`.

## Next steps
1. Replay of declaration / parameter / generate changes (now OPEN).
2. Automatic OPEN -> re-simulation in repair search; run `repair_search.search_session` on Ethernet v2
   and Ibex and measure overfitting against the four-test suite.
3. Speed: replay is Python (about 5k unit executions/s). Parallelise tests; compile hot units.
4. Real bugs with their testbench's own checker (HWE-Bench failing tests), then the agent A/B.

## Gotchas
- Never rewrite a candidate patch in place and re-elaborate it in the same process: pyslang caches
  sources by path (`validate.materialize` handles it).
- `Engine._bits` must render wide values with `SVInt.toString` (str() abbreviates).
- The v1 Ethernet testbench (`tb_eth_v1.sv`) is kept only to reproduce `results/ethmut` etc.

---

# HANDOFF (updated 2026-11-30): read this first

## State in one paragraph
The README's Round 4 section has every number.
- The replay engine (`chipctx/dyn.py`) is now exact: null replay of the Ethernet MAC's files
  reproduces the recording with 0 differences.
- Correct semantics now: nonblocking writes, multi-clock, latches, untraced memories,
  testbench edge races, held registers.
- On top of it:
  - why-slice: the robust localizer (Ethernet 51/56, geomean 1.3k tokens, 4.6× better than
    the fix-file oracle);
  - counterfactual tree: the explanation layer, 36/56 and 19/37 after the engine fixes;
  - **patch validation by replay:** 55/56 true fixes accepted, 50/51 wrong rejected,
    ~3 s vs minutes to rebuild;
  - MCP server for agents.
- Automatic repair search finds exact fixes only when they are in the edit space, and
  otherwise overfits (single stimulus).

## Files added this session
- `chipctx/patchcheck.py`: check A (failing run, until testbench inputs diverge) and check B
  (`check_on_reference`, whole reference run, early stop).
- `chipctx/repair_search.py`
- `chipctx/mcp_server.py`: `claude mcp add chipctx -- python3 -m chipctx.mcp_server`, with case
  JSONs like `tests/limits/case.json`.
- `experiments/dyn/dyn_generic.py`: certified-decision search, unified guided/unguided search, search-order
  rendering.
- `experiments/eth/{patch_eval,repair_eval,eth_summary}.py`; `tests/test_limits.py`.

## Things that did not work (measured; don't retry blindly)
- Single-point certified decisions. Bugs are persistent: no single value at a single cycle
  fixes the run (checked with ground truth).
- First-time-behaviour (novelty) ordering: worse in 7/8 cases.
- Blind repair search as a localizer: overfits.

## Next steps
1. **Agent A/B with the MCP server** (needs an API key; ask the user). Compare an agent with
   and without chipctx tools on the Ethernet and Ibex mutants and the 3 real bugs, measuring
   solve rate, tokens and patch correctness, with the patch checked by replay *and* by full
   re-simulation.
2. Ibex patch validation: wire the ISA/RVFI reference and the instruction-memory model into
   replay.
3. Several reference runs (seeds) for check B, against overfitting.
4. Speed: replay is Python; checkpointed Verilator for very large designs.

---

# HANDOFF (updated 2026-11-29): read this first

## State
Round 4 is described at the top of README.md (numbers and caveats are all there). In short:
- An execution-replay engine (`chipctx/dyn.py`) handles any SystemVerilog/Verilog design:
  multi-clock, latches, untraced memories, golden-run or ISA reference. Validated
  475 of 476 values against Verilator.
- Measured on 3 real Ibex bugs, 37 Ibex mutants, and 56 mutants of a 2-clock 10G
  Ethernet MAC (verilog-ethernet).
- **The robust method is the execution why-slice.** The hybrid (counterfactual tree up to a
  budget, then why-slice) never misses and is 4.3× / 1.8× better than the static cone.
- The counterfactual tree is excellent on wrong-value bugs and fails on
  wrong-transaction (control-flow) bugs.

## Where the code is
- `chipctx/dyn.py`: the engine. `Run` executes one unit; `Engine.why` is the BFS slice;
  `Engine.repair` does value replacement; `narrative_tree` renders the explanation;
  `add_memory_port` inverts a testbench memory; `state_only` hides combinational signals.
- `chipctx/vcd.py` (multi-clock timeline, aliases), `chipctx/iss.py` (RV32IMC+Zcmp),
  `chipctx/symptom.py` (ISA divergence: PC, then event kind, then value).
- `experiments/dyn/dyn_eval.py` (Ibex), `experiments/dyn/dyn_generic.py` (any design, golden-diff), `chipctx/explain.py`
  (agent-facing CLI).
- `experiments/ibex/`: Ibex harness, tests, mutation (`mutate.py`, `mut_worker.py`, `mut_regen.py`,
  `mut_rescore.py`, `mut_summary.py`), random programs (`gen_prog.py`, `rand/`).
- `experiments/eth/`: Ethernet MAC TB (`tb_eth.sv`, loopback, 2 clocks), `build.sh`, `eth_worker.py`,
  `eth_summary.py`. Mutant artifacts are in `../ext/ethmut/<id>`; Ibex ones in `../ext/mutkeep/<id>`.
- `results/mut`, `results/ethmut`: JSON per mutant plus `.tree.txt` explanations.
  `results/dyn`: the 3 real bugs.

## Next steps (priority order; see the architecture discussion in the session)
1. **Replay-based patch validation.** Re-elaborate the patched module, replay the recorded
   run through its cone, and check that the symptom is gone and other outputs match golden.
   Seconds, independent of design size. Closes the agent loop.
2. **Agent tool API + A/B.** Expose `why`, `candidates` and `assume(sig, cycle, value)`, and let
   the LLM choose branches (it replaces the "surprise" heuristic). Needs an API key and the
   user's go-ahead to spend credits.
3. Wrong-transaction bugs: align events/transactions (which instruction or packet should be
   in flight) instead of values; or a small MaxSAT over the dynamic slice for joint causes.
4. Trace-derived module contracts as a design-level compression (summaries checked
   against passing runs).
5. Speed: replace Python re-execution with Verilator checkpoints or public-signal access.

## Gotchas
- Graph elaboration must use the *same* defines and params as the simulation (an `ifdef BUG`
  bit me once).
- `mut_worker` used to save no sources: fixed; `mut_regen.py` rebuilds them with
  `fusesoc --setup`.
- macOS has no `timeout`; the Ethernet TB has its own watchdog.
- `../ext` is large (Ibex builds ~3 GB, Ethernet mutants), all safe to delete.

---

# HANDOFF (updated 2026-11-28): read this section first

## Current state in one paragraph
Task 1 (real bisect) is done, and it weakened the round-3 claim; see `experiments/ibex/README.md`.
Since then, a **new method** has been built and measured on 3 real Ibex bugs. It slices
the *failing execution*, not the static design. Its best variant, **temporal value
replacement**, reaches the true root-cause line after **3.3k–6.4k tokens** of a ~199k-token
design. The static cone needs 46k–91k for the same bugs, and the breadth-first dynamic slice
13.9k–26.8k. It uses no bug history and no learned prior, and the symptom is found
automatically. n = 3, so this is promising, not proven. The next step (mutation-based
evaluation) was just set up.

## How the new method works (`chipctx/dyn.py`, `experiments/dyn/dyn_eval.py`)
1. **Automatic symptom** (`chipctx/iss.py`, `chipctx/symptom.py`): a Python RV32IMC+Zcmp ISS
   is compared with the RTL's RVFI stream taken from a VCD. The first diverging register write
   or store, plus its cycle, is the symptom. It is mapped to the real interface: the data-bus
   store or the register-file write port (`--symptom iface`).
2. **Re-execution with slang**: every unit (always block, assign, port binding) can be
   re-executed at any cycle. Recorded VCD values are bound as `EvalContext` locals and slang
   evaluates the expressions, functions included. Unpacked-array reads go through a small
   fallback evaluator (`Run.ev2`). Untraced signals are computed lazily.
   Fallback rate on all three bugs: 0.
3. **why-slice** (`Engine.why`): BFS over (signal, cycle). It covers executed assignments,
   taken decisions, and "potential" decisions whose untaken branch writes the signal.
   Optional but-for pruning (`--prune`). This gave only 2–2.5× over static.
4. **Temporal value replacement** (`Engine.repair`, `--repair`): the expected value at the
   symptom comes from the ISS. At each step, keep only the inputs whose single replacement
   repairs the output to its expected value, then recurse with that input's expected value
   and a **care mask** (the bits that matter). Candidate values are:
   - algebraic deltas: the expected value itself, `x + (exp − y)`, `x ^ (exp ^ y)`;
   - all values, for signals of 4 bits or fewer;
   - **values the same signal took in other cycles of the run** (hardware reuses logic,
     so the correct value usually appeared elsewhere).

   Primary DUT inputs (clock, reset, memory data) are never "repaired". Only drivers on the
   repair path are shown.

Reproduce a row (VCDs come from `TRACE=1 experiments/ibex/run_test.sh`; see `results/dyn/README.md`):
```
python3 experiments/dyn/dyn_eval.py --build <ext/builds/..._vcd> --vcd <ext/vcd/x.vcd> --elf experiments/ibex/<t>.elf \
    --fix rtl/<file>.sv:<line> --repair          # or: --prune --symptom iface
```

## Honest caveats
- n = 3, and these are bugs I already knew about. Fix lines were scored strictly: for Zcmp,
  only line 418. Line 493 is a side optimisation on every instruction's path, and counting it
  would flatter the result.
- Prior art: dynamic slicing, Verdi active-driver tracing, value-replacement and angelic
  debugging in software, SAT-based design debugging (Veneris). What is new: combining an
  automatic ISA-oracle symptom, slang re-execution and *temporal* value replacement as
  agent context, measured in tokens.
- Not yet shown: that the cost is independent of design size (on very large designs), and
  agent A/B results.
- The ISS counts a Zcmp instruction as 1 for minstret; Ibex counts micro-ops. Random
  programs therefore leave out counter CSRs.
- Two engine bugs were found and fixed: unit identity collided across module instances and
  generate replicas, and partial writes ignored earlier definitions. All numbers above are
  from after these fixes.

## Next steps (in order)
1. **Mutation evaluation** (the infrastructure is ready): `experiments/ibex/gen_prog.py SEED` generates
   random programs that match the fixed RTL (6/6 programs checked at `64184334`, WB=1).
   - Write `mutate.py`: single-statement mutants in `rtl/*.sv` (drop an `&` term, `&`↔`|`,
     negate a condition, constant ±1, swap mux arms).
   - Build each mutant with `run_test.sh` (TRACE=1, about 40 s).
   - Keep the killed mutants and run `experiments/dyn/dyn_eval.py` in its three modes with
     `--fix <mutated line>`.
   - Report the median and geomean of tokens until fix, plus the hit rate.
2. Add `--prune`/`--repair` output as an agent-facing CLI or MCP tool (`why <sig> <cycle>`),
   then run the agent A/B (old Task 3).
3. Look at scaling: the same bug in a larger SoC (OpenTitan earlgrey) to compare static vs
   repair growth.
4. HWE-Bench failing tests (old Task 2) as real symptoms.

## Environment notes
- Builds: `experiments/ibex/run_test.sh` (`SIM_ARGS="--WritebackStage=1"`, `TRACE=1`, `TRACE_OUT=`).
  The fusesoc `@ot` fork venv is at `../ext/venv_ot`.
- Assembler: `brew llvm lld`; there is no RISC-V GCC (downloading one was blocked).
- Large local data (not in the project): `../ext/builds` (~3 GB, safe to delete),
  `../ext/vcd`, and worktrees `../ext/wt_*`.

---

# HANDOFF: chipctx → Claude Code

Read this first, then README.md (every number, method and caveat is there).

## Who and what
- **Owner:** Awab Choudhury, McGill Honours EE undergrad (mixed-signal / IC track).
- **Goal:** a genuinely new way to compress or represent chip designs so LLM agents can
  verify and debug them with far less context. He wants an open-source tool and a result
  strong enough to share publicly ("look what a student built"). It has to be *true*,
  so no overclaiming.
- **Working style he expects:** keep trying new ideas; measure everything; report
  negative results plainly; render math in LaTeX.

## Where things stand (all measured on 61 real Ibex bug fixes from git history)
Metric: **tokens an agent reads until the line the real fix changed is visible**
(o200k tokenizer). For each bug, take the median over up to 8 checked outputs
(`rvfi_*`, instruction and data bus) that the bug can reach; then the geomean across bugs.

| method | tokens until fix | vs full design |
|---|---|---|
| full design | ~105k | 1× |
| sound cycle-bounded cone, causal-distance order (round 1) | ~15k | 6.6× |
| + learned p/c optimal-search order (round 2, 10-fold CV) | – | 16.3× (2.45× over round 1, CI [1.71, 3.47]) |
| + git-history features (temporal test) | – | 16.8× |
| **change-window slicing, bisect to introducing commit (round 3)** | **~1.1k** | **~91×** |
| change window = nightly / weekly CI | 2.0k / 3.4k | 52× / 30× |

Key findings:
- Control dependence (stall/valid/flush guards) causes the cone blowup: 25× more
  tokens than data-only at k=1. It is also where bugs are: 55% of bug–symptom pairs
  reach the fix only through a control edge, and the controller holds 19 of 61 bugs. Never prune control.
- These did not help (measured): folding repeated code (1.0× on hand-written RTL),
  constant-dead-branch pruning (0.3%), field/element sensitivity (1.00–1.03×),
  dataflow-first ordering (worse), lexical symptom matching (~0).

**Unverified assumptions you should test first:**
1. The round-3 bisect result was *reconstructed* with SZZ (the most recent blamed line among
   the fix's code lines), not produced by running a test. Real bisect finds the first
   failing commit, which can differ.
2. There is no agent in the loop yet. "Tokens until visible" is a proxy for agent cost.
3. Only one design (Ibex) and one config (opentitan) have been used.

## Next tasks, in priority order
1. **DONE (2026-11-28), see `experiments/ibex/README.md`.** Result: fix in bisected window for 1/3 bugs;
   SZZ windows are near-circular. Original task: **Real bisect with a simulator.** `brew install verilator`. Build Ibex's simple_system
   (`examples/simple_system`, needs a RISC-V GCC: `brew install riscv-gnu-toolchain`
   or use a prebuilt) or the cosim flow. For 2–3 bugs (start with `aad1b84728`, the
   Zcmp handshake bug, introduced by `c42aab7a`), write a test that fails at the buggy
   commit, `git bisect run` it, and check that the change-window slice from the
   bisected commit contains the fix line. This converts the round-3 claim from
   reconstructed to demonstrated.
2. **Get HWE-Bench data.** Run `hf download henryen/hwe-bench --repo-type dataset`
   (`lowRISC__ibex.jsonl` etc.). It has real issue texts and execution-validated failing tests. Use
   them to (a) replace the "median over symptoms" assumption with the real failing
   signal, and (b) add issue-text features to the prior (likely the largest remaining
   gain beyond regressions).
3. **Agent A/B.** Run an agent on HWE-Bench Ibex tasks with and without a chipctx tool
   (an MCP server or CLI exposing `slice`, `expand`, `--good/--bad`). Report solve rate, total
   tokens, cost and file precision. This is the publishable result.
4. **Dynamic slicing** now that a simulator exists: prune cone drivers whose signals
   never toggled in the failing window (`--trace-fst --public-flat-rw`). Measure on top
   of the change window.
5. **Second design** (CVA6 or OpenTitan) to check that the prior and change-window gains transfer.

## Setup on the Mac
```
tar xzf chipctx.tar.gz && cd chipctx
git clone https://github.com/lowRISC/ibex ../ext/ibex       # default REPO; override with IBEX_REPO=..., IBEX_WORK=...
pip install pyslang scikit-learn scipy numpy
brew install node verilator && (cd tok && npm i gpt-tokenizer)
python3 tests/test_tiny.py && python3 tests/test_fields.py
```
Paths: `REPO` defaults to `../ext/ibex` and `WORK` to `/tmp/ibex_versions` (env `IBEX_REPO`,
`IBEX_WORK`); `experiments/static/t_slice.py` takes the root as argv. Old-commit checkouts are recreated
automatically with `git archive`. Simulator flow: `brew install verilator llvm lld libelf`,
see `experiments/ibex/README.md`.

Reproduce:
- `python3 experiments/static/experiment.py` (about 15 min): mines fixes and writes `results/ibex_fixes_v3.jsonl`.
- `DUMP=results/dump4 python3 experiments/static/dump.py`: per-bug features, including git blame.
- `python3 experiments/static/stats.py hist,lex` (learned ordering) and `python3 experiments/static/regression.py` (change windows).

## File map
- `chipctx/graph.py`: slang AST → statement-level dependency graph. Data and control deps are kept
  separate (`cdeps`), access paths are field-sensitive, dead flags are recorded.
- `chipctx/slice.py`: cycle-bounded sound cone; orderings (`hops`, `dataflow`, `tokens`,
  `fanin`, `learned`); rendering; token counting through `tok/count.mjs`.
- `chipctx/cli.py`: `python -m chipctx.cli <root> <signal> -k 2 --order learned [--repo R --good G --bad B]`.
- `chipctx/fold.py`: lossless template/affine folding (a negative result, kept for generated RTL).
- `chipctx/targets/ibex.py`: Ibex file list, opentitan config parameters, RVFI define.
- `experiment.py`, `dump.py`, `experiments/static/{rank,model_select,stats}.py`, `regression.py`: the evaluation pipeline.
- `results/`: JSONL per bug, `dump4/` features, `prior_ibex.npz`, and the demo slices.

## Rules of the road
- Model selection on dev only (≤2020 bugs); score the temporal test once.
- Report confidence intervals and sign tests; n=19 temporal-test bugs is small.
- Keep the cone **sound**. Compression may reorder it or intersect it with change windows
  (sound under a stated assumption), and must always fall back to the full cone.
- The excluded non-functional commits are listed in `experiments/static/analyze.py` (`EXCLUDE`).
