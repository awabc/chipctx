# Round 5: reference-free replay with the testbench in the loop

Round 4 explained a failing run and checked patches by replay, but every verdict leaned on a
**golden run**: a recording of the previous good design with the same stimulus. That is exactly
what a real bug usually lacks. Check A also stopped comparing as soon as the testbench's inputs
diverged (often 40 edges after the symptom), so masking "fixes" passed. Round 5 removes both
dependencies.

## The idea

Replay the **whole testbench and design** from the recording, and judge the replayed run with the
testbench's **own spec** (its scoreboard, an assertion, an ISA model), never with a golden run.

1. **Testbench in the loop.** The testbench is elaborated with the design. Everything the engine can
   re-execute (loopbacks, monitors, memories, bus fabric, simulator control, the testbench's own
   synthesizable logic) is re-executed. Processes it cannot re-execute are taken from the
   recording: `initial` stimulus, `#delay` clocks, `$urandom`/`$time`/file I/O, DPI, negedge-only
   blocks. These are classified when the graph is built (`graph.py: replay_obstacle`).
2. **A validity horizon.** A recorded process's behaviour is exact only while everything it reads is
   unchanged. Let $P$ be the recorded processes that can affect the spec and $\mathrm{reads}(P)$
   what they read. Replay of a patch is exact for every state $k < H$, where

   $$H = \min\{\,k : \exists x \in \mathrm{reads}(P),\ \hat{x}(k) \neq x(k)\,\}$$

   and $\hat{x}$ is the replayed value. Replay computes $H$ as it goes and stops there. A stimulus
   process that waits on `tx_tready` makes $H$ the first edge where the patch changes `tx_tready`.
   A unit the engine cannot compute exactly ends the exact range too, unless what it fails to
   compute is outside the spec's cone of influence (trace printers, unused RVFI fields).
3. **Specs, not golden runs.** A spec is a function of a trace (`chipctx/spec.py`). It runs on the
   recording to give the **symptom** (signals and expected values for the localizer) and on the
   replayed run to judge a **patch**. Provided:
   - a valid/ready stream scoreboard, with a frame transform (padding, drops) and a **latency
     bound**, so a missing output becomes a concrete symptom (`valid` should be 1 at the deadline);
   - pulse counts for error flags;
   - the ISA model on the replayed RVFI stream (`symptom.IsaSpec`);
   - the old golden diff, as one spec among others.

   A spec declares what it reads (`observes`). The engine closes that backwards over assignment
   dependences to get the spec's cone of influence.
4. **Sound, three-way verdicts** (`chipctx/validate.py`), per recorded test (the failing run, other
   seeds, other tests):

   | verdict | meaning | why it is sound |
   |---|---|---|
   | REJECTED | the spec fails at a state before $H$ | replay is exact there, so re-simulation fails the same way |
   | CERTIFIED | the whole run is exact and the spec passes (or the patched design reaches its own `$finish`) | the replayed run *is* the re-simulated run |
   | OPEN | no failure before $H$; undecided after | — re-simulate (`--resim`) |

   A patch that does not elaborate is INVALID. A patch is judged from the initial state (before the
   first edge), so fixes to reset logic are replayed too.

## Exactness: what had to be fixed

A sound verdict needs an exact engine. Round 4's evidence was a single null replay on one
testbench. Round 5 tests exactness three ways:
- whole-design **null replay**: every unit re-executed over a recording must reproduce it;
- **golden cross-check**: the true fix of a mutant is the reference design, so replaying it on the
  mutant's recording must reproduce the reference design's real recording, every traced signal in
  the spec's cone, at every edge;
- **determinism**: the same replay under different Python hash seeds (`tests/test_replay.py`).

They found 18 semantic bugs, most of them present since round 4:

