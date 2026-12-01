// Self-checking test for Ibex bug b7d62a24 ("Fix speculative increment of `minstret`").
// Needs WritebackStage=1. A csrr minstret reads the count of instructions retired *before*
// it. The bug: after a pipeline bubble, a stale wb_count_q made the read one too high.
// Each check: read minstret, run a fixed instruction sequence, read again; the difference
// must equal the number of instructions from the first csrr (inclusive) to the second.
  .include "common.inc"
  .text
  .globl start
start:
  li   sp, 0x138000
  li   s11, 0
  csrw mcountinhibit, zero
  sw   zero, 0(sp)
  li   t1, 100
  li   t2, 7

  .macro check n
    sub  a0, a1, a0
    li   a3, \n
    expect a0, a3
  .endm

  // 1: back-to-back, no bubble (control)
  csrr a0, minstret
  nop
  nop
  csrr a1, minstret
  check 3

  // 2: load-use stall right before the read
  csrr a0, minstret
  lw   t0, 0(sp)
  addi t0, t0, 1
  csrr a1, minstret
  check 3

  // 3: load immediately before the read
  csrr a0, minstret
  nop
  lw   t0, 0(sp)
  csrr a1, minstret
  check 3

  // 4: multi-cycle divide before the read
  csrr a0, minstret
  div  t0, t1, t2
  csrr a1, minstret
  check 2

  // 5: taken jump (fetch bubble) before the read
  csrr a0, minstret
  j    1f
1:csrr a1, minstret
  check 2

  // 6: store then read
  csrr a0, minstret
  sw   t1, 0(sp)
  csrr a1, minstret
  check 2

  // 7: two reads with a bubble between, repeated (bug accumulates "every time")
  csrr a0, minstret
  lw   t0, 0(sp)
  addi t0, t0, 1
  csrr a4, minstret
  lw   t0, 0(sp)
  addi t0, t0, 1
  csrr a1, minstret
  check 6

  j    finish
