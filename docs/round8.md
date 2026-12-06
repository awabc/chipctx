# Round 8: partial recordings

Until now chipctx assumed a near-complete recording: every signal at every clock edge. The
handoff named that as the second blocker for industrial use. Real projects do not dump every signal,
because the files are too big. A common industrial practice is to dump only the **state** (flops,
latches, memories) and the **inputs**, and rebuild everything else afterwards from the design (Verdi
calls this "data expansion"). Round 8 makes that work for chipctx, and checks it the same way as
everything else: every rebuilt value against the full recording, every verdict against the
full-recording verdict.

## 1. What is kept

`chipctx/sparse.py: classify` keeps a recorded signal when any of its names is

- **state**: written by a flop, a latch or a memory write;
- **an input**: not driven by the design (testbench stimulus), or written by a testbench process
  chipctx cannot re-execute (randomized stimulus, DPI);
- **a clock**.

Everything else is driven only by combinational logic (continuous assignments, `always_comb`, port
connections) and is dropped. `strip_vcd` writes the reduced recording.

| design | signals (VCD codes) | kept | full recording | reduced |
|---|---|---|---|---|
| 10G Ethernet MAC (e000, one test) | 1,840 | 1,079 | 1.54 MB | 0.68 MB (44%) |
| Ibex simple system (m108) | 1,660 | 711 | 11.2 MB | 1.63 MB (15%) |

## 2. Rebuilding the rest

`sparse.expand` writes a new recording with every dropped signal back in, so any tool (chipctx
included) can read it. It runs in the native core. The first version (`Engine::settle`, still used for
diagnostics) worked like this:

1. At each recorded state, every combinational signal gets a provisional value in a buffer.
2. The combinational units run on a worklist, reading recorded state and inputs from the recording
   and combinational values from the buffer, until nothing changes.
3. This is done twice: once starting from all zeros, once from all ones. If the design has no real
   combinational cycle, both reach the same values, and those are the values the simulator had. A
   value where the two disagree is written as `x` (unknown), never guessed.
4. A unit that cannot run (a construct the VM lacks and the Python fallback also fails on) leaves its
   outputs unknown. The VM refuses to read an unknown value, so unknowns spread exactly to what depends
   on them and nowhere else.
5. A value that is in neither the buffer nor the recording is state that no recording has. It is
   unknown here, instead of being rebuilt from the whole history in Python (that cost 20 ms a read on
   Ibex and gave no answer).

### 2.1 Event-driven expansion

Running every unit at every state, twice, cost 4 ms a state. The final version works like a simulator:
a unit's outputs can change only if a value it read changed, so at each state only the units that read
a changed value run again. Every value a unit reads is logged (recorded values per unit, buffer values
per target), so this is exact, not a heuristic. A unit that fell back to Python runs every state.

The second start now applies only to units on a loop of observed reads, and it restarts them from the
bitwise complement of the values found. If the answer is unique, it comes back unchanged; otherwise
the values that differ are unknown. Loops at the signal level are common even without any real
combinational cycle (a vector computed bit by bit from its own lower bits, as in a scrambler): 667
of Ethernet's 1,530 units are on one.

Result: about 2 ms a state, twice as fast (Ethernet 10.4 → 5.4 s, Ibex 24.9 → 12.0 s), with the same
output.

### 2.2 Exactness

Every dropped signal at every state, rebuilt value vs the full recording (`experiments/sparse/recon.py`):

| design | values checked | exact | unknown | **wrong** | time |
|---|---|---|---|---|---|
| Ethernet e000 | 1,984,972 | 1,984,972 | 0 | **0** | 5.4 s for 2,168 states |
| Ibex m108 | 11,556,000 | 11,544,000 | 12,000 | **0** | 12.0 s for 6,001 states |

The 12,000 unknown values on Ibex are two signals of the instruction tracer (a debug printer that
formats strings), which nothing checks. Every signal the spec depends on is rebuilt exactly
(8,028,000 values).

### 2.3 Verdicts on rebuilt recordings

`experiments/sparse/sweep.py`: for every injected bug, reduce all of its recordings, rebuild them,
and re-validate every recorded patch on the rebuilt recordings.

