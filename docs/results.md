# Results

Every number here comes from the JSON under `results/` and the scripts in `experiments/`
([`experiments/README.md`](../experiments/README.md)). Method: [`how-it-works.md`](how-it-works.md).
Exactness evidence: [`correctness.md`](correctness.md).

## Benchmarks

- **Ibex**, a real RISC-V core: the whole simple system (CPU, RAM with the program's ELF image, bus,
  simulator control) is replayed. The spec is an ISA model on the replayed RVFI stream, the same kind
  of checker Ibex's own verification uses (cosim). No golden run.
- **10G Ethernet MAC**, two clocks: testbench `experiments/eth/tb_eth.sv` with seeds
  (`+verilator+seed+N`) and an error-injection test (`+errinj=<mask>` flips a payload bit of selected
  frames on the XGMII loopback; the MAC must flag a bad FCS and the RX FIFO must drop the frame). Every
  bug is recorded on four tests (default seed, seeds 2 and 3, injection). The spec
  (`experiments/eth/spec_eth.py`) is what a scoreboard checks: frames out equal frames in (zero-padded
  to 60 bytes), within 400 edges, with no error flag except one per injected frame.
- **Injected bugs**: single-token mutants, kept when the spec catches them. Each gets its true fix
  (the original line) and a plausible wrong fix (a different single-token edit).
- **Real bugs**: bug fixes from Ibex's git history with a real failing test (section 3).

## 1. Patch verdicts on injected bugs

| | true fixes | wrong fixes | ground truth |
|---|---|---|---|
| Ethernet, 46 bugs × 4 tests | 45 CERTIFIED, 1 OPEN, 0 rejected | 35 REJECTED (median 0.4 s), 3 CERTIFIED, 4 INVALID, 1 OPEN; unpatched designs 46/46 REJECTED | re-simulation agrees with **97/97** decided verdicts; the 2 OPEN ones pass |
| Ibex, 39 bugs, ISA spec | **39 CERTIFIED** (11 of them past the end of the recording) | 25 REJECTED (median 0.8 s), 1 CERTIFIED, 1 INVALID, 1 OPEN | the 23 rejected edits checked in real simulation fail, and so does m021's (rejected past the end, same instruction and values); the certified one passes |

- No true fix has ever been rejected.
- **Certified wrong edits are real fixes for these tests**, not replay errors: re-simulation passes
  them all. Whether they are right is a test-adequacy question.
- **OPEN, and why.** Ethernet e006: the fix changes `tx_tready`, which the stimulus waits on, at edge 3
  (reactive stimulus). Ibex m108's wrong fix: the recording hit the cycle limit without finishing and
  replay ran out of budget. Before replay past the end ([`past-the-end.md`](past-the-end.md)), 11 Ibex
  true fixes and 1 wrong fix were OPEN because the buggy program's recording ended first.
- **Exactness against real recordings:** a true fix is the reference design, so replaying it on the
  bug's recording must reproduce the reference design's own recording. It does, for every traced signal
  in the spec's cone at every edge, for 45/46 Ethernet bugs (97k edges) and 38/39 Ibex bugs (all 39
  have a reference recording; the 11 replayed past the end included). The exceptions (e030: 48 values,
  m114: 120 values) are combinational values that Verilator's trace shows one edge early; the
  registers they feed match at every edge.

Raw summaries (`experiments/eth/eth2_summary.py`, `experiments/ibex/ibex2_summary.py`,
`experiments/ibex/past_end.py summary`), Ethernet:

```
patch validation (n = 46 killed mutants)
  true           n= 46  CERTIFIED=45  OPEN=1
  wrong          n= 43  CERTIFIED=3  INVALID=4  OPEN=1  REJECTED=35
  unpatched      n= 46  REJECTED=46
  overfit_nonin  n= 14  CERTIFIED=4  REJECTED=10
  exactness (true fix replay vs the reference design's own recording, signals in the spec's cone): 45/46 with 0 mismatches over 97516 edges x signals checked; mismatching: [('e030', 48)]
  true-fix OPEN: 1 (horizon edge median 3); reasons: {'the patch changes tb.tx_tready at edge 3': 1}

ground truth by re-simulation (Verilator rebuild + 4 tests), 46 mutants, 99 patches:
  REJECTED/CERTIFIED verdicts that agree with re-simulation: 97/97
  OPEN verdicts decided by re-simulation: 2: e006 true -> pass, e006 wrong -> pass
  re-simulation time: median 78s (build + 4 runs)
```

