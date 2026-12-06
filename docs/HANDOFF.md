# HANDOFF (2026-12-06, after round 8): read this first

Earlier handoffs (rounds 1–5) are in `docs/handoff_archive.md`. Results per round: `docs/round4.md`,
`docs/round5.md`, `docs/round6.md`, `docs/round7.md` (the native replay core), `docs/round8.md` (partial recordings),
and `docs/history.md`
for rounds 1–3. Every number below is from those
documents and the JSON under `results/`.

## 1. What chipctx is, in plain words

A chip test fails. The simulator recorded a waveform: the value of every signal at every clock edge.
chipctx takes the design source, that recording and a definition of "correct" (the testbench's own
checker: a scoreboard, or an ISA model for a CPU), and does two things:

1. **Explains the failure.** It walks back from the first wrong value to the lines that caused it.
   At each step it asks: "had this input been different, would the output have been right?"
   (counterfactual tree; why-slice as the fallback). The result is a few hundred tokens instead of a
   ~200k-token design, so an LLM agent or a person can read it.
2. **Judges a proposed fix without re-simulating.** It re-executes the changed logic over the
   recorded run, with the testbench in the loop, and gives one of three verdicts:
   - **REJECTED**: the fix still fails this test (sound).
   - **CERTIFIED**: the fix passes this test over the whole run (sound).
   - **OPEN**: replay is exact only up to a horizon (the first edge where the patch changes a value a
     non-replayable testbench process reads). Past it, re-simulate.

No golden (known-good) design or run is needed. Agents use it through an MCP server
(`chipctx/mcp_server.py`).

## 2. Where things stand (measured)

| evidence | result |
|---|---|
| 10G Ethernet MAC, 46 mutants × 4 tests | true fixes 45 CERTIFIED, 1 OPEN, 0 rejected; wrong edits 35 REJECTED (median 1.0 s), 3 CERTIFIED; all 97 decided verdicts agree with Verilator re-simulation |
| Ibex simple system, 39 mutants, ISA model as spec | true fixes 28 CERTIFIED, 11 OPEN, 0 rejected; wrong edits 24 REJECTED (median 5 s), 1 CERTIFIED (passes in real simulation) |
| **5 real Ibex bugs from git history** (ISA-model failing tests) | the counterfactual tree reaches the real fix's lines in all 5, in 213–3,471 tokens of 146k–201k; 4 real upstream fixes CERTIFIED, 1 OPEN; every replayed real fix matches the fixed revision's real recording exactly (~2,000 signals × every edge) |
| replay exactness | null replay of whole designs = 0 differences; compiled vs reference evaluator 0 mismatches in ~29k unit executions; deterministic across hash seeds |
| speed (round 7 native core) | Ibex certify 2.6 s median (1.5 s warm; was 30 s), refute 0.8 s; Ethernet certify on 4 tests 4.0 s median (was 31 s), refute 0.4 s; Verilator rebuild + 4 runs 78 s. Round 8 (more units in the VM): all patches Ethernet 271 → 213 s, Ibex 178 → 137 s; real Ibex fixes 0.6–2.1 s |
| native core = Python engine | 0 verdict differences over all 216 recorded mutant patches and the 5 real bugs; 0 mismatches in ~53k unit executions vs `Run`; identical change sets on whole replays |
| partial recordings (round 8) | only state, inputs and clocks recorded (Ibex 1.6 MB instead of 11.2 MB): every dropped signal rebuilt, 0 wrong values in 13.5M checked (Ibex, Ethernet); all 216 mutant patch verdicts identical on rebuilt recordings |

Real-bug mining coverage: 61 functional Ibex fixes. 32 are too old for the build harness (pre-May 2020).
Of the 29 buildable, 5 have a failing test from random programs. The other 24 are in PMP, debug mode,
interrupts, the icache, ECC and similar features that ISA-level random programs do not reach.

**Honest summary:** this is a research prototype with a novel, tested core: sound, reference-free
patch verdicts by testbench-in-the-loop replay, plus causal localization sized for an agent. It is not
an industrial tool yet. Sections 3 and 4 say why and what it would take.

## 3. What stands in the way of real industrial use

