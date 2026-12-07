# tests

Small designs with answers you can check by hand, and tests that hold the engine to exact
agreement with simulation and with its own reference evaluator.

```sh
for t in tests/test_*.py; do python3 $t || echo FAIL $t; done
for t in tests/test_*.py; do CHIPCTX_NATIVE=0 python3 $t || echo FAIL $t; done   # pure-Python engine
```

The recordings are committed, so no simulator is needed, except for `test_limits.py`, which
builds its design with Verilator.

## Tests

| test | what it proves |
|---|---|
| `test_replay.py` | Replaying a recording with nothing changed reproduces it exactly. Fixes are CERTIFIED, wrong fixes and unpatched designs REJECTED, and a fix the testbench reacts to is OPEN at the right cycle. Structural patches (parameter, generate, width) are replayed. Replay is deterministic. |
| `test_compile.py` | Units compiled to Python code (`chipctx/compile.py`) agree exactly with the reference evaluator at every clock edge, and whole patched replays are identical with compilation on and off. |
| `test_native.py` | The C++ core agrees exactly with the Python engine: the recording store, every unit at every edge, and whole patched replays and verdicts. Skipped if the core is not built. |
| `test_sparse.py` | Partial recordings: each recording is reduced to state + inputs and rebuilt. Every rebuilt value equals the full recording's (or is marked unknown, never wrong), and patches get the same verdicts on rebuilt recordings. Skipped if the core is not built. |
| `test_past_end.py` | Replay past the end of a recording that a bug cut short: without a declaration fixes are OPEN; with `"after_recording": "hold"` the true fix is CERTIFIED (its run ends where the real fixed run does) and a fix that goes wrong only after the end is REJECTED, on both engines; the replayed true fix equals the real recording of the fixed design. |
| `test_limits.py` | The causal explanation crosses two unrelated clocks, a memory that was never recorded and a latch, 357 cycles back, and stops at the bug line. |
| `test_tiny.py`, `test_fields.py` | Static cone-of-influence slicing (the first, static approach). |

`diff_compile.py <case.json> [edges...]` runs the compiled-vs-reference check on any case.

## Designs

Each folder has the design and testbench (`.sv`), a file list, a case file, recordings of the
failing and the correct design, and the spec (a Python checker).

| folder | what it exercises |
|---|---|
| `handshake/` | a valid/ready stage with a testbench that reacts to the design. `BUG_DATA` corrupts data only, so a fix never changes what the testbench sees; `BUG_READY` breaks the handshake, so a fix does (OPEN) |
| `dualport/` | a memory written by two processes, like a dual-port RAM |
| `limits/` | two unrelated clocks, a 1024-entry memory that is never recorded, a latch |
| `packed2d/` | packed multidimensional arrays: per-entry writes from a generate loop, slice copies, indexed reads |
| `structural/` | fixes that are a parameter value, a generate condition or a declaration width |
| `combo/` | mostly combinational logic: a bit-by-bit ripple-carry adder, a function, a case decoder, a combinational array, two blocks writing one signal, a submodule behind ports. The partial-recording test's main subject |
| `early/` | an accumulator whose bug trips a self-check (`$finish`) at edge 89; the fixed design runs to its normal end at edge 122. Recordings of both are committed |
