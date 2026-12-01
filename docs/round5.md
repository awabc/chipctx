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

RESULTS_PLACEHOLDER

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
