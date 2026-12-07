# Correctness: how exactness is checked

A sound verdict needs an exact engine: REJECTED and CERTIFIED are only as good as replay's agreement
with the simulator. Nothing here is assumed; every claim is checked by exact equality, and each check
has found real bugs (listed below, all fixed and covered by tests).

## The checks

| check | what it compares | where |
|---|---|---|
| **null replay** | every unit re-executed over a recording must reproduce the recording | `tests/test_replay.py`; Ethernet MAC 1,500 edges, Ibex system: 0 differences |
| **golden cross-check** | a bug's true fix is the reference design, so its replay on the bug's recording must equal a real recording of the reference design, every traced signal in the spec's cone, every edge | `chipctx/crosscheck.py`; [`results.md`](results.md) §1, §3 |
| **real-bug cross-check** | a replayed real upstream fix vs the fixed revision's real recording (~2,000 signals) | `experiments/ibex/realbugs_eval.py`: 5/5 exact |
| **re-simulation** | every decided verdict vs a Verilator rebuild and re-run of the patched design | `chipctx/validate.py --resim`, `experiments/eth/eth2_resim.py`, `experiments/ibex/resim_patch.py`: no disagreement |
| **engine differential** | compiled Python and the native VM vs the reference evaluator `Run`, every unit at every edge; whole patched replays identical | `tests/test_compile.py`, `tests/test_native.py`, `tests/diff_compile.py` |
| **determinism** | the same replay under different Python hash seeds | `tests/test_replay.py` |
| **verdict sweeps** | every recorded patch (216 on injected bugs, 13 on real bugs) re-validated after each engine change; any verdict difference is a bug until explained | `experiments/sparse/sweep.py`, `experiments/ibex/past_end.py` |
| **rebuilt recordings** | every signal rebuilt from a partial recording vs the full recording | `experiments/sparse/recon.py`, `tests/test_sparse.py` |

Numbers for the engine differential: compiled Python vs `Run`, 0 mismatches in 12,809 (Ethernet) and
15,936 (Ibex) executions; native VM vs `Run`, 0 mismatches in 20,703 (Ethernet) and 33,120 (Ibex);
whole patched replays native vs Python identical (Ethernet e000: 639,441 changed values; Ibex m108:
164,759); recording store, ~540k random queries, 0 differences.

**Known, explained difference.** Verilator's trace shows some combinational values one edge early,
where the trace contradicts its own inputs (Ethernet e030: 48 values; Ibex m114: 120 values at 20
edges at the start of the run). The registers they feed match at every edge. Don't "fix" the engine to
agree with those.

## Bugs the checks found

**Replay semantics** (golden cross-check, null replay, review):

| bug | found by |
|---|---|
| latches re-executed with the previous state's changes at a clock edge | null replay |
| "early" testbench inputs: any DUT input, not only stimulus; and not its combinational functions | null replay |
| output port bound to an array element (`.state_out(crc_next[n])`): value dropped | golden cross-check (Ethernet CRC) |
| output port bound to a part-select (`.err(st[0])`): 1-bit value written over the whole vector | review of the above |
| whole unpacked-array ports and assignments: element changes did not propagate | golden cross-check (Ibex bus decode error) |
| part-select writes into array elements (`mem[a][8*i +: 8] <= ...`): last byte lane won | golden cross-check (Ibex stack push read back as `0x22`) |
| part-select of a packed variable from an array element: whole variable overwritten | review (multiplier) |
| variables written slice by slice by several clocked processes: last writer won, holds lost | null replay (Ibex fetch FIFO) |
| a hold by one process could override a write by another at the same edge (two RAM ports), in hash order: **nondeterministic** | golden cross-check, run twice |
| a recorded memory word was read from whichever writer came first in hash order, not the latest write: **nondeterministic** | validation under different hash seeds |
| hierarchical references not evaluated (slang's constant evaluator) | null replay |
| replication, arithmetic shifts, division in the fallback evaluator | Ibex validation |
| automatic loop variables tracked as state (two loops share one VCD signal) | null replay |
| system-call detection never fired (`getSubroutineName` does not exist in this pyslang) | Ibex classification |
| wide values printed abbreviated (`3569…e7`) and parsed wrongly | golden cross-check |
| replay silently skipped units it could not re-execute, or used recorded values for statements it could not compute | design review: now ends the exact range |
| values at the initial state (before the first edge) never computed for untraced signals | Ethernet FIFO reset fix |
| a patch inside a function body was not replayed (callers were not re-executed) | Ibex decoder bug |
| a graph cache keyed by path, not content, could validate a candidate against the previous candidate's elaboration; pyslang caches sources by path too | review: candidates are materialized at content-addressed paths |
| a struct-member write into an unpacked-array element replaced the whole element (in `Run`) | compiled-vs-reference differential |
| a slice assignment between packed multidimensional arrays computed offsets in elements, not bits | real bug `62405f931f` cross-check |
| element keys recognised by any bracket in the path, so signals in generate arrays (`gen_cntrs[19].x`) were treated as memory words | real bug cross-check |
| a value queried while it was being computed was memoised as unknown | real bug cross-check |
| `$clog2(0)` returned 1 in compiled Python (it is 0) | native differential |
| `casez`/`casex` items in function bodies not recognised as constants (slang does not fold them there): slow fallback on every edge | native differential (time only) |
| **silent zero**: an unrecorded combinational signal whose writer could not be evaluated fell back to zero (a rule meant only for signals a patch adds) | rebuilding partial recordings |
| **several writers**: a signal written bit by bit by several units (a per-bit CRC, `carry[i+1]` from a generate loop) was rebuilt from its first writer only | rebuilding partial recordings |
| a clocked self-check that only calls `$finish` writes nothing, so it was no unit: replay could not see where a patched run ends | the past-the-end test design (`tests/early`) |
| shared caches (content-addressed patch copies, extended recordings) were written through a fixed temporary name: processes validating byte-identical files at the same time could read a half-written source. Seen once as wrong verdicts in a parallel sweep; files are now written to a private temporary file and renamed | concurrent sweep, reproduced and fixed |

## Rules that follow (also in the HANDOFF's gotchas)

- The Python engine is the specification. A semantic change goes into `dyn.py`/`compile.py` first,
  then `native/engine.cc`/`lower.py`, then the differential tests and a verdict sweep must show zero
  differences.
- `Engine.value` must never guess. Unknown is `x`, and it spreads only to what depends on it.
- Never memoise a query that re-entered itself while being computed.
- Anything written to a shared location goes through `chipctx.publish_file` (atomic).
