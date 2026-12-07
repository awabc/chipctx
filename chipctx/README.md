# chipctx: the library

How chipctx works, what it needs, and where each part lives. The [top-level README](../README.md)
says what it is for; [`docs/`](../docs) has the full write-ups and measurements, by topic.

## The idea

A simulator records a **waveform** (VCD): the value of every signal at every clock edge. chipctx
elaborates the design with [slang](https://github.com/MikePopoloski/slang) and splits it into
**units**: each `always` block, continuous assignment and port connection. Any unit can be
re-executed at any cycle on the recorded values. Two things are built on that:

- **Explaining a failure** (`explain.py`, `dyn.py`). Start at the first value the spec says is
  wrong. Re-execute the unit that wrote it, see which statements and branches actually ran, and try
  counterfactual inputs ("had this input been right, would the output have been right?") to find
  the input that carried the error. Repeat backwards through flops, memories, latches and clock
  domains until a unit produces the wrong value from correct inputs: that is the origin.
- **Judging a fix** (`validate.py`, `dyn.py: Engine.replay`). Replay the recording forward with
  the patched units. Only what the change touches is re-executed; everything else comes from the
  recording. The testbench is part of the replay (testbench in the loop), and the spec (the
  testbench's own checker) is applied to the replayed run.

### Verdicts

| verdict | when | guarantee |
|---|---|---|
| **REJECTED** | the spec fails on the replayed run before the horizon | a real re-simulation fails too |
| **CERTIFIED** | the spec passes on every recorded test, and replay stayed exact to the end | a real re-simulation passes too |
| **OPEN** | replay stops being exact at the **horizon** before anything failed | none; re-simulate (`--resim`) to decide |

Some testbench code cannot be re-executed: randomized stimulus, DPI calls, file I/O. It stays
recorded. Replay is exact as long as the patch does not change a value that such code reads; the
first edge where it does is the horizon. Verdicts are sound by construction: REJECTED and
CERTIFIED are only given where replay is exact.

Any patch can be judged: statement edits, new signals, ports and continuous assignments,
parameter and generate changes, and fixes across several files (`structdiff.py` works out which
units behave differently).

### Partial recordings

Industrial runs rarely record every signal. chipctx needs only **state** (flops, latches,
memories), **inputs** (what the design does not drive) and **clocks**. Everything driven only by
combinational logic is rebuilt (`sparse.py`):

```sh
python -m chipctx.sparse <case.json> <out_dir> [--expand]   # reduce a case's recordings (and rebuild + check)
```

To use a partial recording directly, set `"partial_recordings": true` in the case file.

`sparse.expand` rebuilds the dropped signals cycle by cycle in the native core, event-driven like a
simulator: the combinational units run on the recorded values until nothing changes. A value that
is not uniquely determined, or that a unit cannot compute, is written as `x` (unknown), never
guessed. On Ibex the reduced recording is 1.6 MB instead of 11.2 MB, every rebuilt value matches the
full recording, and all 216 recorded patches get the same verdict (`experiments/sparse/`,
[`docs/partial-recordings.md`](../docs/partial-recordings.md)).

### Tests that end early

A failing test often stops early (the bug trips a self-check), while the fixed design would run on.
With `"after_recording": "hold"` in the case file (after the recording, clocks keep their period and
other inputs keep their values: true for a CPU running a program from memory), replay continues past
the end of the recording to the patched run's own end (`extend.py`). The declaration is checked
against the recording (regular clocks, inputs constant over the second half), and verdicts decided
past the end say what they assume. Without it, such a fix stays OPEN.
[`docs/past-the-end.md`](../docs/past-the-end.md)

## Using it

### The case file

A JSON file; relative paths resolve against it. Example:
[`tests/handshake/case_data.json`](../tests/handshake/case_data.json).

| field | meaning |
|---|---|
| `filelist`, `top` | design sources (a `.f` file) and the top to elaborate. Use the testbench as top for testbench-in-the-loop replay |
| `dut` | the design instance under the top (default: the top) |
| `failing_vcd` | the recording of the failing run |
| `checker` | `spec.py:function[:arg=value,...]`: builds the spec (see `spec.py`); its first failure is the symptom |
| `golden_vcd` | instead of (or as well as) a checker: a known-good recording; the spec becomes "outputs match it" |
| `tests` | `[{"name", "vcd"}]`: more recordings; a fix must pass all of them |
| `defines`, `incdirs`, `params` | elaboration options |
| `partial_recordings` | `true` when the recordings hold only state, inputs and clocks: chipctx rebuilds the rest once, into `<name>.expanded.vcd` next to each recording |
| `after_recording` | `"hold"`: after the recording ends, the testbench's clocks keep their period and its other inputs keep their values; replay may continue past the end (checked against the recording) |
| `extend_edges` | how many clock edges replay may continue past the end (default `max(4 × recorded edges, 2000)`) |
| `resim` | optional commands to rebuild and re-run, for deciding OPEN verdicts |
| `vcd_prefix` | VCD scope of the top when it is not the testbench (default `tb.dut`) |

### Command line

```sh
python -m chipctx.validate <case.json> <patched_file.sv> [--resim]    # verdict as JSON
python -m chipctx.sparse   <case.json> <out_dir>                       # partial recordings
```

Explanations are served through the agent tools below (`chipctx_explain`, `chipctx_why`).

### Agent tools (MCP)

```sh
claude mcp add chipctx -- python3 -m chipctx.mcp_server
```

| tool | what it does |
|---|---|
| `chipctx_symptom` | what failed first, according to the spec, with the expected values |
| `chipctx_explain` | the causal explanation of that failure |
| `chipctx_why` | one causal step: the statement that produced a value, its inputs, and which input change would fix it |
| `chipctx_value` | a signal's value at a clock edge, including signals that were never recorded |
| `chipctx_validate_patch` | REJECTED / CERTIFIED / OPEN for a patched source file |

### Environment

- `CHIPCTX_NATIVE=0` runs the pure-Python engine (the reference) instead of the native core.
- `CHIPCTX_EXT` points the experiments at the large external inputs (default `../ext`).

## Modules

| module | role |
|---|---|
| `session.py` | case file → design, recordings, spec, configured engine |
| `graph.py` | slang elaboration → units and their dependencies |
| `dyn.py` | the engine: re-execution (`Run`, the reference evaluator), values of unrecorded signals, causal steps, forward replay |
| `compile.py` | units compiled to Python integer code (checked against `Run`) |
| `lower.py` | units lowered to programs for the native core's VM (checked against `Run`) |
| `native.py` | runs replay in the native core and answers its questions from the Python engine |
| `validate.py` | patch verdicts by replay, and by re-simulation for ground truth |
| `structdiff.py` | which units a structural patch (parameters, generates, declarations) changes |
| `explain.py` | the causal explanation, sized for an agent |
| `spec.py` | checkers over recorded or replayed runs (scoreboards, golden comparisons, ...) |
| `iss.py`, `symptom.py` | a small RISC-V instruction-set model, used as the Ibex spec |
| `sparse.py` | partial recordings: what to keep, and rebuilding the rest |
| `extend.py` | replay past the end of a recording: check the declaration, extend the clocks |
| `vcd.py` | multi-clock VCD reader (the native core has its own, checked against this one) |
| `mcp_server.py` | the agent tools |
| `slice.py`, `fold.py`, `reference.py`, `simtarget.py` | static cone slicing, source folding, golden-run comparison, Verilator build introspection (the first, static approach) |
| `repair_search.py`, `edits.py`, `patchcheck.py`, `crosscheck.py` | repair search, single-token edits (mutants), evaluation helpers |
| `targets/` | per-design settings (Ibex) |