| design | recordings | full → reduced | patches | same verdict as on the full recordings |
|---|---|---|---|---|
| Ethernet, 46 bugs × 4 tests | 184 | 265 MB → 122 MB | 149 | **149** |
| Ibex, 39 bugs | 39 | 179 MB → 49 MB | 67 | **67** |

Every verdict is the same: CERTIFIED stays CERTIFIED, REJECTED stays REJECTED, OPEN stays OPEN,
for true fixes, wrong fixes, unpatched designs and the earlier repair search's "fixes". On Ethernet
no rebuilt value at all is unknown. On Ibex 0.4% of rebuilt values are unknown (checked in full on
m108: the tracer's two signals, and signals that no recording has, so nothing can be compared).

The sweep ran with the first version of the expansion (every unit from scratch at every state). The
event-driven version (section 2.1) was then checked against it on all 223 reduced recordings: the
rebuilt recordings are identical, value for value (625 million values).

## 3. Bugs found on the way

Rebuilding a whole design's combinational logic from scratch exercised `Engine.value` (the
Python engine's answer for a signal that was not recorded) far harder than before. It found two
soundness bugs and several gaps:

- **Silent zero (soundness).** For a combinational signal with no recorded value whose writer
  could not be evaluated, `Engine.value` fell back to zero, a rule meant only for signals a patch adds.
  It now applies only to those (`Engine.new_keys`, set by `validate.patch_units`).
- **Several writers (soundness).** A signal written bit by bit by several units (e.g. a CRC built per
  bit, or `carry[i+1]` from a generate loop) was rebuilt from its first writer only. `_compose_comb`
  now runs every writer, with all of its outputs filled once with zeros and once with ones, and takes
  each bit from the writer that owns it.
- **Typedef ranges.** A select on a value whose type is a typedef (e.g. Ibex's `ibex_mubi_t`) was
  "a type without a fixed range" to both compilers and fell back to the slow evaluator. Resolved
  through the canonical type.
- **Whole unpacked-array assignments** (`arr = '{default: 0}`, `arr = arr2d[c]`) are now run by the
  reference evaluator and lowered for the VM. The VM now lowers 2,073 of Ibex's 2,075 units (was
  2,053), and every lowered unit still agrees with the reference evaluator at every edge (33,120
  executions, 0 mismatches; Ethernet 20,703, 0).

## 4. No change to verdicts on full recordings

The engine changes in section 3 touch ordinary validation too. Re-run on the full recordings: all 149
Ethernet and 67 Ibex patch verdicts are unchanged, and so are the 5 real Ibex bugs (verdicts, and 0
mismatches against the fixed revisions' real recordings). It is also faster, because more units run in
the VM: all Ethernet patches 271 → 213 s, all Ibex patches 178 → 137 s, real Ibex fixes certified in
0.6–2.1 s (round 7: 1.3–6.3 s).

## 5. Using it

```sh
python -m chipctx.sparse <case.json> <out_dir> [--expand]   # reduce a case's recordings (rebuild, check)
```

In a case file, `"partial_recordings": true` says the recordings hold only state, inputs and clocks.
The session rebuilds each one once, into `<name>.expanded.vcd` next to it, and uses those.

Tests: `tests/test_sparse.py` reduces and rebuilds every recording of every test design (including a
new mostly-combinational design, `tests/combo/`), requires 0 wrong values, requires identical
verdicts, and validates fixes from a case file that points at a reduced recording.

## 6. Limits and next

- **State must be recorded.** A flop that is not dumped is not rebuilt; values that depend on it are
  unknown. Dumps of selected scopes only (rather than all state) are the next step: rebuild unrecorded
  state by replaying forward from reset, which the replay engine already does for patched designs.
- **Speed.** About 2 ms per recorded state on both designs (Ibex: ~2,500 unit runs a state). A run of
  a million cycles would take about half an hour to rebuild, once. Not profiled further yet. Candidates:
  the loop check on vectors computed bit by bit (it runs per signal, not per bit), and splitting the
  run into time slices on several cores (each slice restarts from all zeros).
- **Formats.** Still VCD only. FSDB needs a converter or a reader.
