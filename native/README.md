# native: the C++ replay core

A C++17 extension (`chipctx._native`, built with pybind11) that runs replay about 10× faster than
the Python engine and gives exactly the same answers. Design and measurements:
[`docs/native-core.md`](../docs/native-core.md).

## Building

`pip install -e .` builds it when a C++17 compiler is available. After editing these files:

```sh
python3 setup.py build_ext --inplace
```

Without a compiler, installation still succeeds and everything runs in Python. `CHIPCTX_NATIVE=0`
forces the Python engine at run time.

## Files

| file | what |
|---|---|
| `val.h` | 4-state values of any width (one fast 64-bit word, several words beyond) |
| `wave.{h,cc}` | the recording, parsed once into packed 4-state words and queried by (signal, cycle) |
| `engine.{h,cc}` | the replay loop (a statement-for-statement port of `Engine.replay` in `chipctx/dyn.py`, including `full_from` for replay past the end of a recording), a register VM that runs units, and the settle loop that rebuilds partial recordings |
| `module.cc` | the Python bindings |

The VM's programs come from [`chipctx/lower.py`](../chipctx/lower.py), which lowers each unit's
slang AST the first time replay needs it. Glue on the Python side is
[`chipctx/native.py`](../chipctx/native.py).

## How it stays exact

The core never decides anything the Python engine would decide differently:

- Questions about the design (who reads or writes a signal, the spec's cone, the horizon) are
  callbacks into the Python engine.
- Anything the VM does not handle (X/Z values, strings, a construct `lower.py` cannot lower) runs
  through the Python reference evaluator, `Run`.
- [`tests/test_native.py`](../tests/test_native.py) checks the recording store, every lowered
  unit at every clock edge, and whole patched replays against the Python engine, all by exact
  equality. On the evaluation designs: 0 differences over ~540k recording queries and ~54k unit
  executions, and 0 verdict differences over 216 patches.

## Rebuilding partial recordings (`Engine::settle`, `Engine::expand`)

For a recording that holds only state, inputs and clocks (see `chipctx/sparse.py`), `expand` rebuilds
every combinational signal at every cycle. Like a simulator, it is event-driven: at each cycle only
the units that read a changed value run again, on a worklist, until nothing changes. Every read is
logged, so this is exact. Units on a loop run a second time from the complement of what was found;
values that come out different are unknown (`x`), as are values a unit could not compute. A unit
that reads an unknown value fails instead of guessing, so unknowns spread only to what depends on
them. About 2 ms per cycle on Ibex and Ethernet. (`settle` is the from-scratch version of one
cycle, kept for diagnostics.)
