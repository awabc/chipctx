// Self-checking test for Ibex bug 64184334 ("Fix incrementing `minstret` after setting it").
// RISC-V priv spec (CSR instructions): "a value written to instret by one instruction will be
// the value read by the following instruction." The bug counted the writing instruction
// itself, so the next read returned value+1.
  .include "common.inc"
  .text
  .globl start
start:
  li   sp, 0x138000
  li   s11, 0
  csrw mcountinhibit, zero

  // 1: csrw then immediate read -> exactly the written value
  li   a2, 1000
  csrw minstret, a2
  csrr a0, minstret
  expect a0, a2

  // 2: csrw, one nop, read -> value + 1 (the nop retired)
  li   a2, 2000
  csrw minstret, a2
  nop
  csrr a0, minstret
  addi a3, a2, 1
  expect a0, a3

  // 3: csrrs (set bits) then read
  li   a2, 0x100
  csrw minstret, zero
  csrs minstret, a2
  csrr a0, minstret
  expect a0, a2

  // 4: csrrc (clear bits) then read
  li   a2, 0x3ff
  csrw minstret, a2
  li   a4, 0x00f
  csrc minstret, a4
  csrr a0, minstret
  // csrw -> 0x3ff; the li (one c.li) retires -> 0x400; csrc clears bits 3:0 of 0x400 -> 0x400
  li   a3, 0x400
  expect a0, a3

  // 5: csrwi then read
  csrwi minstret, 7
  csrr a0, minstret
  li   a3, 7
  expect a0, a3

  j    finish
