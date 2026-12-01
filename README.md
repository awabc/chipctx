# chipctx: context for LLM agents verifying chip designs

## Round 4 (current): explain, localize and *validate fixes* on the failing execution

Static compression of the design (rounds 1–3) is bounded by the cone of influence; history
windows were near-circular once real `git bisect` was used (`bisect/README.md`). Round 4 works
on **one failing simulation**: an exact re-execution engine turns it into a small explanation,
and the same engine **validates a proposed fix by replay in seconds**, without recompiling.

### The engine (`chipctx/dyn.py`)
- Re-executes any always block / assign / port binding at any cycle with recorded values
  bound (slang's evaluator, including the design's own functions such as CRC generators).
- Correct RTL semantics, each found by a failing test:
  - nonblocking writes land at the end of the block;
  - multiple asynchronous clocks, with flops ticking only on their own edges;
  - latches hold while closed;
  - testbench inputs that change exactly at an edge are seen by that edge;
  - memories are never traced and are reconstructed by scanning back to the last write;
  - a re-executed register that stops being written holds its value.
- **Null replay is exact:** re-executing every unit of the Ethernet MAC's main files for
  1,500 edges reproduces the recording with 0 differences.
- **Forward replay:** re-simulate from any intervention or patched statement, event-driven,
  touching only what changes.

### What it gives an agent
| tool | what it is |
|---|---|
| why-slice (`Engine.why`) | backward over (signal, cycle): executed assignments, taken and potential decisions |
| counterfactual tree (`Engine.repair`) | keeps inputs whose replacement repairs the wrong value (algebraic deltas, hill-climbing, values seen elsewhere in the run, testbench memory inversion); continues unguided where no input explains it |
| patch validation (`chipctx/patchcheck.py`) | (A) replay the failing run with the patched statements, which must match the reference until the testbench inputs diverge; (B) replay the reference run, whose outputs must be reproduced |
| repair search (`chipctx/repair_search.py`) | small edits on why-slice statements in causal order, each validated by replay |
| MCP server (`chipctx/mcp_server.py`) | `chipctx_explain`, `chipctx_why` (one step, optionally "which input would make it X"), `chipctx_value`, `chipctx_check_patch` |

The reference is design-agnostic: a golden run of the previous good RTL with the same
stimulus (regression), or an ISA model for the CPU (`chipctx/iss.py`).

### Results

**3 real Ibex bugs** (≈199k-token design), tokens until the buggy line is visible:

| bug | static cone | fix-file oracle | counterfactual tree |
|---|---|---|---|
| Zcmp handshake | 46–54k | 9.0k | **2.3k** |
| minstret stall | 57–65k | 2.7k | **0.7k** |
| minstret write | 91k | 11.7k | **1.3k** |

**Mutation analysis** (single-line mutants; misses charged the full design; one engine version):

| design | killed | static cone | why-slice | counterfactual tree hits | fix-file oracle |
|---|---|---|---|---|---|
| Ibex CPU (199k) | 37 | 37/37, geomean 47k | 29/37, 24.6k | 19/37 | 7.7k |
| 10G Ethernet MAC, 2 clocks (39k) | 56 | 46/56, 3.0k | **51/56, 1.3k** | 36/56 | 6.0k |

- **Hybrid** (tree up to 2k tokens, then why-slice): 37/37 on Ibex, geomean 11.8k, which is 4×
  better than the static cone.
- On Ethernet the why-slice alone beats the static cone by 2.3× and **an oracle that already
  knows the buggy file by 4.6×**.

**Patch validation** (56 Ethernet mutants):

| | result |
|---|---|
| true fix accepted | **55/56** |
| wrong patch rejected (a different single-token edit) | **50/51** |
| unpatched buggy design rejected | 55/56 |
| median time | **3.1 s** (vs 1.5–4 min to rebuild and re-simulate with Verilator) |

**Automatic repair search** (why-slice statements in causal order, first 15; each edit
validated by both replays):

| template family | validated fix found | at the mutated line | median time |
|---|---|---|---|
| single-token edits (partly circular: they can undo a mutation) | 11/56 | 11 | 5.6 s |
| non-inverse edits (mux arm, add a term) | 24/56 | **4** | 46 s |

The 20 non-inverse "fixes" elsewhere are **overfitting**: they pass both replays but only mask
the symptom (e.g. `& ~rx_error_bad_fcs_int` on an error output), because this stimulus never
exercises what they break. This is the classic test-adequacy limit of program repair. Use
replay validation to check an agent's hypothesis, with as many reference runs as available,
not as an oracle for blind search.

