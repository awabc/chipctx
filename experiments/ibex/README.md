# Task 1: real `git bisect` with a simulator

Change-window slicing ([`docs/static-context.md`](../../docs/static-context.md)) dated each bug with **SZZ**, meaning the most recent commit that `git blame` names
among the fix's changed lines. This directory replaces that reconstruction with real
bisection. For each bug, a self-checking RISC-V program runs on Ibex `simple_system` under
Verilator 5.054. `git bisect run` finds the first failing commit. Then
`check_slice.py` checks whether the change-window slice from *that* commit contains the line
the fix changed.

## Files

| file | what |
|---|---|
| `zcmp_lost.S`, `minstret_stall.S`, `minstret_write.S` | self-checking tests, one per bug (`common.inc` = shared harness) |
| `run_test.sh` | `git bisect run` script: build at HEAD, run, PASS→0 / FAIL→1 / build failure→125 |
| `elf_shim.h` | macOS-only shim so that 2020-era testbench C++ links against Homebrew libelf |
| `check_slice.py` | sound cone ∩ change window at any revision, using blame to map the window forward |
| `*_bisect.log` | `git bisect log` of each run |
| `*.json` | slice results |

```
make                                   # needs brew llvm + lld (no RISC-V GCC required)
cd <ibex checkout> && git bisect start <bad> <good>
[SIM_ARGS="--WritebackStage=1"] git bisect run <chipctx>/experiments/ibex/run_test.sh <chipctx>/experiments/ibex/<test>.elf
python3 experiments/ibex/check_slice.py --repo <ibex> --rev <debugged rev> --good <X>^ --bad <X> --fix rtl/file.sv:LINE
```

**Harness changes** (build only, reverted after every step, never in `rtl/`):
- `-Wno-fatal`.
- Homebrew libelf include and library paths.
- `-std=c++11` → `c++17` on 2021-and-older cores, because the Verilator 5 runtime needs C++14.
- One testbench-wrapper initializer, `logic clk_sys = 1'b0` becomes `logic clk_sys`. Verilator 5.054
  rejects it (`CONTASSINIT`); upstream made the same fix in `b58952d7`.
- `elf_shim.h` for 2020 testbenches.
- The FuseSoC version each revision pins: the lowRISC `@ot` fork before Dec 2025, 2.4.3 after.

Every test was validated before bisecting. It **fails at the fix's parent and passes at the fix
commit**.

## Results (3 bugs)

Symptoms: `rvfi_insn` for Zcmp and `rvfi_rd_wdata` (the `csrr` result) for minstret. The slice is
taken at the **buggy head** (the fix's parent), which is where an engineer debugs. The window is
the set of lines whose blame at that revision is the bisected commit.

| bug | bisect window, runs | bisect → | SZZ → | who is right | fix line in bisected window? |
|---|---|---|---|---|---|
| `aad1b847` Zcmp handshake | v2.1.0..`aad1b847^`: 110 commits, 7 runs, 0 skips | `c42aab7a` | `c42aab7a` | both | **yes** |
| `b7d62a24` speculative minstret | 2020-08-31..`b7d62a24^`: 1072 commits, 10 runs, 0 skips | `62405f93` (2020) | `31b2f6c8` (2021) | **SZZ** (see below) | no |
| `64184334` minstret after write | `75c030b7`..`64184334^`: 850 commits, 10 runs, 0 skips | `31b2f6c8` (2021) | `62405f93` (2020) | **bisect** (see below) | no |

Each "who is right" was settled by backporting the real fix onto the bisected commit
(`backport_*.patch`):
- **Speculative minstret:** `31b2f6c8` plus the one-line fix **passes**, so bug B was introduced by
  `31b2f6c8`. Bisect went further back because an *earlier, different* bug with the same symptom
  (introduced by `62405f93`, fixed by `31b2f6c8` itself) kept the test failing without a break.
  This is the "symptom continuity" hazard of bisect.
- **Minstret after write:** `31b2f6c8` plus the backported fix **passes**, and `31b2f6c8^` already
  passes without it. `31b2f6c8` made the ID stage see a speculatively incremented counter, which
  exposed old counting logic from 2020. The fix went into that 2020 code (`ibex_id_stage.sv`),
  not into the introducing change, and that is why SZZ blames 2020.

Tokens until the fix line is visible (window first, then the rest of the sound cone; k = 2 for
Zcmp, k = 3 for minstret, the smallest k whose cone contains the fix):

| bug | design | no window: hops / learned | **bisected** window: hops / learned | SZZ window: hops / learned |
|---|---|---|---|---|
| Zcmp | 228k | 9.7k / 4.3k | **4.3k / 0.4k** | same commit |
| speculative minstret | 225k | 102k / 2.1k | **102k / 2.2k** (miss, falls back) | 3.1k / 0.16k |
| minstret after write | 225k | 126k / 11.4k | **126k / 15.0k** (miss, falls back) | 0.1k / 0.14k |

`learned` uses `results/prior_ibex.npz`, which was trained on all 61 bugs, including these three
(in-sample). `hops` has no such leak.

## What this means for the change-window claim

1. **The SZZ evaluation is close to circular.** SZZ *defines* the introducing commit as the one
   that last touched the fix lines, so "the window contains the fix" holds by construction
   whenever the fix driver is in the cone. It held even for `64184334`, where SZZ named the
   wrong commit. The 84% "root cause inside window" is therefore an upper bound, not a
   measurement.
2. **With real bisect, the fix line was in the window for 1 of 3 bugs.** The two misses are not
   noise: they fail for two different structural reasons.
   - (a) An earlier bug with the same symptom makes bisect overshoot.
   - (b) The bug is *exposed* by a change in one place and *fixed* in older code elsewhere.
3. **Soundness of the fallback held.** In every miss, window-first then the rest of the cone
   still reached the fix. The cost was at most 1.3× the no-window cost (learned: 15.0k vs 11.4k),
   so the window never lost the fix. It just didn't help.
4. Caveats: n = 3, all chosen because they are easy to trigger from software (Zcmp, CSRs). These
   bugs escaped CI for months or years. On a test that CI runs nightly, overshoot (a) is less
   likely because the earlier bug would have been fixed first.

**Suggested follow-ups:**
- Score the window on "a line the window changed is on the symptom→fix causal path" instead of
  "contains the fix line". For miss (b) the window should contain the exposing change
  (`31b2f6c8`'s speculative-increment logic), but I have not measured that.
- Rerun change-window slicing with bisect-dated windows for every bug that a test can trigger (HWE-Bench's
  failing tests, Task 2).