1. **Scale.** Evaluated on a small RISC-V core (Ibex simple system, ~2,000 replay units, ~200k tokens
   of RTL) and a 10G Ethernet MAC. Industrial SoCs are 100–1000× bigger. Replay now runs in a native
   C++ core (round 7: certifying an Ibex fix takes 1.5–2.6 s instead of 30 s), but cost still grows with
   (recorded edges) × (units re-executed), the patched design is re-elaborated by slang for every patch,
   and runs of millions of cycles have not been measured.
2. **Recordings.** Round 8: a recording of only state (flops, latches, memories), inputs and clocks
   is enough; chipctx rebuilds every combinational signal exactly. Still missing: dumps of selected
   scopes only (unrecorded *state*), and commercial formats such as FSDB. Only VCD is read
   (`chipctx/vcd.py`).
3. **Testbenches.** Here the testbenches are small SystemVerilog modules plus a Python spec. Industrial
   benches are UVM with class-based, randomized, reactive stimulus, DPI and C models. chipctx treats
   every process it cannot re-execute as recorded, and replay is exact only until the patch changes a
   value such a process reads. Highly reactive UVM benches would shorten that horizon and turn many
   verdicts into OPEN.
4. **Existing tools.** Commercial debuggers (e.g. Synopsys Verdi, Cadence's debug and AI-assisted
   regression tools) already do driver tracing, backward root-cause tracing and some what-if analysis.
   Being "a waveform debugger" is not new. What is distinctive: **sound** REJECTED/CERTIFIED verdicts
   from replay with the testbench in the loop, judged by the testbench's own checker with no golden run,
   and causal context packaged for LLM agents. Any write-up must position against these tools honestly.
5. **No evidence yet that it saves time.** No agent or engineer has been measured using it. "Tokens until
   the fix line is visible" and "seconds per verdict" are proxies. The agent A/B study was deliberately
   postponed.

## 4. To become a real industrial tool, it needs three things

### 4.1 A faster engine
- **Status (round 7, `docs/round7.md`):** done as a C++17 core (`native/`, pybind11) with a bytecode
  VM; option A below without per-patch compilation. Ibex replay of a whole program takes 0.84 s (was
  17.5 s), and a warm certification 1.5 s. Left: elaboration (0.4 s per patch on Ibex), the tracer's
  string formatting in Python (0.3 s), long runs (unmeasured), checkpointed replay, and untraced values
  computed in Python.
- **Goal:** certify a fix on Ibex in well under a second, and handle runs of millions of cycles.
- **Option A: generate C/C++ from the existing compiler.** `chipctx/compile.py` already lowers units to
  integer code with explicit widths. Emit C++ instead of Python, build once per patch (only changed
  units), keep the replay loop in C++. Expected 50–100× over the compiled Python.
- **Option B: reuse Verilator for replay.** Build the patched design with Verilator, then drive it from
  the recording: force recorded testbench and unchanged-logic values, and let only the patched cone
  evaluate. This needs `--public-flat-rw` or forcing support, and keeps chipctx's horizon logic on top.
  It is the most realistic path to industrial scale, but it reintroduces a build step (fast
  incremental builds, or checkpoint/restore, would be needed).
- **Either way:** keep `tests/test_compile.py`-style differential checks (new engine vs `Run` on every
  unit and edge) and the exactness cross-checks. They have found 20+ semantics bugs so far.
- **Cheap wins first:** start replay at a checkpoint near the patch's first effect instead of edge −1.
  Bound the work by the spec's cone (already done by `refresh_relevance`).

### 4.2 Partial recordings and UVM-style testbenches
- **Sparse recordings: state + inputs done (round 8, `docs/round8.md`).** `chipctx/sparse.py`
  reduces a recording and rebuilds the combinational part in the native core (`Engine::settle`:
  worklist fixpoint from all-zeros and all-ones, disagreement or failure → `x`); case files take
  `"partial_recordings": true`. Next: **unrecorded state** (dumps of selected scopes only): replay
  forward from reset to rebuild it, as patched replay already does. Then halve expansion time by
  speed (event-driven already, ~2 ms a state): loops checked per bit rather than per signal, or time
  slices on several cores.
  Add an FSDB path (vendor
  converter to VCD, or an open reader) before assuming any format.
- **UVM benches:** the natural next target is Ibex's own UVM environment (`dv/uvm/core_ibex` in the
  Ibex repo, with cosim against Spike). This would test chipctx's horizon on a real industrial-style
  bench. Measure the OPEN rate and horizon length. If the horizon is short, look at transaction-level
  horizons: treat the bench as replayable at the transaction boundary (a driver/monitor contract) instead
  of the signal level.