**Honest limits:**
- Mutants are simpler than real bugs, and there are only 3 real bugs.
- No LLM agent has been run yet (the MCP server is ready for an A/B).
- The counterfactual tree reaches the bug on about half the mutants; persistent and
  wrong-transaction bugs need the why-slice.
- The Ibex patch check would need the ISS-based reference wired into replay (not done).

Reproduce:
- `bisect/mut_*.py`
- `gen/eth/{eth_worker,eth_summary,patch_eval,repair_eval}.py`
- `tests/test_limits.py`
- `python -m chipctx.explain`, `python -m chipctx.patchcheck`, `python -m chipctx.repair_search <case.json>`

---

## Earlier rounds: sound, cycle-bounded static context

chipctx builds a **statement-level dependency graph of an elaborated SystemVerilog
design** using [slang](https://github.com/MikePopoloski/slang). It then hands an agent
a **cycle-bounded backward cone of influence** from a symptom signal, rendered as
verbatim source lines (tier `AST_EXACT`) and ordered by causal distance from the symptom.

Status: research prototype. It is evaluated on **61 real functional bug fixes from
lowRISC Ibex's git history** (2019–2026), with a held-out split.

## Round 3: change-window slicing (the biggest win so far)

**Idea.** Verification failures rarely arrive alone. CI knows the last revision G
where the test passed and the first revision B where it fails, and with a failing
test, `git bisect` can narrow that window to one commit in about $\log_2 N$ runs. If the bug
was introduced in (G, B], the root-cause driver has a line changed in that window. So

$$\text{context} = \text{cone}_k(\text{symptom}) \;\cap\; \text{changed}(G, B]$$

still contains the root cause. It is **sound under the regression assumption**, not a
heuristic, and it is tiny. When the assumption fails (a latent bug, or a fix
somewhere the window doesn't touch), chipctx continues with the rest of the
cone, so recall stays at 100%.

```
python -m chipctx.cli <checkout of B> ibex_top.rvfi_insn -k 2 --repo <git> --good <G> --bad <B>
```

**Measured on the 57 bugs whose fix modifies existing code** (`regression.py`). The bug is
assumed introduced by the commit that last touched the fixed code lines (SZZ, using
the most recent blamed line), with blame taken at the buggy commit:

| scenario | root cause inside window | window context | window first, then rest of cone (100% recall) |
|---|---|---|---|
| sound cone, no history (round 1) | – | – | 15.1k tok (6.8×) |
| **bisect to introducing commit** | 84% | 813 tok (126×) | **1.1k tok (91×)** |
| CI nightly (window = 1 day) | 84% | 1.5k tok (67×) | 2.0k tok (52×) |
| CI weekly (7 days) | 86% | 3.2k tok (32×) | 3.4k tok (30×) |
| last-good before intro, found at fix time | 89% | 13.1k tok (8×) | 8.4k tok (12×) |

**Demo** (`results/demo_zcmp_regression.txt`). Bisecting the Zcmp bug lands on
`c42aab7a` "[rtl] Implement Zcmp extension". The change-window slice from `rvfi_insn`
is 6.5k tokens of a 227k-token design (35×). It contains the exact line the fix later
changed, `ibex_if_stage.sv:409 .id_in_ready_i(id_in_ready_i)`, next to the new
Zcmp FSM that gates on `id_in_ready_i` but not on `pc_set`. The fix's other line
dates from 2020, which shows why SZZ must use the *most recent* blamed line.

**Honest caveats.**
- These Ibex bugs *escaped* CI: the median latency from introduction to fix is 57 days,
  and only 2% were fixed within 1 day. The nightly and weekly rows describe the regressions CI
  catches, not this sample's history.
- The bisect row assumes bisection lands on the SZZ commit. Real bisection finds
  the first failing commit, which can differ from SZZ (both are noisy).
  **Checked with real `git bisect` + Verilator on 3 bugs (`bisect/README.md`):** the fix line
  was in the bisected window for only 1 of 3 (Zcmp). SZZ named the wrong commit for one of the
  other two, and bisect overshot past an earlier same-symptom bug for the third. Because SZZ dates
  a bug *by* the fix lines, "fix inside SZZ window" is near-tautological, so treat 84% as an
  upper bound. The sound fallback still reached the fix in all 3.
- 4 omission-only fixes can't be dated by blame.
- History also helps without a window. Recency and churn as prior features raise the
  learned ordering from 15.1× to 16.8× on the temporal test (`stats.py hist`). The root-cause lines were a
  median 74 days old at the buggy commit, against 215 days for a typical cone line.

## Round 2: compression as optimal search

**Idea.** An agent debugging a failure reads context until it sees the root cause.
The context it needs is not the design, or even the cone. It is the *prefix* of the
cone that comes before the fix. Expected prefix length is a code length: it
measures how well the representation compresses *where the bug is*. If driver $i$
is the root cause with probability $p_i$ and costs $c_i$ tokens, the expected
tokens read are minimised by reading in decreasing $p_i / c_i$. That is the classic
sequential-search result. chipctx keeps the **sound** cycle-bounded cone as the
*set* and changes only the *order*: nothing is ever dropped.

$p_i$ is a logistic prior over features that don't depend on the fix:
- causal distance from the symptom (cycles, hops, control depth),
- driver kind, fan-in and size,
- the module it lives in (defect history).

The prior is trained on other bugs only, with $c_i^{0.5}$ chosen by cross-validation.

**Results** (tokens until the fix is visible; geomean over bugs, median over up to 8
checked symptoms per bug; `rank.py`, `model_select.py`, `stats.py`):

| ordering of the sound cone | 10-fold CV, all 61 bugs | temporal: train ≤2020, test 2021–26 (19) |
|---|---|---|
| causal distance (`hops`, round 1) | 6.6× vs full design | 9.8× |
| dataflow first, control deferred | worse than `hops` | 8.9× |
| **learned $p/c$ (`--order learned`)** | **16.3×** | **15.1×** |
| gain over `hops` | **2.45×, 95% CI [1.71, 3.47]**, wins 47–49/61, sign test p < 0.001 | 1.54×, CI [0.66, 3.62], 12/19 wins, p = 0.36 (not significant) |
| beats an oracle that reads only the fixed file | 27/61 bugs | 7/19 |

The strongest prior features are, in order:
- the module (controller > PMP > icache > ID stage > core > CSRs),
- larger statements and higher fan-in (more likely),
- parameter declarations (more likely than their size suggests).

**What did *not* compress (measured, so you don't have to try):**
- **Folding repeated structure** (template + affine loops, lossless; `chipctx/fold.py`):
  1.0× on hand-written Ibex, 1.0–4.0× on OpenTitan generated register blocks. chipctx
  already gets the 6.5–7.4× folding of elaborated generate copies by rendering source
  lines once.
- **Constant/parameter-dead branches:** 0.3% of a slice.
- **Field- and element-sensitive dependence** (sound, `tests/test_fields.py`): cones
  shrink 1.00–1.03×. False merging of struct fields and array elements is not the
  problem.
- **Control dependence is the blowup and the bug location.** From `rvfi_insn`, one
  cycle back, the sound cone is 67.8k tokens, and data dependence alone is 2.7k (25×).
  But in 262 of 480 bug–symptom pairs (55%), the fix is reachable *only* through a
  control edge, and `ibex_controller` alone holds 19 of 61 bugs. Pruning or deferring
  control (data-only slicing, dataflow-first ordering) is therefore the wrong
  compression for verification.

**Caveats.** The temporal split is too small to confirm the gain on its own. The
module prior is design-specific: a new design needs its own bug history or a
transferable prior. All results are still tokens-until-visible, with no agent in the
loop.

## Why the framing changed

HWE-Bench v1.1 (417 real hardware bug-fix tasks) is already nearly saturated by
plain coding agents. The best agent resolves 413 of 417, and the weakest listed
resolves 386. So "agents fail because the chip doesn't fit in context" is not true
on today's open benchmarks. What remains open is **cost and precision**. Agents use
1.3M–19.6M tokens per task ($0.27–$12.25), and 13–33% of the files they edit are
not in the ground-truth fix. chipctx targets context cost and localization, not
solve rate.

## How it works

1. **Elaborate** the design with slang, including parameters and generate blocks,
   under one configuration (Ibex is elaborated with its `opentitan` config).
2. **Build the graph.** One *driver* per assignment statement records what it
   writes, what it reads (including enclosing `if`/`case` conditions, LHS index
   expressions, called functions, port bindings, parameters and enum constants),
   its source lines, and whether it is clocked.
3. **Slice.** A backward 0-1 BFS from the symptom finds every driver that can
   influence it within *k* clock cycles. This is a sound structural
   over-approximation at whole-variable granularity.
4. **Order.** Inside that sound set, drivers are rendered in causal-distance
   order (`hops` worked best), so an agent reading a prefix sees the
   symptom-proximal logic first.

```
python -m chipctx.cli <ibex_root> ibex_top.rvfi_insn -k 2 --order learned --budget 8000
```

## Experiment

For each fix commit, chipctx:
- elaborates the **buggy parent**,
- maps the patch to the drivers it changes (including insertions into existing
  blocks and omission bugs, via nearest statement),
- takes every observable output a verification bench would check (`rvfi_*`,
  instruction and data bus) that the buggy logic can reach,
- for each such symptom, measures tokens until the fix appears.

Token counts use o200k_base, counting statement lines, declarations and elision
markers.

**Coverage:** 112 candidate commits. 72 mapped, 11 of those excluded as
non-functional (refactors, reverts, compatibility). 24 unmapped (tracer,
assertions, coverage, FPGA/latch register files not in the config). 11 old
commits fail to elaborate.

### Results (geomean tokens; median symptom per bug)

| context strategy | dev 2019–20 (42) | **held-out 2021–26 (19)** | all (61) |
|---|---|---|---|
| full design (all RTL) | 81,540 (1×) | 183,579 (1×) | 104,990 (1×) |
| sound static cone at needed depth | 41,568 (2.0×) | 61,522 (3.0×) | 46,967 (2.2×) |
| files on symptom→fix causal path | 25,157 (3.2×) | 51,262 (3.6×) | 31,401 (3.3×) |
| **chipctx ordered slice until fix (`hops`)** | 15,430 (5.3×) | **18,083 (10.2×)** | 16,212 (6.5×) |
| oracle: only the file(s) containing the fix | 7,344 (11.1×) | 8,223 (22.3×) | 7,607 (13.8×) |

Other findings:
- **Real bugs are shallow in time.** From a typical symptom, 54 of 61 fixes sit
  1–2 clock cycles upstream, and 61 of 61 within 4.
- **Static cones blow up across registers.** From `data_addr_o`, the cone is 13% of the
  design at *k*=0 cycles, 55% at *k*=1 and 66% at *k*=2. An unordered sound cone is
  worse than reading the causal-path files.
- The gain grows with design size: 5.3× on the older, smaller Ibex and 10.2× on
  the newer, larger one.
- The ordered slice is smaller than even the oracle fix-file in 18 of 61 bugs.
- **Soundness check:** 0 of all (bug, symptom) pairs where forward reachability
  says the fix can affect the symptom but the backward cone misses it.
  Hand-checkable tests are in `tests/`.

**Demo** (`results/demo_zcmp_slice.txt`). Bug `aad1b847`: Zcmp-expanded instructions
are lost because the compressed decoder's handshake ignores `pc_set_i`. From the
symptom `rvfi_insn`, the ordered slice reaches the buggy line (`ibex_if_stage.sv:493`)
after 9.8k tokens, against 228k for the whole design.

## What this does *not* show yet (honest limitations)

- **No agent in the loop.** The metric is tokens-until-fix-is-visible. Whether
  agents solve bugs faster or cheaper with chipctx needs an A/B run on HWE-Bench
  with an LLM API key and Docker.
- **The symptom is assumed.** Real failures come with a bug report and a failing
  test. Without them I average over every checked output the bug can reach.
- **The oracle fix-file still wins on average.** Structure alone doesn't beat
  "already knowing the file", and good agents mostly find the file. The likely
  gain is combining the sound cone with the bug-report text, which hasn't been
  measured yet.
- **One config, one design.** Bugs in features the config disables (prefetch
  buffer when the icache is on, FPGA/latch register files) are invisible. Ibex
  is mid-size (up to 230k tokens), which fits in a 1M context anyway. The
  "doesn't fit" regime needs OpenTitan or XiangShan.
- **Whole-variable granularity** merges struct fields and array elements.
  Field-sensitive slicing should shrink cones and is the obvious next step.
- **Static only.** Dynamic (waveform-pruned) slicing needs a simulator, and
  Verilator isn't installable here.

## Layout

```
chipctx/graph.py     elaborated-design dependency graph (slang AST -> drivers)
chipctx/slice.py     cycle-bounded cone, causal orderings, rendering, token counting
chipctx/cli.py       command-line slicer
chipctx/filelist.py  dependency-closed file list resolver (+ primgen shims)
chipctx/fold.py      lossless template/affine-loop folding of repetitive RTL (negative result on hand-written RTL)
dump.py, rank.py     per-bug cone features; learned p/c optimal-search ordering
model_select.py, stats.pydev-only model selection; CV, temporal split, bootstrap CIs, sign tests
regression.py        change-window (bisect / CI) slicing evaluation with SZZ dating
results/prior_ibex.npz  prior trained on all 61 bugs (used by --order learned)
ibex_target.py       Ibex elaboration recipe (opentitan config, RVFI)
experiment.py        bug-fix mining + measurement;  analyze*.py  aggregation
results/             raw JSONL per bug, logs, demo slice
tests/               hand-checkable soundness tests
```

Requirements: `pip install pyslang scikit-learn scipy`, plus node with `npm i gpt-tokenizer` in
`tok/` for offline token counts.