(`overfit_nonin` are the "fixes" an earlier golden-run-based repair search found; section 5.)

## 2. Explaining failures: tokens until the bug line is visible

**Injected bugs** (misses charged the whole design):

| design | bugs | counterfactual tree | why-slice | static cone | file with the bug |
|---|---|---|---|---|---|
| Ethernet (39k tokens), spec only | 46 | 25/46, geomean 4.0k | **41/46, 1.7k** | 10/46 (k=2) | 5.6k |
| Ethernet, with a golden diff | 46 | 29/46, 1.7k | 41/46, 1.2k | 17/46 | 5.6k |
| Ibex (199k), golden diff | 37 | 19/37 | 29/37, 24.6k | 37/37, 47k | 7.7k |

- On Ibex, tree up to 2k tokens then why-slice: 37/37, geomean 11.8k, 4× better than the static cone.
- 3 Ethernet failures by absence (an error flag that never rises) give no signal-level symptom.

**Real Ibex bugs** (section 3): the counterfactual tree reaches the real fix's lines in all 5, in
**213–3,471 tokens** of 146k–201k: 1.0–13× smaller than the file that contains the fix, and 60–690×
smaller than the design. On the 3 first real bugs studied (golden-run explanation): Zcmp handshake 2.3k
tokens (static cone 46–54k, fix file 9.0k), minstret stall 0.7k (57–65k, 2.7k), minstret write 1.3k
(91k, 11.7k).

## 3. Real Ibex bugs