- **The checker:** use the bench's own scoreboard/cosim as the spec (as `symptom.IsaSpec` does now).

### 4.3 An agent (and user) study
- **Protocol:** the same model and prompt with and without the chipctx MCP tools, on the Ethernet mutants
  (46), Ibex mutants (39) and the 5 real Ibex bugs. Measure solve rate, tokens read, wall time, number
  of simulator runs, and patch correctness, checked by replay **and** by full re-simulation.
- **Needs:** an API key and the owner's approval to spend credits. Ask first; never start it unprompted.
- **MCP gap to close first:** `chipctx_validate_patch` takes one patched file, but real fixes span files
  (`validate.validate_patch` already accepts a map `{original: patched}`). Expose that.
- **A positive result here is the publishable claim.** Without it, the work is a strong engine with proxy
  metrics.

## 5. Other next steps (smaller)
- **More real bugs.** Directed stimulus for PMP, debug mode and interrupts (24 buildable bugs are
  unreached), plus a build harness for 2019–2020 revisions (32 bugs). Also a second real design with a
  bug history (CVA6, OpenTitan IPs).
- **OPEN → automatic re-simulation** inside repair search (`chipctx/repair_search.py`), so OPEN never
  blocks a loop.
- **Weak "wrong variant" generator for real fixes.** 3 of 7 generated wrong edits were harmless on the
  failing program (certified, and they really pass). Use edits that are known to break other tests,
  or more tests per bug.

## 6. Code map (current)
- `chipctx/session.py`: case file → design files, recordings, spec, configured engines.
- `chipctx/graph.py`: slang elaboration → units and dependencies; `replay_obstacle` (which testbench
  processes must be recorded, and why).
- `chipctx/dyn.py`: the engine. `Run` (reference evaluator for one unit), `Engine.value`, `replay`
  (horizon, `$finish`, multi-clock, memories), `why`, `repair`, `narrative_*`, `refresh_relevance`.
- `chipctx/compile.py`: units → Python integer code (`IntVal`, `run_compiled`), with fallback to `Run`.
- `native/` + `chipctx/lower.py` + `chipctx/native.py`: the native replay core. `lower.py` turns units
  into VM programs. `native.py` builds the C++ engine from a Python `Engine`, answers its callbacks
  (unit properties, untraced values, executions the VM declines), and exposes the change set as a
  read-only view. `Engine.replay` uses it automatically; `CHIPCTX_NATIVE=0` turns it off.
- `chipctx/structdiff.py`: semantic signatures of two elaborations → units to re-execute.
- `chipctx/sparse.py`: partial recordings: `classify` (what to keep), `strip_vcd`, `expand` (rebuild,
  in the native core: `Engine::settle`/`expand` in `native/engine.cc`), `compare`, `reduce_and_expand`.
- `chipctx/validate.py`: `validate_patch` (verdicts, parallel tests), `patch_units`, `resimulate`.
- `chipctx/spec.py`, `chipctx/symptom.py` (`IsaSpec`), `chipctx/iss.py` (RV32IMC + Zcmp + M-mode traps).
- `chipctx/crosscheck.py`: replayed fix vs a real recording of the fixed design.
- `chipctx/mcp_server.py`: the agent tools. `chipctx/vcd.py`: multi-clock timeline.
- `experiments/eth/`: Ethernet v2 bench, spec and pipeline (`eth2_*.py`).
- `experiments/ibex/`: harness (`run_test.sh`), program generator (`gen_prog.py`), mutants
  (`ibex2_*.py`), real bugs (`realbugs.py` mines, `realbugs_eval.py` evaluates).
- `tests/`: `test_replay.py` (null replay, verdict soundness, structural patches, determinism),
  `test_compile.py` (compiled vs reference), `test_native.py` (native core vs Python: recording store,
  every unit at every edge, patched replays, verdicts), `test_sparse.py` (partial recordings: rebuilt
  values and verdicts), `test_limits.py`, `test_tiny.py`, `test_fields.py`.
  Small designs in `tests/{handshake,dualport,limits,structural,packed2d,combo}`; `tests/README.md`.
- `experiments/sparse/`: `recon.py` (rebuilt vs full recording), `sweep.py` (verdicts on rebuilt
  recordings).
