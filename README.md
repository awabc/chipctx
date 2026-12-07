# chipctx

**When a chip design fails a test, chipctx tells you (or an AI agent) why, and checks whether a
proposed fix really works, in seconds, without running the simulator again.**

## The problem

Chips are designed in languages like SystemVerilog and tested in simulation. When a test fails,
an engineer opens a recording of the run (every signal, every clock cycle) and works backwards by
hand to find the line that caused it. Then they edit the design and wait for the simulation to
re-run to find out whether the fix worked. Both steps are slow. And AI agents struggle here too:
a real design is far too big to paste into a prompt, and they can't tell whether their own fix is
correct.

## What chipctx does

You give it the design, the recording of the failing test, and the test's own pass/fail check.
It gives you two things:

**1. Why it failed.** A short chain from the first wrong value back to the lines that caused it
(real output, lightly simplified):

```
out_q is 0x0, should be 0x4  (357 cycles after the cause)
      limits.sv:30: if (rst) out_q <= '0; else out_q <= lat;
      limits.sv:27: always_latch if (en) lat = rd_q;
      limits.sv:24: always_ff @(posedge clk_b) rd_q <= mem[raddr];
      limits.sv:21: always_ff @(posedge clk_a) if (we) mem[waddr] <= wdata;
wdata is 0x0, should be 0x4   <== the cause
      limits.sv:16: wdata = din[7] ? (scramble ^ 8'h04) : scramble;   // BUG
```

That trace runs through a memory, a latch and two different clocks. An agent reads a few hundred
words instead of a whole design.

**2. Whether a fix works.** It re-plays the recorded test with the fixed code and answers:

- **REJECTED**: the fix still fails. Guaranteed; a real re-run would fail too.
- **CERTIFIED**: the fix passes the whole test. Guaranteed; a real re-run would pass too.
- **OPEN**: it can't be sure past a certain cycle (the fix changed something the test reacts to),
  so it tells you where, and you re-run the simulation to decide.

You don't need a known-good version of the design to compare against. The test's own checker
decides what "correct" means.

## Does it work?

Tested on two open-source designs: **Ibex**, a real RISC-V processor, and a **10G Ethernet** controller.
Every CERTIFIED and REJECTED verdict was checked against a real re-run of the simulator.

- **5 real bugs** from Ibex's history. chipctx pointed at the lines the real fix changed after
  reading 213–3,471 tokens (out of ~150,000–200,000 for the whole design). All 5 real fixes were
  CERTIFIED, in 1–4 seconds each.
- **85 injected bugs**, each with a correct fix and a plausible wrong one. 84 of the 85 correct fixes
  were certified and none was rejected. Most wrong fixes were rejected in under a second.
  **No verdict ever disagreed with re-simulation.**
- **Fast.** Checking a fix takes about 1–4 seconds, versus ~80 seconds to rebuild and re-run even
  these small designs.
- **Handles tests that stop early.** When a bug crashes a test, the recording ends sooner than the
  fixed design's run would. If you say what the test bench does after that point (for a processor
  running a program: nothing but keep the clock going), chipctx carries on past the end.
- **Works from small recordings.** Real projects don't record every signal; it's too much data.
  chipctx only needs the registers and the inputs (Ibex: 1.6 MB instead of 11 MB) and rebuilds
  the rest: 0 wrong values out of 13.5 million checked, and the same verdict for all 216 patches
  tested.

## Try it

```sh
pip install -e .                      # needs Python 3.10+; builds a fast C++ core if a compiler is present
python -m chipctx.validate tests/handshake/case_data.json my_fix.sv
```

A small JSON **case file** says where the design, the recording and the test's check live; see
[`tests/handshake/case_data.json`](tests/handshake/case_data.json) for an example.

To use it from an AI agent (Claude Code or any MCP client):

```sh
claude mcp add chipctx -- python3 -m chipctx.mcp_server
```

and then point the agent at a case file.

## Status

This is a **research prototype**. The results above are measured and the code is heavily tested,
but:

- it has only been tried on small and mid-sized designs, not a full industrial chip;
- it reads standard VCD recordings, not commercial formats like FSDB yet;
- nobody has yet measured how much faster an agent fixes real bugs with it.

## Learn more

- [`chipctx/`](chipctx/README.md): how it works, the agent tools, the case file
- [`native/`](native/README.md): the C++ engine
- [`tests/`](tests/README.md): the test designs and what each test proves
- [`experiments/`](experiments/README.md): how every number above was produced
- [`docs/`](docs): how it works, every result, how correctness is checked; start with
  [`docs/HANDOFF.md`](docs/HANDOFF.md) for the current state and what's next

Built on the [slang](https://github.com/MikePopoloski/slang) SystemVerilog compiler. MIT license.