**Mining** (`experiments/ibex/realbugs.py`). For each of the 61 functional bug fixes in Ibex's history,
the fix commit and its parent are built with Verilator, and test programs are run on both: random
RV32IMC programs, random programs with machine-mode traps and CSRs (`rand_tlite`, `rand_trap`; the ISS
models traps, `mret`, `mscratch`/`mepc`/`mcause`/`mtval`, unimplemented-CSR illegal instructions,
access faults and Ibex's split misaligned accesses), the Zcmp programs and three hand-written tests. A
program that diverges from the ISS on the parent and matches it on the fix is a real failing test.

| | bugs |
|---|---|
| functional fixes | 61 |
| revisions this harness cannot build (2019 – May 2020 predate `ibex_simple_system`) | 32 |
| buildable | 29 |
| with a real failing test | **5** |

The other 24 are in features that ISA-level programs do not reach: PMP (5), debug mode (5), interrupts,
the icache, ECC, dummy instructions, MISA, RVFI plumbing.

**Results** (`experiments/ibex/realbugs_eval.py`, `realbugs_past_end.py`; the buggy revision's own
elaborated sources and recording, no golden run):

| real bug | real fix | explanation (counterfactual tree) | file with the fix | real upstream fix | replay vs the fixed revision's real recording | wrong variants of the fix |
|---|---|---|---|---|---|---|
| `62405f931f` performance counter bug (2020) | 3 files, 126 lines | **213** tokens of 146k | 1,661 | **CERTIFIED** (1.0 s) | 0 mismatches, 946 edges × 1,967 signals | 2 CERTIFIED (both pass real re-simulation) |
| `31b2f6c863` retired instruction counters (2021) | 4 files, 65 lines, new ports | **629** of 162k | 647 | **CERTIFIED** (3.5 s) | 0 mismatches, 941 × 2,091 | 1 REJECTED (fails), 1 CERTIFIED (passes) |
| `b7d62a2438` speculative minstret (2026) | 1 line | **754** of 201k | 2,650 | **CERTIFIED** (1.1 s) | 0 mismatches, 175 × 1,822 | REJECTED |
| `6418433401` minstret after write (2026) | 2 lines | **1,416** of 201k | 11,716 | **CERTIFIED** (1.0 s) | 0 mismatches, 112 × 1,822 | REJECTED |
| `aad1b84728` Zcmp handshake (2025) | 2 lines | **3,471** of 200k | 8,961 | **CERTIFIED** (3.5 s), past the end of the buggy recording | 0 mismatches, 858 × 1,770 | 1 INVALID, 1 REJECTED |

- **Every real fix's replay reproduces the fixed revision's real recording exactly**, including the
  two multi-file fixes that add ports and restructure counters: real RTL, real fixes, real recordings,
  about 2,000 signals at every edge.
- Every CERTIFIED or REJECTED verdict checked against a real rebuild and re-simulation agreed.

## 4. Speed

Same 8-core laptop, same patches.

| | compiled Python | native core |
|---|---|---|
| Ibex: replay of a fix, whole program to `$finish` (m108, 327 edges, 165k changed values) | 17.5 s | **0.84 s** |
| Ibex: certify a true fix (median over 28, includes loading the design once per bug) | 30.0 s | **2.6 s** |
| Ibex: refute a wrong fix (median over 24) | 5.0 s | **0.8 s** |
| Ethernet: certify a fix on 4 tests in sequence (median over 45) | 30.7 s | **4.0 s** |
| Ethernet: refute a wrong fix (median over 35) | 1.0 s | 0.37 s |
| All 149 Ethernet patches / all 67 Ibex patches, one process each | 2,701 s / 1,620 s | 213 s / 137 s |
| Real Ibex fixes (5) | 18–75 s | 1.0–3.5 s |
| Verilator rebuild + 4 runs (median), for comparison | 78 s | 78 s |

The first, AST-walking engine took ~60 s to replay one Ethernet test of a fix that rewrites the RX path
(compiled Python: 4 s; native: 0.33 s). Where a warm Ibex certification's time goes, and what is left:
[`native-core.md`](native-core.md).

## 5. Automatic repair search

`chipctx/repair_search.py` tries small edits on the explanation's statements in causal order, each
judged by replay.

- **With a golden run and a weak check** (comparison stopped 40 edges after the symptom), on 56
  Ethernet bugs: single-token edits found a validated fix for 11/56, all at the bug line (partly
  circular: they can undo a mutation); non-inverse edits (mux arm, add a term) for 24/56, only 4 at the
  bug line. The other 20 **overfit**: they masked the symptom (e.g. `& ~rx_error_bad_fcs_int` on an
  error output) because the stimulus never exercised what they break.
- **With the reference-free spec on all four tests** (`experiments/eth/eth2_repair.py`: single-token
  and mux/term edits on the first 12 why-slice lines, at most 120 candidates per bug): 3,392 candidates
  REJECTED, 78 INVALID, 8 CERTIFIED in 43 bugs. Re-simulation confirms all 8 pass all four tests. Only 1
  is at the bug line; 7 change reset or flag logic elsewhere (e.g. `if (!(logic_rst))`) and still pass
  every test. The overfitting from the weak check is gone; what remains is the test suite's adequacy.
  Repair search is a hypothesis generator, and the agent (or more tests) must choose.

## 6. Partial recordings

Only state, inputs and clocks recorded (Ibex 1.6 MB instead of 11.2 MB): every dropped signal rebuilt,
0 wrong values in 13.5M checked; all 216 recorded patch verdicts identical on rebuilt recordings.
Details: [`partial-recordings.md`](partial-recordings.md).

## 7. Earlier evidence

- The first Ethernet testbench had a bug: it held each beat valid across two rising edges, so the DUT
  accepted every beat twice. A golden-run diff could not notice (the golden run had the same bug); the
  first run of the scoreboard spec found it. Its 56-bug benchmark (with a golden run): true fix accepted
  55/56, wrong patch rejected 50/51, median 3.1 s. Superseded by the benchmark above.
- Static context (dependency-graph slicing, change windows): [`static-context.md`](static-context.md).

## What is not shown yet

- **Real bugs: 5.** The miner's reach is bounded by the stimulus (ISA-level programs) and the build
  harness (2020 onwards). PMP, debug and interrupt bugs need directed stimulus.
- **No agent or engineer has been measured using it.** Tokens and seconds are proxies.
- Small and mid-sized designs only; runs of millions of cycles not measured.
