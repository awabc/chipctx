# Plan: full UVM support

Status: **plan, nothing implemented yet** (written 2026-12-07). This is the starting point for the work.
Update it in place as phases land; move what is done into the topic docs (`how-it-works.md`,
`results.md`, `correctness.md`).

## 1. Why, and what "full support" means

Industrial testbenches are UVM: class-based, randomized, reactive, with checking done by scoreboards
and reference models in class code, sometimes by DPI models (Ibex's own UVM bench checks the core
against Spike through DPI). chipctx today assumes the testbench is SystemVerilog modules whose
non-replayable parts can be taken from the recording, and a Python spec.

"Full UVM support" means, for any UVM testbench that runs in a simulator:

1. **Sound.** No REJECTED or CERTIFIED verdict that real re-simulation would contradict. A verdict
   chipctx cannot back is OPEN. This is not negotiable, and today it is **not** true for UVM (§2.2).
2. **Decided.** OPEN is rare. In particular a reactive driver (one that waits on `ready`) must not end
   the exact range the moment a fix changes `ready`.
3. **Judged by the bench's own checks.** The scoreboard, the reference model, SVA assertions, UVM
   errors: the user should not have to rewrite their scoreboard in Python.
4. **Fast where it matters.** No rebuild of the design per candidate fix. (A UVM bench build costs
   ~90 s even for a 15-line design, §2.1, because the UVM library itself is compiled.)
5. **Explains UVM failures.** A `UVM_ERROR` from a scoreboard becomes a signal-level symptom that the
   explanation (counterfactual tree, why-slice) can start from.

## 2. What was measured before writing this

### 2.1 The tools handle UVM

- **Verilator 5.054 builds and runs a real UVM bench** with the Accellera UVM library (`uvm-core`
  2020.3.1, `+define+UVM_NO_DPI`): `experiments/uvm/stage_tb.sv`, a valid/ready stage with a driver
  that waits on `in_ready` through a virtual interface, a monitor, a scoreboard with a reference model,
  a randomized sequence and a backpressuring sink. Build 88–97 s on 8 threads (15.7 MB of generated
  C++), run well under a second. The scoreboard catches the injected bug (`got 53 expected 54`); the
  correct design passes with 0 UVM errors. `experiments/uvm/build.sh` reproduces it.
- **slang elaborates UVM.** The small bench: no errors from the UVM library. **Ibex's own UVM
  environment** (`dv/uvm/core_ibex`, 118 files with the lowRISC DV library) elaborates in ~1 s with 3
  errors, all explained: two from a coverage `bind` file missing from the file list (`u_fcov_bind`),
  one from a macro that exists only in UVM 1.2 (`m_uvm_get_type_name_func`; Ibex targets UVM 1.2, the
  Accellera `uvm-core` repository has only the 2020 versions; 1.2 is a separate download from
  accellera.org). `experiments/uvm/feasibility.py ibex`.
- **pyslang exposes what is needed**: class methods (`driver::run_phase` is a task), their bodies
  with timing controls (`@(posedge vif.clk)`, `do ... while (!vif.in_ready)`), member accesses through
  virtual interfaces (`vif.in_valid`), and virtual interface types (`SymbolKind.VirtualInterfaceType`).
- **Ibex's UVM bench officially supports only commercial simulators** (Xcelium, VCS, Questa, DSim:
  `dv/uvm/core_ibex/yaml/rtl_simulation.yaml`), links Spike for cosim through DPI, and generates its
  programs with riscv-dv. Running it here needs either a port to Verilator or a commercial simulator
  (open question 1, §8).

### 2.2 chipctx today is unsound on UVM benches

`experiments/uvm/feasibility.py stage` on the stage bench:

- The block `initial begin ...; uvm_config_db#(...)::set(...); run_test("test"); end` is classified as
  a recorded process that reads and writes **only its local `f`** (the recording's file name) and has
  **`affects=False`** ("an initial block without timing runs once at time 0, before any replayed
  change", `graph.py: _record_proc`).
- Everything the UVM components do happens inside that call: the driver writes `vif.in_valid` and
  `vif.in_data` and waits on `vif.in_ready`. None of it is visible to the horizon.
- So a fix that changes `in_ready` is replayed as if the stimulus were fixed, and its verdict is not
  backed by the horizon (no wrong verdict has been demonstrated yet; phase 0's tests should try).
  **Until phase 0 lands, verdicts on UVM benches must not be trusted.**
- `chipctx/graph.py` also crashes on Ibex's UVM environment (an `InvalidExpression` from the unresolved
  bind path, `walk_scope` → `lvals(e.left)`): the graph builder must degrade, not crash.

## 3. The approach

Two ways to run the bench, sharing one engine:

**A. The bench in the simulator, the design in chipctx ("closed-loop co-simulation").** Build the
bench once with the design under test replaced by a generated **proxy module** with the same ports.
The proxy calls chipctx through DPI: when inputs change it asks for the outputs, at each clock edge it
advances the replay. chipctx replays the patched design as a change set against the recording, so the
unchanged parts cost nothing. The bench runs for real: its randomization, reactive sequences,
scoreboard, assertions, DPI models (Spike), `UVM_ERROR` count. The verdict is the bench's own verdict,
and it is exact for **any** bench, because the bench is really simulated and the design is replayed
exactly (the same exactness checks as today, plus a null co-simulation check). This is what makes
support *full*. Cost per candidate: one bench run plus the design's replay, with **no rebuild** (the
bench build is once per bench, cached, and never includes the design).

**B. Replay only, no simulator ("transaction-level replay").** For the fast path (seconds, no
simulator process), re-execute the stimulus side of the bench inside chipctx instead of taking it
from the recording:
- drivers and monitors are tasks with timing controls over virtual interfaces: run them as
  coroutines on the replayed values;
- what drivers send (sequence items) is a recorded **transaction stream**, captured once per run;
- the horizon moves from "the first changed pin the bench reads" to "the first changed value that
  flows back into a *sequence*" (responses, reactive slave sequences, events). For ordinary active
  agents (send items, honour a handshake) the horizon disappears.

Checking in mode B uses what does not need class code: SVA assertions evaluated on the replayed trace,
and specs over transaction streams. Anything else falls back to mode A instead of to a rebuild.

Recommendation: **soundness first (phase 0), then A (phase 2), then B (phases 3–4).** A is the
general answer and becomes the ground-truth and fallback machine for everything after it. B is the
speed path for the common case. A full class interpreter inside chipctx (running the UVM library
itself) is deliberately **not** planned: the library is tens of thousands of lines, and `randomize()`
needs a constraint solver whose results must match the simulator's. The simulator already does both.

## 4. Phases

Each phase has a test design, a measurable exit criterion, and a ground truth by real re-simulation.
Verdict agreement with re-simulation must stay 100%.

### Phase 0: soundness on class-based benches (do first)

1. **Graph robustness.** `graph.py` must not crash on `InvalidExpression` or unresolved hierarchical
   paths; such a unit is recorded with unknown reads (conservative), and the session reports the
   elaboration errors.
2. **What class code can touch.** For every process that calls into class code (directly, or through
   `run_test`, tasks and functions, transitively), compute conservative reads and writes:
   - every member access through a virtual interface: resolve the virtual interface type to **all**
     instances of that interface in the design (refine later from `uvm_config_db::set` calls);
     modports and clocking blocks map to their signals;
   - hierarchical references from class code (`tb.dut.x`, `$root...`);
   - DPI backdoors (`uvm_hdl_read/deposit/force`, string paths): if present, "reads everything"
     unless the paths are constant strings;
   - `bind` instances and assertions in interfaces.
   The `run_test` block then `affects` replay, with those reads and writes. Unknown means "everything
   the bench can see", never "nothing".
3. **Test** (`tests/uvm_stage`, from `experiments/uvm/`, with committed recordings and a Python spec
   equivalent to the scoreboard): a data-only fix is CERTIFIED (the driver never sees a difference);
   a fix that changes `in_ready` is OPEN at the first edge where `in_ready` differs while the driver
   waits on it; the unpatched design is REJECTED. Ground truth: Verilator re-simulation of each patch.
4. **Exit:** the Ibex UVM environment builds a graph; every class-driven process has reads/writes or
   is marked "reads everything"; the stage tests pass on both engines.

### Phase 1: benchmarks

- **UVM stage bench** (phase 0).
- **UVM Ethernet bench.** Port `experiments/eth/tb_eth.sv` to UVM: an AXI-stream TX agent (driver
  honours `tx_tready`), an RX monitor, a scoreboard with the frame transform, the error-injection
  sequence, the same seeds. Re-record the 46 caught mutants with it (Verilator runs UVM). This gives a
  like-for-like comparison with the module-based bench: same bugs, same fixes, OPEN rate and horizon
  per phase, ground truth by re-simulation. Ethernet e006 (the fix changes `tx_tready`) is the
  canonical reactive case.
- **Ibex `core_ibex` UVM environment.** Get UVM 1.2 and the coverage bind file into the file list;
  elaboration and phase-0 classification first. Recording it needs a simulator (§8, question 1).
- Exit: the UVM Ethernet bench reproduces the module bench's verdicts for the mutants' true fixes on
  re-simulation (same bugs caught, same fixes pass).

### Phase 2: closed-loop co-simulation (mode A)

1. **Proxy generation** (`chipctx/cosim.py`): from the elaborated design boundary (`dut` in the case
   file), emit a module with the same name, parameters and ports whose body is DPI calls:
   - `always_comb` on inputs → `chipctx_eval(inputs, outputs)` (combinational paths from inputs to
     outputs must be visible in the same time step);
   - each clock edge → `chipctx_edge(clock)`; register outputs are applied in the NBA region so the
     bench sees simulator-like ordering;
   - several clocks, asynchronous resets, `inout` refused at first.
2. **Bridge.** Prototype: a small C DPI shim that talks to a chipctx Python process over a local
   socket (measure the round trip; ~10⁵ cycles × a few calls should take seconds). Later: the native
   core as a standalone library loaded by the simulator (no Python in the loop), which needs lowered
   programs serialized and the remaining Python callbacks removed from the hot path (phase 5).
3. **The engine side.** Replay with *live* inputs: the design's inputs come from the bench, not the
   recording. That is a change set like any other; the horizon logic is unchanged for processes inside
   the design boundary that cannot be replayed.
4. **Verdict.** The bench's own: test pass/fail from the UVM report server (`UVM_ERROR`/`UVM_FATAL`
   counts) via a `uvm_report_catcher` shipped as `chipctx_uvm_pkg`, plus assertion failures. Also
   record the bench's run so the explanation can use it.
