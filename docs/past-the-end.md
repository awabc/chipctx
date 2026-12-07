# Replaying past the end of the recording

## The problem

A failing test often stops early. The bug trips a self-check, a trap handler or an error limit, and
the simulation ends. The fixed design would keep running, but the recording has nothing after the
end, so replay could not tell how the fixed run ends. That verdict used to be OPEN ("the recording ends
with `$finish`, which the patched design no longer executes there").

This was the main source of OPEN verdicts on Ibex. All 11 true-fix OPENs among the 39 injected bugs,
the one OPEN real upstream fix (`aad1b84728`, the Zcmp handshake) and one wrong-fix OPEN were this
case: the buggy program crashed or finished sooner than the fixed one would.

## The idea

Past the end, replay needs only what comes from outside the design: the clocks, and the inputs that
no replayable process drives. Everything else, design and testbench, is re-executed anyway. So if the
testbench's behaviour after the end is known, replay can go on.

The case file declares it:

```json
"after_recording": "hold"
```

It means that after the recording, the testbench's clocks keep their period and its other inputs
keep their values. This holds for a CPU running a program from memory after reset, and for any closed
system whose stimulus is done. It does not hold for a bench that keeps sending traffic.

## What chipctx does (`chipctx/extend.py`)

1. **Checks the declaration against the recording.** Every clock must toggle with a fixed high and low
   time over its last 16 changes. Every outside input (a recorded signal that a replayable unit reads
   and that only non-replayable processes drive, or nothing does) must be constant over the second half
   of the run. If either check fails, the verdict stays OPEN and says why.
2. **Writes an extended recording**: the original file, then each clock continued with its own pattern
   for `max(4 × edges, 2000)` more rising edges (`"extend_edges"` overrides). Every other signal keeps
   its last value in the file. Extended recordings are cached per source file, written atomically.
3. **Replays with every replayable unit forced to run past the original end** (`Engine.full_from`,
   in both the Python engine and the native core). Before the end, replay is the usual change set
   against the recording. After it, nothing is read from the extension except clocks and held inputs,
   so the held values of design signals in the file are never used.
4. **Judges as usual.** The run ends where the patched design runs `$finish`. A spec failure is
   REJECTED; a clean finish is CERTIFIED; a run that has not finished by the end of the extension, or
   any other horizon, stays OPEN. Verdicts decided past the end carry
   `assumes: "after edge N (the end of the recording) the testbench's clocks keep their period and its
   other inputs keep their values"`.

Without the declaration nothing changes: the verdict stays OPEN, as before.

A related fix: a clocked block whose only action is to end the run (`if (acc > LIMIT) $finish;`, a
typical self-check) used to produce no unit, because it writes nothing. Replay could not see where
such a run ended. It is now a unit (`graph.py`), so a patch that changes whether a self-check fires is
replayed.

## Results

**Ibex, 39 injected bugs** (`experiments/ibex/past_end.py`, every recorded patch re-validated with
`"after_recording": "hold"`):

| | before | with replay past the end |
|---|---|---|
| true fixes (39) | 28 CERTIFIED, 11 OPEN | **39 CERTIFIED** |
| wrong fixes (28) | 24 REJECTED, 1 CERTIFIED, 1 INVALID, 2 OPEN | 25 REJECTED, 1 CERTIFIED, 1 INVALID, 1 OPEN |
| decided verdicts that changed | | **0** |

- 12 of the 13 OPEN verdicts are decided, in 2.3–13.1 s each (median 6.9 s, three runs in parallel).
- The fixed runs go on for up to 532 edges past the end (m154: the buggy recording ends at edge 102,
  the fixed program finishes at edge 634).
- **Exactness.** A true fix is the reference design, so its replay, including the part past the end,
  must equal a real recording of the reference design running the same program. All 11 newly
  certified true fixes match it exactly, at every edge and every traced signal in the spec's cone
  (1,815 signals), except m114's 120 values at the start of the run: Verilator's trace shows those
  combinational values early, as it does on the full recording ([`correctness.md`](correctness.md)).
- **m021's wrong fix** is REJECTED past the end at instruction 39 (`x15 = 0x270000`, the ISA model says
  `0x138000`). Rebuilding the patched design with Verilator and re-running it fails at the same
  instruction with the same values (`experiments/ibex/resim_patch.py`, `results/ibex2/past_end_resim.jsonl`);
  the true fix passes.
- The one OPEN left, m108's wrong fix, is a different case: its recording hit the simulation's cycle
  limit (6,000 edges) without finishing, and replay ran out of budget.

**5 real Ibex bugs** (`experiments/ibex/realbugs_past_end.py`): the Zcmp handshake fix (`aad1b84728`),
OPEN before, is **CERTIFIED** in 3.5 s. Its replay, through 2 edges past the end of the buggy
recording to the fixed program's `$finish`, matches the fixed revision's real recording: 0 mismatches
over 858 edges × 1,770 signals. The other 4 real fixes and all 8 wrong variants keep their verdicts,
and their exactness is unchanged (0 mismatches).

**Test** (`tests/test_past_end.py`, design `tests/early/`): an accumulator whose bug trips a
self-check that ends the run at edge 89, while the fixed design runs to edge 122. Without the
declaration both fixes are OPEN; with it, the true fix is CERTIFIED (its run ends at edge 122, as the
real fixed run does) and a fix that goes wrong only after edge 100 is REJECTED, on both engines. The
replayed true fix equals the real recording of the fixed design. An irregular clock is refused.

## Limits

- The declaration is the user's. chipctx checks that the recording is consistent with it (regular
  clocks, inputs settled), not that the testbench really behaves that way after the end. A bench that
  would have sent more stimulus later is outside it; that is why it must be declared, and why verdicts
  say they assume it.
- Only "hold" is supported. Benches that keep driving inputs (traffic generators, reactive drivers)
  need a model of the driver, which is the open UVM-style problem.
- Reset is just another input here: if it is still asserted in the second half of the run, the check
  refuses.
