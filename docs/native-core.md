# The native replay core

Replay engines, in the order they were built: `Run` walks slang's AST through its constant evaluator
(the reference); `chipctx/compile.py` compiles units to Python integer code; the native core
(`native/`, `chipctx/lower.py`, `chipctx/native.py`) runs the replay loop and a VM in C++. All three
must agree exactly ([`correctness.md`](correctness.md)). Build instructions and the file map:
[`native/README.md`](../native/README.md).

## Compiled Python (`chipctx/compile.py`)

Every replayable unit is translated once into a Python function over plain integers (2-state
values, widths and signedness from slang's types), instead of walking the AST through slang's
constant evaluator at every edge. Supported: blocking and nonblocking assignments to whole
variables, packed selects (bit, part, indexed part, struct member, nested), unpacked-array
elements, concatenation targets; if / case / casez / casex / for; block-local variables; calls of
user functions (compile-time-constant calls are evaluated once through slang); `$finish`; the usual
operators with signed variants. Anything else falls back to the reference evaluator (`Run`), per
unit at compile time or per execution at run time (X values, division by zero, out-of-range
selects).

Coverage: 1,742 of 1,744 units of the Ethernet testbench + MAC, 1,992 of 2,076 of the Ibex system.

The replay loop was the other cost: per-edge writer indexing (it was quadratic), integer comparisons,
an integer path for memory words, and persistent memory differences carried without re-comparison.
That took Ethernet replay of a fix that rewrites the RX path from ~60 s to 4 s; Ibex stayed at ~30 s a
certification, dominated by fallbacks to slang's evaluator.

## The C++ core

Certifying a fix cost about 30 seconds of compiled Python on Ibex and on Ethernet. The goal was
"certify a fix on Ibex in well under a second". The native core is that engine. Every verdict is
unchanged, and every number below is measured on the same patches.

## 1. The choice: a C++ core with an interpreter, not generated code

Options considered:

| option | for | against |
|---|---|---|
| **C++17 extension (pybind11), bytecode VM** | no compiler at validation time; the EDA ecosystem (slang, Verilator) is C++, so slang's API or Verilator can be linked later | hand-written VM |
| C++ generated per patch  | fastest inner loop | invoking clang per patch costs seconds, which is the whole budget |
| Verilator for replay  | industrial scale | a build step per patch; forcing recorded values needs `--public-flat-rw`; the horizon logic must be rebuilt on top |
| Rust (PyO3) | memory safety | no toolchain here, and no path to slang/Verilator without a C++ bridge anyway |
| C | none over C++ | weaker containers, same toolchain |

Profiling decided the design. On Ethernet, the replay loop's bookkeeping on string keys dominated.
On Ibex, Python fallbacks to slang's evaluator dominated. So the core must own both the loop and the
unit execution, with integer signal ids throughout.

## 2. What was built

```
native/wave.{h,cc}     the recording: parsed once into 4-state words, queried by (signal, state)
native/engine.{h,cc}   the replay loop (a statement-for-statement port of Engine.replay) and a register VM
native/module.cc       Python bindings (chipctx._native)
chipctx/lower.py       slang AST -> VM program per unit (mirrors chipctx/compile.py)
chipctx/native.py      glue: builds the native engine from a Python Engine, answers its callbacks,
                       exposes the change set as a read-only dict-like view
```

- **Same answers by construction.** For anything the VM does not do (X/Z values, strings,
  constructs outside the IR), and for every question about the design (readers, writers, the spec's
  cone, horizon keys, untraced values), the core calls back into the Python engine, the same methods
  the Python replay uses. The native path can be faster, but its rules are the Python engine's.
- **Lazy lowering.** A unit is lowered the first time replay executes it, so a patch pays only for
  what it touches.
- **The VM.** Arbitrary width (one fast 64-bit word, multi-word beyond), constants pre-placed in the
  frame, short-circuit `&&`/`||`, inlined user functions with `return`, `for` loops with a guard,
  case/casez/casex/inside, compound assignment, `++`/`--`, packed and unpacked selects with affine
  indices, assignment patterns, whole unpacked-array port connections, and the reference
  evaluator's "inexact" marking for writes into multi-dimensional unpacked arrays.
- **Coverage.** Ethernet: all 1,741 units lowered. Ibex: 2,053 of 2,075 (the rest are string
  formatting in the tracer, plus a few constructs without a fixed width), and those run in Python.
- **Off switch.** `CHIPCTX_NATIVE=0` runs the pure-Python engine, which stays the reference. Without a
  C++17 compiler, installation still succeeds and everything runs in Python.

Also changed along the way:
- The parsed recording is cached per file (path, mtime, size). Validating a patch used to re-parse
  the VCD for every candidate; now a copy costs 3 ms.
- The spec reads replayed values as integers directly (`Trace.int`), without building slang values.
- The spec-cone fixpoint (`refresh_relevance`) normalizes keys once instead of on every iteration
  (1.8 s → 0.07 s on Ibex, same result).
- A reference cycle between the C++ engine and its Python callbacks kept every engine alive forever.
  That was a memory leak in a long-running MCP server. The callbacks now hold a weak reference, and
  a test checks that an engine is freed.

## 3. Correctness evidence (see also [`correctness.md`](correctness.md))

The native core is checked against the Python engine at three levels. All checks are exact equality.

| check | scope | result |
|---|---|---|
| recording store vs `chipctx/vcd.py` | ~540k random queries on the Ethernet and Ibex recordings; every signal at every state of the test designs | 0 differences |
| every lowered unit vs the reference evaluator `Run`, on recorded values (written keys, values, inexact keys, `$finish`) | Ethernet e000/e085: 20,703 executions; Ibex m108: 32,832 executions; every unit at every edge of the test designs | 0 mismatches |
| whole patched replays, native vs Python | Ethernet e000: 639,441 changed values; Ibex m108: 164,759 | identical change sets, horizons, finish edges |
| verdicts of every recorded patch | Ethernet 149 patches (46 mutants × true/wrong/unpatched/overfits), Ibex 67 patches (39 mutants) | **0 verdict differences** |
| real Ibex bugs | 5 real fixes and 8 wrong variants; replayed real fixes vs the fixed revision's real recording | same verdicts; exactness still 0 mismatches over 941, 946, 112, 856 and 175 edges |

`tests/test_native.py` runs the first three levels on the test designs (recording store, every unit
at every edge, patched replays and verdicts). All other tests pass with the native core on and off.

The differential checks found two bugs in the existing code:
- `$clog2(0)` returned 1 in the compiled-Python path (it is 0). Fixed.
- `casez`/`casex` items inside function bodies were not recognized as constants, because slang does
  not fold them there. Such units fell back to the slow evaluator on every edge (Ethernet e085: 16 s
  of a 17.8 s replay). Fixed in both compilers. This cost only time, never correctness.

## 4. Speed

Same machine (8-core laptop), same patches, one process per design.

| | compiled Python | native core |
|---|---|---|
| Ibex: replay of a fix, whole program to `$finish` (m108, 327 edges, 165k changed values) | 17.5 s | **0.84 s** |
| Ibex: certify a fix, warm session (m108) | ~30 s | **1.5 s** |
| Ibex: certify a true fix (median over 28, includes loading the design once per bug) | 30.0 s | **2.6 s** |
| Ibex: refute a wrong fix (median over 24) | 5.0 s | **0.8 s** |
| Ethernet: replay one test (e000) | 4.4 s | 0.33 s |
| Ethernet: certify a fix on 4 tests in sequence (median over 45) | 30.7 s | **4.0 s** |
| Ethernet: refute a wrong fix (median over 35) | 1.0 s | 0.37 s |
| Ethernet: slowest certification | 371 s | 11.5 s |
| All 149 Ethernet patches / all 67 Ibex patches | 2,701 s / 1,620 s | 271 s / 178 s (now 213 s / 137 s) |
| Real Ibex fixes (5) | 18–75 s | 1.3–6.3 s (now 1.0–3.5 s, with more units in the VM) |

Where a warm Ibex certification's 1.5 s goes now: replay 0.9 s (native core 0.4 s; Python callbacks
0.5 s, mostly the instruction tracer's string formatting, which the VM does not run), elaborating
the patched design with slang 0.4 s, everything else 0.2 s.

**Against the goal.** Replay of a whole Ibex program is now under a second. End-to-end certification
is 1.5 s warm, not yet "well under a second". The remaining cost is mostly outside replay:
elaborating the patched design and the tracer. Runs of millions of cycles have not been measured.
Both are the next steps (section 5).

## 5. Next

- **Long runs.** Record an Ibex program of 10⁵–10⁶ cycles and measure replay time and memory. The
  change set is stored per state, so memory grows with the number of changed values. Checkpointed
  replay (start near the patch's first effect, the cheap win) becomes worthwhile here.
- **Elaboration.** Re-elaborating the whole design per patch (0.4 s on Ibex) will dominate on larger
  designs. Reuse unchanged files' syntax trees, or elaborate only the changed modules.
- **Strings and system tasks in the VM**, so trace printers stop costing Python time.
- **Untraced values natively.** Rebuilding partial recordings now runs in the core
  ([`partial-recordings.md`](partial-recordings.md)); single queries of unrecorded values during
  replay still go through Python (`Engine.value`).
