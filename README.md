# chipctx

**Debug a failing chip simulation with an AI agent: find the cause in a few hundred tokens, and
check a proposed fix in seconds, without re-simulating and without a known-good design.**

chipctx reads a SystemVerilog/Verilog design, one recorded run of a failing test, and the
testbench's own definition of "correct" (a scoreboard, an ISA model). From those it gives an LLM
agent, or an engineer, two things:

1. **Why it failed.** A short causal chain from the first wrong value back to the lines that
   produced it: a few hundred tokens instead of a 200k-token design.
2. **Whether a fix works.** It replays the recorded run with the patched logic and the testbench in
   the loop, and returns a verdict that agrees with real re-simulation.

It is built on [slang](https://github.com/MikePopoloski/slang) and talks to agents over
[MCP](https://modelcontextprotocol.io).

> **Status: research prototype.** The core is tested hard and every number below is measured,
> but it has not yet been run at industrial scale or measured with a real agent in the loop.
> See [Limits](#limits).

---

## What it looks like

A small design where a write path corrupts some words. chipctx walks back from the wrong output
to the line that caused it:

```
[+0..-356] out_q = lat = rd_q = ... is 0x0, should be 0x4
      limits.sv:30: if (rst) out_q <= '0; else out_q <= lat;
      limits.sv:27: always_latch if (en) lat = rd_q;
      limits.sv:24: always_ff @(posedge clk_b) rd_q <= mem[raddr];
      limits.sv:21: always_ff @(posedge clk_a) if (we) mem[waddr] <= wdata;
  [-357] wdata is 0x0, should be 0x4   <== nothing upstream explains it
      limits.sv:14: scramble = din + 8'h11;
      limits.sv:16: wdata = din[7] ? (scramble ^ 8'h04) : scramble;   // BUG
```

The trace crosses two clock domains, a memory and a latch, 357 cycles back in time. Each step was
checked by asking "had this input been different, would the output have been right?"

Then the agent proposes a fix, and chipctx judges it:

| verdict | meaning |
|---|---|
| **REJECTED** | The fix still fails this test. Guaranteed: real re-simulation fails too. |
| **CERTIFIED** | The fix passes the test over the whole run. Guaranteed: real re-simulation passes too. |
| **OPEN** | Replay is exact only up to some cycle, because the fix changes a value that the non-replayable part of the testbench reacts to. chipctx says where, and you re-simulate to decide. |

No golden run or previous good version of the design is needed: the testbench's own checker
decides what "correct" means.

## How it works, briefly

A simulator records a waveform: the value of every signal at every clock edge. chipctx elaborates
the design with slang, splits it into small units (each `always` block, continuous assignment and
port connection), and can re-execute any unit at any cycle on the recorded values.

- **Explaining** re-executes the units that wrote the wrong value, sees which statements and
  branches actually ran, and tries counterfactual inputs to find the one that carried the error.
- **Judging a fix** replays the run forward with the patched units, re-executing only what the
  change touches and taking everything else from the recording. Testbench code that cannot be
  re-executed (random stimulus, DPI) stays recorded, and replay stops being exact the moment the
  fix changes something that code reads. That point is the OPEN horizon.

Any patch can be judged: statement edits, new signals and ports, parameter and generate changes,
and fixes that span several files.

## Results

All numbers are from [`docs/round5.md`](docs/round5.md) and [`docs/round6.md`](docs/round6.md),
checked against real Verilator re-simulation.

**Real bugs from the history of [Ibex](https://github.com/lowRISC/ibex)** (a RISC-V CPU core),
each caught by a test judged by an ISA model:

- In all 5 bugs, the explanation reaches the lines of the real upstream fix within
  **213–3,471 tokens**, out of 146k–201k tokens of design.
- 4 of the 5 real fixes are CERTIFIED, 1 is OPEN, none is wrongly rejected.
- Every replayed fix reproduces the fixed design's real recording **exactly**: about 2,000 signals
  at every clock edge, including two fixes that add ports across files.

**Injected bugs** (single-token mutants), each with the true fix and a plausible wrong fix:

| design | true fixes | wrong fixes |
|---|---|---|
| 10G Ethernet MAC, 46 bugs, 4 tests each | 45 CERTIFIED, 1 OPEN, 0 rejected | 35 REJECTED (about a second each), 3 CERTIFIED (pass every test: the tests can't tell), 4 don't compile, 1 OPEN |
| Ibex CPU system, 39 bugs | 28 CERTIFIED, 11 OPEN, 0 rejected | 23 REJECTED, 1 CERTIFIED (it really passes), 1 doesn't compile, 3 OPEN |

Re-simulation agrees with every one of the 97 decided Ethernet verdicts and every decided Ibex
verdict.

**Speed.** A native C++ replay core ([`docs/round7.md`](docs/round7.md)) gives the same verdicts as
the Python engine on every patch above, about 10× faster:

| | Python engine (round 6) | native core |
|---|---|---|
| Ibex: certify a fix (median) | 30 s | 2.6 s (1.5 s with the design already loaded) |
| Ibex: refute a wrong fix (median) | 5 s | 0.8 s |
| Ethernet: certify a fix on 4 tests (median) | 31 s | 4.0 s |
| Ethernet: refute a wrong fix (median) | 1 s | 0.4 s |

Rebuilding and re-running these small designs in Verilator takes about 80 seconds.

Along the way: the reference-free checker found a bug in our own Ethernet testbench that comparing
against a golden run had hidden for a whole round, and tests of replay exactness found and fixed
20+ subtle semantics bugs.

## Quick start

```sh
pip install -e .              # pyslang, numpy; builds the native core if a C++17 compiler is present
(cd tok && npm ci)            # optional: offline token counting (needs node)
for t in tests/test_*.py; do python3 $t || echo FAIL $t; done
```

Without a compiler, everything runs in Python: same answers, slower. `CHIPCTX_NATIVE=0` forces the
Python engine. After editing `native/`, rebuild with `python3 setup.py build_ext --inplace`.

Judge a patch from the shell:

```sh
python -m chipctx.validate tests/handshake/case_data.json my_fix.sv [--resim]
```

A **case file** says where everything is: the design's file list and top module, the failing
recording, other recorded tests, and the spec (a Python checker, or a golden recording).
See [`tests/handshake/case_data.json`](tests/handshake/case_data.json) and
[`chipctx/session.py`](chipctx/session.py).

## Use it from an AI agent

```sh
claude mcp add chipctx -- python3 -m chipctx.mcp_server
```

Then point the agent at a case file. The server needs no extra dependencies.

| tool | what it does |
|---|---|
| `chipctx_symptom` | What failed first, according to the spec, with the expected values |
| `chipctx_explain` | The causal explanation of that failure |
| `chipctx_why` | One causal step: the statement that produced a value, its inputs, and which input change would fix it |
| `chipctx_value` | A signal's value at a clock edge, including signals that were never recorded |
| `chipctx_validate_patch` | REJECTED / CERTIFIED / OPEN for a patched source file |

## Limits

Honest list; [`docs/HANDOFF.md`](docs/HANDOFF.md) has the detail.

- **Scale.** Tested on a small RISC-V core (~200k tokens of RTL) and an Ethernet MAC. Industrial
  SoCs are 100–1000× bigger.
- **Recordings.** Assumes a near-complete VCD. Real projects dump selected scopes, often in FSDB.
- **Testbenches.** Tested with small SystemVerilog benches. Reactive UVM benches will shorten the
  exact-replay horizon and make more verdicts OPEN.
- **No agent study yet.** Nobody has measured whether an agent fixes bugs faster with these tools.
  Tokens-to-the-fix and seconds-per-verdict are proxies.
- Commercial debuggers already do driver tracing and some what-if analysis. What's new here is
  sound fix verdicts judged by the testbench's own checker, with no golden run, packaged for agents.

## Repository layout

```
chipctx/            the library
  dyn.py            the replay engine: re-execution, explanations, forward replay
  compile.py        units compiled to integer code (checked against the reference evaluator)
  lower.py          units lowered to the native core's VM programs
  native.py         runs replay in the native core; answers its questions from the Python engine
  validate.py       patch verdicts by replay (and by re-simulation, for ground truth)
  session.py        case file -> design, recordings, spec, configured engine
  spec.py           checkers over recorded or replayed runs (scoreboards, golden diffs, ...)
  graph.py          slang elaboration -> units and dependencies
  structdiff.py     what a structural patch (parameters, generates, declarations) changes
  vcd.py            multi-clock VCD reader
  iss.py, symptom.py  RISC-V ISA model used as the Ibex spec
  mcp_server.py     the MCP server for agents
native/             the C++ replay core: recording store, replay loop, VM (Python bindings)
experiments/        evaluation drivers: Ibex (mutants, real bugs), Ethernet, early static slicing
results/            raw results per bug, mutant and patch
tests/              small designs with hand-checkable answers; soundness and exactness tests
docs/               write-ups per round, and HANDOFF.md (start there)
```

Large inputs (Ibex checkouts, simulator builds, recordings, about 10 GB) live outside the repo in
`../ext`, or wherever `CHIPCTX_EXT` points. The summary scripts read only `results/`.

## Further reading

- [`docs/HANDOFF.md`](docs/HANDOFF.md): current state, what blocks industrial use, and what's next
- [`docs/round7.md`](docs/round7.md): the native replay core, how it is checked, and its speed
- [`docs/round6.md`](docs/round6.md): real Ibex bugs, compiled replay, structural patches
- [`docs/round5.md`](docs/round5.md): sound, reference-free patch verdicts
- [`docs/round4.md`](docs/round4.md), [`docs/history.md`](docs/history.md): earlier rounds

## License

MIT
