# How chipctx works

chipctx works on **one failing simulation**: the design's source, the recording of the run (a VCD:
the value of every recorded signal at every clock edge), and the testbench's own definition of
"correct" (a scoreboard, an assertion, an ISA model). It explains the failure and judges proposed
fixes by **replaying** the recorded run, without rebuilding or re-running the simulator. No golden
(known-good) design or run is needed.

Results are in [`results.md`](results.md); how exactness is checked, and the bugs that checking
found, in [`correctness.md`](correctness.md).

## 1. Units and re-execution

The design and testbench are elaborated with [slang](https://github.com/MikePopoloski/slang) and split
into **units**: each `always` block, continuous assignment, port connection and net initializer
(`chipctx/graph.py`, `chipctx/dyn.py`). Any unit can be re-executed at any clock edge with the recorded
values bound, including the design's own functions (CRC generators, decoders). The semantics are the
simulator's, each rule pinned down by a failing test:

- nonblocking writes land at the end of the block;
- several asynchronous clocks, with flops ticking only on their own edges;
- latches hold while closed;
- testbench inputs that change exactly at an edge are seen by that edge;
- memories are never traced and are reconstructed by scanning back to the last write;
- a re-executed register that stops being written holds its value;
- a clocked process that ends the run (`$finish`, `$stop`, `$fatal`) is a unit too, even if it writes
  nothing (a self-check), so replay sees where a patched run ends.

Units run in three interchangeable engines that must agree exactly: `Run` (the reference evaluator,
walking slang's AST), compiled Python (`chipctx/compile.py`) and the native core's VM
([`native-core.md`](native-core.md)).

## 2. Explaining a failure

Start at the first value the spec says is wrong. Re-execute the unit that wrote it, see which
statements and branches ran, and try counterfactual inputs ("had this input been right, would the
output have been right?") to find the input that carried the error: algebraic deltas, hill-climbing,
values seen elsewhere in the run, inverting testbench memories. Repeat backwards through flops,
memories, latches and clock domains until a unit produces the wrong value from correct inputs: that
is the origin (`Engine.repair`, the **counterfactual tree**). Where no input explains the value, the
**why-slice** (`Engine.why`: executed assignments, taken and potential decisions, backwards over
(signal, cycle)) takes over. `chipctx/explain.py` renders the result, a few hundred tokens instead of
a ~200k-token design.

## 3. Judging a fix: testbench-in-the-loop replay

1. **Testbench in the loop.** The testbench is elaborated with the design. Everything the engine can
   re-execute (loopbacks, monitors, memories, bus fabric, simulator control, the testbench's own
   synthesizable logic) is re-executed. Processes it cannot re-execute are taken from the
   recording: `initial` stimulus, `#delay` clocks, `$urandom`/`$time`/file I/O, DPI, negedge-only
   blocks. They are classified when the graph is built (`graph.py: replay_obstacle`).
2. **Replay is a change set.** Replay runs forward from the initial state (before the first edge, so
   reset logic is replayed too) with the patched units, event-driven: a unit runs again only when a
   value it reads changed. Everything untouched is read from the recording.
3. **A validity horizon.** A recorded process's behaviour is exact only while everything it reads is
   unchanged. Let $P$ be the recorded processes that can affect the spec and $\mathrm{reads}(P)$
   what they read. Replay of a patch is exact for every state $k < H$, where

   $$H = \min\{\,k : \exists x \in \mathrm{reads}(P),\ \hat{x}(k) \neq x(k)\,\}$$

   and $\hat{x}$ is the replayed value. Replay computes $H$ as it goes and stops there. A stimulus
   process that waits on `tx_tready` makes $H$ the first edge where the patch changes `tx_tready`.
   A unit the engine cannot compute exactly ends the exact range too, unless what it fails to
   compute is outside the spec's cone of influence (trace printers, unused RVFI fields).
4. **Specs, not golden runs.** A spec is a function of a trace (`chipctx/spec.py`). It runs on the
   recording to give the **symptom** (signals and expected values for the explanation) and on the
   replayed run to judge a **patch**. Provided:
   - a valid/ready stream scoreboard, with a frame transform (padding, drops) and a **latency
     bound**, so a missing output becomes a concrete symptom (`valid` should be 1 at the deadline);
   - pulse counts for error flags;
   - an ISA model on the replayed RVFI stream (`symptom.IsaSpec`, `chipctx/iss.py`);
   - a golden-run diff, as one spec among others.

   A spec declares what it reads (`observes`). The engine closes that backwards over assignment
   dependences to get the spec's cone of influence (`refresh_relevance`).
5. **Sound, three-way verdicts** (`chipctx/validate.py`), per recorded test (the failing run, other
   seeds, other tests):

   | verdict | meaning | why it is sound |
   |---|---|---|
   | REJECTED | the spec fails at a state before $H$ | replay is exact there, so re-simulation fails the same way |
   | CERTIFIED | the whole run is exact and the spec passes (or the patched design reaches its own `$finish`) | the replayed run *is* the re-simulated run |
   | OPEN | no failure before $H$; undecided after | none: re-simulate (`--resim`) |

   A patch that does not elaborate is INVALID. A patch is CERTIFIED only if every recorded test
   certifies it.

## 4. Any patch: which units to re-execute (`chipctx/structdiff.py`)

The two elaborations (original and patched) are compared. A unit's semantic signature is its source
text, its instance path, and the elaboration context it depends on: the values of the parameters it
reads, the types of the signals it reads and writes, and the source of every function it calls
(transitively). A unit of the patched design whose signature does not occur in the original is
re-executed; every other unit is identical in text and context, so it behaves identically. This is
robust to lines moving, and covers statement edits, new signals and ports, parameter values, generate
conditions, declaration widths, and fixes across several files. A removed unit whose signal is still
read but no longer driven makes the verdict OPEN.

## 5. When the recording ends first

A failing test often stops early (the bug trips a self-check or a trap handler), while the fixed
design would keep running. Replay can continue past the end of the recording when the case file
declares what the testbench does there (`"after_recording": "hold"`). That declaration is checked
against the recording, and verdicts decided past the end name it. See
[`past-the-end.md`](past-the-end.md).

## 6. Partial recordings

Real projects record only part of a run. chipctx needs only state (flops, latches, memories),
inputs and clocks, and rebuilds every combinational signal exactly. See
[`partial-recordings.md`](partial-recordings.md).

## 7. Agent tools

`chipctx/mcp_server.py` serves the explanation (`chipctx_symptom`, `chipctx_explain`, `chipctx_why`),
values of any signal at any edge, recorded or not (`chipctx_value`), and patch verdicts
(`chipctx_validate_patch`) to any MCP client.

## Limits

- Replay cost grows with how far the patched run diverges from the recording, not with design size.
  Refutation is fast (the spec usually fails within a few hundred edges).
- OPEN verdicts need re-simulation. The main remaining cause is reactive stimulus: a testbench process
  that cannot be re-executed reads something the fix changes (the Ethernet testbench waits on
  `tx_tready`). UVM-style benches are the hard case.
- Specs are written per testbench (the Ethernet scoreboard is about 40 lines; the ISA model existed).
  A failure by absence needs a deadline (latency bound) to become a symptom.
- A sound validator cannot reject a patch that no test distinguishes: a CERTIFIED wrong edit is a
  test-adequacy question, not a replay error (every one so far really passes the tests in simulation).
