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
| Ethernet: certify a fix on 4 tests (median over 45 fixes, tests in sequence) | 102 s | 31 s (13 s wall with tests in parallel) |
| Ethernet: refute a wrong fix | 1–3 s | 0.7 s |
| Ibex: certify a fix (median over 28, program to `$finish`) | 33 s | 30 s |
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

Ibex's own verification compares the core with an ISA model (cosim). chipctx's spec for Ibex is the
same kind of checker (`symptom.IsaSpec`: the ISS against the replayed RVFI stream), so the question is
direct: on bugs from Ibex's real history, with a failing test from that checker, can chipctx localize
the bug and validate the real upstream fix, without a golden run?

**Mining real failing tests** (`experiments/ibex/realbugs.py`). For each of the 61 functional bug fixes
from rounds 1–3, the fix commit and its parent are built with Verilator, and test programs are run on
both: random RV32IMC programs, random programs with machine-mode traps and CSRs (`rand_tlite`, `rand_trap`;
the ISS now models traps, `mret`, `mscratch` / `mepc` / `mcause` / `mtval`, unimplemented-CSR illegal
instructions, access faults and Ibex's split misaligned accesses), the Zcmp programs and the three
hand-written tests. A program that diverges from the ISS on the parent and matches it on the fix is a
real failing test.

| | bugs |
|---|---|
| functional fixes | 61 |
| revisions this harness cannot build (2019 – May 2020 predate `ibex_simple_system`) | 32 |
| buildable | 29 |
| with a real failing test | **5** |

The other 24 are in features that ISA-level programs do not reach: PMP (5), debug mode (5), interrupts,
the icache, ECC, dummy instructions, MISA, RVFI plumbing. Trap programs found 2 bugs that plain programs
missed. (The 2021 simple system does not fault on unmapped addresses, so faulting accesses are
version-dependent, and the trap-lite set avoids them.)

**Results on the 5 real bugs** (`experiments/ibex/realbugs_eval.py`, buggy revision's own elaborated
sources and recording, no golden run):

| real bug | real fix | localization (counterfactual tree) | file with the fix | real upstream fix | replay vs the fixed revision's real recording | wrong variants of the fix |
|---|---|---|---|---|---|---|
| `62405f931f` performance counter bug (2020) | 3 files, 126 lines | **213** tokens of 146k | 1,661 | **CERTIFIED** (25 s) | 0 mismatches, 946 edges × 1,967 signals | 2 CERTIFIED (both pass real re-simulation) |
| `31b2f6c863` retired instruction counters (2021) | 4 files, 65 lines, new ports | **629** of 162k | 647 | **CERTIFIED** (38 s) | 0 mismatches, 941 × 2,091 | 1 REJECTED (fails), 1 CERTIFIED (passes) |
| `b7d62a2438` speculative minstret (2026) | 1 line | **754** of 201k | 2,650 | **CERTIFIED** (19 s) | 0 mismatches, 175 × 1,822 | REJECTED |
| `6418433401` minstret after write (2026) | 2 lines | **1,416** of 201k | 11,716 | **CERTIFIED** (20 s) | 0 mismatches, 112 × 1,822 | REJECTED |
| `aad1b84728` Zcmp handshake (2025) | 2 lines | **3,471** of 200k | 8,961 | OPEN: no failure in 855 of 857 edges; the buggy recording ends with `$finish` first | 0 mismatches, 856 × 1,770 | 1 INVALID, 1 REJECTED |

- **Every real fix's replay reproduces the fixed revision's real recording exactly**, including the
  two multi-file fixes that add ports and restructure counters. This is the strongest exactness
  evidence so far: real RTL, real fixes, real recordings, about 2,000 signals at every edge.
- **The counterfactual tree reaches the real fix's lines in all 5**, in 213–3,471 tokens: 1.0–13×
  smaller than the file that contains the fix, and 60–690× smaller than the design.
- Every CERTIFIED or REJECTED verdict checked against a real rebuild and re-simulation agreed.

Finding these three cases cost three more engine bugs, each confirmed and fixed: a slice assignment
between packed multidimensional arrays computed offsets in elements, not bits (in the compiler);
element keys were recognised by any bracket in the path, so signals inside generate arrays
(`gen_cntrs[19].x`) were treated as memory words (including in the relevance analysis); and a value
queried while it was being computed was memoised as unknown. All have regression tests.

## What is still not shown

- Real bugs: 5. The miner's reach is bounded by the test stimulus (ISA-level programs) and the build
  harness (2020 onwards). PMP, debug and interrupt bugs need directed stimulus and other configurations.
- No agent in the loop yet.