5. **Checks.** Null co-simulation: the unpatched design through the proxy must reproduce the original
   recording exactly, every signal at every edge (requires the same seed; also checks the
   simulator's random stability). Golden cross-check: a mutant's true fix through the proxy must
   reproduce the reference design's real recording. Ground truth: full re-simulation.
6. **Integration.** `validate_patch` uses mode A when the case file names a bench build
   (`"cosim": {...}`): either for every verdict, or only to decide what replay leaves OPEN (the new
   "OPEN → decide" path, replacing "OPEN → rebuild and re-simulate").
7. **Exit:** all patches of the UVM stage and UVM Ethernet benches decided; 100% agreement with
   re-simulation; time per verdict vs a Verilator rebuild + run, measured.

### Phase 3: re-executed stimulus, module level

Before classes: the reactive module-level stimulus that is OPEN today (Ethernet e006's `initial`
block waits on `tx_tready`).
1. Run recorded processes that use timing controls as **coroutines** over replayed values: `@(edge)`,
   `@(signal)`, `wait(cond)`, `repeat (n) @(...)`, `#delay` mapped onto the recorded timeline.
2. Scheduling semantics, each pinned by a test: what a process reads right after `@(posedge clk)`
   (values before the edge's nonblocking updates), blocking vs nonblocking writes from the bench,
   clocking blocks (input skew `#1step` = the previous state; output skew), drives between edges
   (visible at the next edge).
3. Values the coroutine cannot compute (`$urandom`, file reads) still come from the recording, in
   order; a call whose result was not recorded ends the exact range.
4. **Gate:** null re-execution: re-running every stimulus process on the unpatched design must
   reproduce the recorded stimulus exactly. Then e006: OPEN → decided, agreeing with re-simulation.
5. Exit: e006 decided; all 216 recorded verdicts unchanged or decided, none contradicted.

### Phase 4: transaction-level replay of UVM agents (mode B)

1. **Capture the transaction stream.** Per driver, the sequence items it received, in order, with
   their fields. Check first what UVM's own transaction recording gives (`recording_detail`,
   `uvm_text_tr_database`); otherwise ship `chipctx_uvm_pkg::item_logger` (a driver callback or a
   factory override of the sequencer) that writes items to a JSON-lines file next to the recording.
   Infer items from the waveform only as a research option (bind item fields to the pin values the
   driver writes during the original run).
2. **Interpret driver and monitor tasks**: a subset of class code: tasks and functions, locals,
   fields of the item and the component, virtual-interface and clocking-block access, loops,
   `fork/join_none` with a small scheduler, events, semaphores and mailboxes local to the agent, and
   the TLM calls `get_next_item`/`try_next_item`/`item_done`/`put_response`, served by chipctx from
   the captured stream. `uvm_info` and friends are ignored. Constructs outside the subset make the
   process recorded, as today.
3. **Transaction-level horizon**: the stream is valid as long as nothing that feeds back into a
   sequence changes: responses (`get_response`), items written by a monitor to an analysis port that a
   sequence or virtual sequence reads, `uvm_event`s, config changes. Analysis that is static where
   possible, conservative otherwise.
4. **Checking without the simulator**: SVA evaluation on the replayed trace (implication, `##n`,
   `##[m:n]`, `$rose/$fell/$stable/$past`, `disable iff`; slang gives the property ASTs), and
   transaction-stream specs (monitors re-executed produce the output transactions; a Python reference
   model or an expected-stream comparison judges them). The bench's scoreboard itself runs only in
   mode A.
5. Exit: on the UVM Ethernet bench, OPEN rate and verdict time in mode B vs mode A vs re-simulation;
   0 contradictions.

### Phase 5: production

- Standalone native engine for mode A (no Python in the simulator loop); DPI is standard, so the same
  proxy works on VCS, Xcelium, Questa and DSim.
- UVM register-model backdoor (`uvm_hdl_read/deposit/force`) answered by the replay engine.
- **Explaining UVM failures**: a `UVM_ERROR` (caught by the report catcher, with its time and
  component) becomes a symptom: the monitor's interface signals at that edge. The why-slice needs no
  expected value; for the counterfactual tree, expected values come from the scoreboard's message
  when parseable, or from mode A queries ("does the error go away if this output were v?").
- FSDB recordings (UVM shops rarely use VCD).
- Several design instances, design boundaries below the top, partial recordings of UVM runs.

## 5. Risks

| risk | effect | mitigation |
|---|---|---|
| simulator scheduling races in drivers (reading a signal right after an edge) | mode B differs from the simulator | null re-execution gate; mode A is unaffected |
| Verilator's UVM support has gaps (constraints, coverage, DPI) | benches that do not build here | `UVM_NO_DPI` works for the stage bench; keep benches to what builds; commercial simulator for Ibex |
| random stability across a changed design | the bench's stimulus changes in mode A | that is what real re-simulation does too: the verdict is still the re-simulation verdict; the null co-simulation check says whether it is stable |
| socket round trips | mode A too slow on long runs | batch per time step; standalone native engine (phase 5) |
| large divergence (a fix changes most of the run) | replaying the design approaches full simulation in the VM | measure; mode A still avoids the rebuild |
| the design boundary has combinational paths both ways (bench → design → bench in one step) | delta-cycle ordering in the proxy | evaluate on every input change; tests with such loops |

## 6. Ground rules (from the rest of the project)

- The Python engine is the specification; the native core follows; differential tests and verdict
  sweeps after every change (`correctness.md`).
- Every verdict class is checked against real re-simulation on every benchmark.
- No overclaiming: mode A re-runs the bench, so the claim there is "no rebuild of the design, exact
  replay of the design, the bench's own verdict", not "no simulator".

## 7. First steps for the next session

1. `experiments/uvm/build.sh` (needs `$CHIPCTX_EXT/uvm-core`, already cloned) and
   `experiments/uvm/feasibility.py stage` to see the problem of §2.2.
2. Phase 0.1: make `graph.py` tolerate invalid expressions (`feasibility.py ibex` must build a graph).
3. Phase 0.2: virtual-interface resolution and class-code reachability in `graph.py`
   (`_record_proc`, `replay_obstacle`), with `tests/uvm_stage` (case file, committed recordings,
   Python spec, true fix, data-only fix, `in_ready`-changing fix) and Verilator ground truth.
4. Then phase 1 (UVM Ethernet bench) and phase 2 (proxy + socket bridge) on the stage bench.

## 8. Open questions for the owner

1. **Is a commercial simulator available** (VCS, Xcelium, Questa, or DSim)? It decides whether Ibex's
   own UVM environment can be a benchmark as-is, or must be ported to Verilator (Spike cosim through
   DPI, riscv-dv programs).
2. **Mode A messaging.** It re-runs the bench (not the design) in a simulator. Fine as the general
   path, with mode B as the no-simulator fast path?
3. **Other UVM benches** worth targeting (OpenTitan IPs, CORE-V verif) need commercial simulators;
   any preference?