| bug | found by |
|---|---|
| latches re-executed with the previous state's changes at a clock edge | limits null replay |
| "early" testbench inputs: any DUT input, not only stimulus; and not its combinational functions | Ethernet v2 null replay, limits null replay |
| output port bound to an array element (`.state_out(crc_next[n])`): value dropped | golden cross-check (Ethernet CRC) |
| output port bound to a part-select (`.err(st[0])`): 1-bit value written over the whole vector | code review of the above |
| whole unpacked-array ports and assignments: element changes did not propagate | Ibex golden cross-check (bus decode error) |
| part-select writes into array elements (`mem[a][8*i +: 8] <= ...`): last byte lane won | Ibex golden cross-check (stack push read back as `0x22`) |
| part-select of a packed variable from an array element: whole variable overwritten | code review (multiplier) |
| variables written slice-by-slice by several clocked processes: last writer won, holds lost | Ibex null replay (fetch FIFO) |
| a hold by one process could override a write by another at the same edge (two RAM ports), in hash order: **nondeterministic** | Ibex golden cross-check, run twice |
| hierarchical references not evaluated (slang's constant evaluator) | Ibex null replay |
| replication, arithmetic shifts, division in the fallback evaluator | Ibex validation |
| automatic loop variables tracked as state (two loops share one VCD signal) | Ibex null replay |
| system-call detection never fired (`getSubroutineName` does not exist in this pyslang) | Ibex classification |
| wide values printed abbreviated (`3569…e7`) and parsed wrongly | Ibex golden cross-check |
| replay silently skipped units it could not re-execute, or used recorded values for statements it could not compute | design review: now ends the exact range |
| a recorded memory word was read from whichever writer process came first in hash order, not the latest write by any of them (two RAM ports): **nondeterministic** | Ibex validation under different hash seeds |
| values at the initial state (before the first edge) were never computed for untraced signals | Ethernet FIFO reset fix |
| a patch inside a function body was not replayed (callers were not re-executed) | Ibex decoder mutant |

Plus a graph-cache bug that could validate a candidate against a previous candidate's elaboration
(cache keyed by path, not content) and pyslang's per-path source caching (candidates are now
materialized at content-addressed paths).

## Benchmarks

**Ethernet v2.** The round-4 Ethernet testbench had a bug: it held each beat valid across two
rising edges, so **the DUT accepted every beat twice** (794 beats for about 360 sent, 23 TX underflows
in the "golden" run). The golden diff could not notice, because the golden run had the same
bug. The first run of the scoreboard spec found it. v2 (`experiments/eth/tb_eth.sv`) fixes the
handshake and adds seeds (`+verilator+seed+N`) and an **error-injection test** (`+errinj=<mask>`
flips a payload bit of selected frames on the XGMII loopback; the MAC must flag a bad FCS and the
RX FIFO must drop the frame). Every one of the 90 mutants is rebuilt and recorded on four tests
(default seed, seeds 2 and 3, injection). The spec (`experiments/eth/spec_eth.py`) is what a
scoreboard checks: frames out equal frames in (zero-padded to 60 bytes), within 400 edges, with no
error flag except one per injected frame.

