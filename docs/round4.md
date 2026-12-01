# Round 4: explain, localize and validate fixes on the failing execution

Static compression of the design (rounds 1–3) is bounded by the cone of influence; history
windows were near-circular once real `git bisect` was used (`experiments/ibex/README.md`). Round 4 works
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
- `experiments/ibex/mut_*.py`
- `experiments/eth/{eth_worker,eth_summary,patch_eval,repair_eval}.py`
- `tests/test_limits.py`
- `python -m chipctx.explain`, `python -m chipctx.patchcheck`, `python -m chipctx.repair_search <case.json>`
