# Round 6: compiled replay, any patch, real bugs

Round 5 made patch verdicts sound and reference-free, with three limits: certification cost about a
minute of Python, patches that only touch declarations, parameters or generate conditions were
OPEN, and the evidence was mutants. Round 6 removes each.

## 1. Compiled replay (`chipctx/compile.py`)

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

**Correctness is checked, not assumed** (`tests/test_compile.py`, `tests/diff_compile.py`):
- every compiled unit against the reference on recorded values: 0 mismatches in 12,809
  (Ethernet) and 15,936 (Ibex) executions; every unit at every edge of the test designs;
- whole patched replays with compilation on and off produce the identical change set
  (Ethernet e000: 639,441 values; Ibex m023: 146,515), under different hash seeds.

The differential check also found a bug in the reference evaluator: a struct-member write into an
unpacked-array element (`pending_dside_accesses_d[i].valid = 1'b1`) replaced the whole element.

The replay loop was the other cost: per-edge writer indexing (it was quadratic), integer
comparisons, an integer path for memory words, a memo whose "missing" marker compared equal to a
zero ConstantValue, and persistent memory differences carried without re-comparison.

| | before (round 5) | now |
|---|---|---|
| Ethernet: replay one test of a fix that rewrites the RX path (2,167 edges) | ~60 s | 4 s |
| Ethernet: certify a fix on 4 tests | 105 s | 21 s (13 s wall with tests in parallel) |
| Ethernet: refute a wrong fix | 1–3 s | 0.7 s |
| Ibex: certify a fix (program to `$finish`) | 33–40 s | 19–21 s |
| Verilator rebuild + 4 runs (median) | 78 s | 78 s |

## 2. Any patch (`chipctx/structdiff.py`)

Which units must replay re-execute? Round 5 mapped changed source lines to statements, so a patch
that changed only a parameter, a generate condition or a declaration replayed nothing (OPEN). Round 6
compares the two elaborations. A unit's semantic signature is its source text, its instance path,
and the elaboration context it depends on: the values of the parameters it reads, the types of the
signals it reads and writes, and the source of every function it calls (transitively). A unit of
the patched design whose signature does not occur in the original is re-executed. Every other unit
is identical in text and context, so it behaves identically. This is robust to lines moving. A
removed unit whose signal is still read but no longer driven makes the verdict OPEN.

`tests/structural`: a parameter fix, a generate-condition fix and a declaration-width fix are each
CERTIFIED, and wrong variants REJECTED. The wrong generate edit is recognised as semantically
identical to the buggy design, so the recording itself is judged. On Ibex the generate-condition and
function-body mutants that were OPEN now replay to the end of their recordings. The real m114 fix
replays with every register equal to the real recording of the fixed design. 120 combinational values
at 20 edges differ from Verilator's trace, where that trace contradicts its own inputs (the same
artifact as e030 in round 5).

## 3. Real bugs, judged by the checker Ibex itself uses

REAL_BUGS_PLACEHOLDER