**Ibex.** The whole simple system (CPU, RAM with the program's ELF image, bus, simulator control) is
replayed. The spec is the ISA model on the replayed RVFI stream. There is no golden run, and none
was possible for patches in round 4.

## Results

| | true fixes | wrong single-token edits | old repair-search "fixes" | ground truth |
|---|---|---|---|---|
| Ethernet v2, 46 mutants x 4 tests | 45 CERTIFIED, 1 OPEN, 0 rejected | 35 REJECTED (median 1.4 s), 3 CERTIFIED, 4 INVALID, 1 OPEN | 8/14 REJECTED | re-simulation agrees with **97/97** decided verdicts; OPEN ones decided |
| Ibex system, 39 mutants, ISA spec | 28 CERTIFIED, 11 OPEN, 0 rejected | 23 REJECTED (median 2.8 s), 1 CERTIFIED, 1 INVALID, 3 OPEN | – | all 23 rejected edits fail in real simulation; the certified one passes |

- **Exactness against real recordings:** replaying the true fix on the mutant's recording reproduces
  the reference design's own recording, every traced signal in the spec's cone, for 45/46 Ethernet
  mutants (97k edges) and 11/11 Ibex ones that have a reference recording. The exception, e030, is
  48 values of one combinational intermediate one edge before its clock ticks: Verilator's trace
  shows the value early, and the register it feeds matches at every edge.
- **Certified wrong edits are real fixes for these tests**, not replay errors: re-simulation passes
  them all. Equivalently good edits exist; whether they are right is a test-adequacy question.
- **OPEN, and why:** Ethernet e006 (the fix changes `tx_tready`, which the stimulus waits on, at
  edge 3); Ibex: 9 recordings end with the buggy program's `$finish` before the fixed program would,
  2 patches change a `generate` condition (not replayed).
- **Localization without a reference** (Ethernet v2, 45 mutants with a symptom): why-slice 40/45 at
  1.7k tokens (geomean), counterfactual tree 24/45 at 4.4k; with a golden diff instead 40/45 at 1.2k
  and 28/45 at 1.8k. Fix-file oracle 6.3k, design 39k. 3 failures by absence (an error flag that
  never rises) give no signal-level symptom.

- **Automatic repair, reference-free** (`experiments/eth/eth2_repair.py`: single-token and
  mux/term edits on the first 12 why-slice lines, at most 120 candidates per mutant, each judged on
  all four tests): 3,392 candidates REJECTED, 78 INVALID, 8 CERTIFIED in 43 mutants. Re-simulation
  confirms all 8 pass all four tests. Only 1 is at the mutated line; 7 change reset or flag logic
  elsewhere (e.g. `if (!(logic_rst))`) and still pass every test. Round 4's overfitting came from a
  weak check (40 edges after the symptom, golden diff); that is gone. What remains is the test
  suite's own adequacy: a sound validator cannot reject a patch that no test distinguishes. Repair
  search is therefore a hypothesis generator, and the agent (or more tests) must choose.

Raw summaries (`experiments/eth/eth2_summary.py`, `experiments/ibex/ibex2_summary.py`):

```
mutants: 90  killed by the spec: 46  survived: 43  build fail: 1
  failing test: {'sim': 42, 'inj': 4}

patch validation (n = 46 killed mutants)
  true           n= 46  CERTIFIED=45  OPEN=1   median 99.0s
      CERTIFIED median 101.2s  max 1020.8s
  wrong          n= 43  CERTIFIED=3  INVALID=4  OPEN=1  REJECTED=35   median 1.4s
      REJECTED  median 1.4s  max 36.4s
      CERTIFIED median 111.5s  max 549.1s
  unpatched      n= 46  REJECTED=46   median 0.6s
      REJECTED  median 0.6s  max 3.7s
  overfit_nonin  n= 14  CERTIFIED=4  REJECTED=10   median 1.4s
      REJECTED  median 1.4s  max 15.8s
      CERTIFIED median 14.6s  max 20.5s
  exactness (true fix replay vs the reference design's own recording, signals in the spec's cone): 45/46 with 0 mismatches over 97516 edges x signals checked; mismatching: [('e030', 48)]
  true-fix OPEN: 1 (horizon edge median 3); reasons: {'the patch changes tb.tx_tready at edge 3': 1}

ground truth by re-simulation (Verilator rebuild + 4 tests), 46 mutants, 99 patches:
  REJECTED/CERTIFIED verdicts that agree with re-simulation: 97/97
  OPEN verdicts decided by re-simulation: 2: e006 true -> pass, e006 wrong -> pass
  re-simulation time: median 78s (build + 4 runs)

localization: tokens until the mutated line is visible (n = 46); hits = reached the line
  checker (no reference)   counterfactual tree  hits 25/46  geomean of hits    4010
  checker (no reference)   why-slice            hits 41/46  geomean of hits    1659
  checker (no reference)   static cone k=2      hits 10/46  geomean of hits    1037
  golden diff              counterfactual tree  hits 29/46  geomean of hits    1713
  golden diff              why-slice            hits 41/46  geomean of hits    1217
  golden diff              static cone k=2      hits 17/46  geomean of hits    1307
  no signal-level checker symptom: ['e005', 'e006', 'e031']
  fix-file oracle geomean: 5565  design: 38952

Ibex mutants validated: 39 (spec = ISA model on replayed RVFI; whole simple system replayed)
  true   n= 39  CERTIFIED=28  OPEN=11
      CERTIFIED median   33.0s  max   44.0s
      OPEN      median   11.4s  max   48.4s
      OPEN reasons: {'the patch changes no executable statement (declarations, por': 2, 'the recording ends with $finish, which the patched design no': 9}
  wrong  n= 28  CERTIFIED=1  INVALID=1  OPEN=3  REJECTED=23
      CERTIFIED median   40.2s  max   40.2s
      INVALID   median    0.4s  max    0.4s
      OPEN      median    5.8s  max   67.7s
      REJECTED  median    2.8s  max   10.3s
      OPEN reasons: {'the recording ends with $finish, which the patched design no': 1, 'replay budget exhausted': 1, 'the patch changes no executable statement (declarations, por': 1}
  exactness vs real recordings of the reference design (random programs): 11/11 with 0 mismatches in the spec's cone, 6341 edges
  true fixes rejected (must be none): []
```

## Limits

- Replay cost grows with how far the patched run diverges from the recording, not with design
  size. Refutation is fast (the spec usually fails within a few hundred edges). Certifying a fix
  that rewrites most of a long run costs minutes in Python. On these small designs that is
  comparable to a Verilator rebuild (47 s for the Ethernet MAC). The case for replay grows with
  build time.
- OPEN verdicts need re-simulation. They are common when the stimulus is reactive (the Ethernet
  testbench waits on `tx_tready`, so a fix that changes TX timing ends the horizon early) or when
  the recording ends before the patched run would (the buggy CPU program finished sooner).
- Patches that only change declarations, parameters or ports are OPEN (not replayed yet).
- Specs are written per testbench (the Ethernet scoreboard is about 40 lines; the ISA model
  existed). A failure by absence needs a deadline (latency bound) to become a localizable symptom.
- Mutants, not real bugs. No agent in the loop yet.