- Per-folder READMEs (`chipctx/`, `native/`, `tests/`, `experiments/`) hold the technical detail; the
  top-level README is deliberately short and jargon-free.

## 7. Running it
```
pip install -e .                                  # pyslang 12.2, numpy; builds the native core (C++17)
python3 setup.py build_ext --inplace              # rebuild the native core after editing native/
for t in tests/test_*.py; do python3 $t || echo FAIL $t; done        # all pass, also with CHIPCTX_NATIVE=0
python -m chipctx.validate <case.json> <patched file> [--resim]
claude mcp add chipctx -- python3 -m chipctx.mcp_server
```
- Large data lives in `$CHIPCTX_EXT` (default `../ext`, ~10 GB): Ibex and Ethernet checkouts, builds,
  recordings, `venv_ot` (FuseSoC fork for Ibex; needs `packaging`), real-bug builds `ibex_real*`. All of
  it can be regenerated, and the `wt_*` worktrees and `*_build` directories are safe to delete.
- Tools: Verilator 5.054, Homebrew `llvm` + `lld` as the RISC-V assembler (there is no RISC-V GCC), node
  for token counting (`tok/`).
- Pushing: the GitHub token lacks the `workflow` scope (no `.github/workflows` pushes), and `gh` is
  not installed.

## 8. Gotchas (learned the hard way)
- **Native core: the Python engine is the specification.** Any change to replay or unit semantics
  goes into `dyn.py`/`compile.py` first, then into `native/engine.cc`/`lower.py`, then
  `tests/test_native.py` and a sweep of recorded verdicts (round 7 §3) must show zero differences.
- Rebuild the extension after editing `native/` (`python3 setup.py build_ext --inplace`); a stale
  `.so` silently runs old code.
- Callbacks held by the C++ engine must not reference Python objects strongly (`native.py` uses a
  weak reference): Python's collector cannot see cycles through the extension.
- slang leaves `.constant` unset inside function bodies (e.g. casez items); use the literal's value.
- **Element keys vs generate scopes.** `mem[5]` is an array element, `gen_cntrs[19].x` is not. Always
  use `dyn.is_elem` / `dyn.elem_base`, never `"[" in key`.
- Never memoise a `value()` query that re-entered itself while being computed.
- `Engine.value` must never guess. The zero fallback for an unrecorded combinational signal applies only
  to signals a patch adds (`Engine.new_keys`); a signal with several writers is composed bit by bit
  (`_compose_comb`).
- Expansion (`Engine::settle`): a value in neither the buffer nor the recording is unknown. Asking the
  Python engine to rebuild it re-runs the design's history (20 ms a read on Ibex) for no answer.
- Don't rebuild the native extension while other processes have it loaded: the build overwrites the
  `.so` in place.
- Packed multidimensional selects are in elements: scale by element width (both `Run` and the compiler).
- Never rewrite a candidate patch in place and re-elaborate in the same process: pyslang caches by
  path (`validate.materialize` makes content-addressed copies).
- `Engine._bits` must render wide values with `SVInt.toString` (str() abbreviates).
- Verilator's trace shows some combinational values one edge early (cases e030, m114). Registers
  always match. Don't "fix" the engine to agree with those.
- Parallel validation uses spawned processes: drive it from script files, not stdin.
- Graph elaboration must use the same defines and parameters as the simulation.
- zsh does not word-split `$var` in loops (`for a in "x 1"; do cmd $a` passes one argument). Running
  re-simulations in parallel in the same worktree collides: use one worktree per job.
- macOS has no `timeout`: use `perl -e 'alarm N; exec @ARGV'`.

## 9. Things that did not work (measured; don't retry blindly)
- Single-point certified decisions: bugs are persistent, so no single value at a single cycle fixes a run.
- Novelty ordering of the explanation search: worse in 7/8 cases.
- Blind repair search as a localizer: it overfits. With a reference-free spec, 8 certified repairs out of
  3,392 candidates, only 1 at the bug. That is a test-adequacy limit, not a replay error.
- Static-cone tricks (rounds 1–3): folding, dead-branch pruning, field sensitivity. ~1.0×.

## 10. Working with the owner
- The goal is something genuinely novel and true. No overclaiming: report negative results plainly.
- Measure everything, and check claims against real re-simulation.
- The owner has given standing permission to commit and push to `awabc/chipctx`.
- Spending API credits (the agent study) needs explicit approval.
