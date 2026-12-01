// Self-checking test for Ibex bug aad1b847 ("Fix handshake on compressed decoder").
//
// Bug: the Zcmp FSM in ibex_compressed_decoder advances whenever id_in_ready_i is high,
// even in a cycle where pc_set_i squashes the IF instruction. A wrong-path cm.push/cm.pop
// sitting in IF behind a taken jump therefore leaves the FSM mid-sequence, and the next
// real cm.push/cm.pop starts from a stale state: some expanded micro-ops are lost.
//
// Each case: taken control transfer, wrong-path Zcmp instr, then at the target a real
// cm.push {ra,s0-s1},-16 + cm.pop {ra,s0-s1},16 whose effects are checked.
// Output on SIM_CTRL_OUT: '.' per passing case, 'F' per failing case, then PASS/FAIL.
// If cm.* traps as illegal (Zcmp not implemented at this revision) prints "ILLEGAL".

  .equ SIM_OUT,  0x20000
  .equ SIM_CTRL, 0x20008

  .macro putc ch
    li   t6, \ch
    li   t5, SIM_OUT
    sw   t6, 0(t5)
  .endm

  // Real push/pop at the jump target, checked. Uses a0..a5, t0..t6 as scratch.
  .macro check_pushpop
    li   s0, 0x11111111
    li   s1, 0x22222222
    li   ra, 0x33333333
    mv   a5, sp
    cm.push {ra, s0-s1}, -16
    addi a4, a5, -16
    bne  sp, a4, 1f
    lw   a3, 12(sp)            // s1 at old_sp-4
    bne  a3, s1, 1f
    lw   a3, 8(sp)             // s0 at old_sp-8
    bne  a3, s0, 1f
    lw   a3, 4(sp)             // ra at old_sp-12
    bne  a3, ra, 1f
    li   s0, 0; li s1, 0; li ra, 0
    cm.pop {ra, s0-s1}, 16
    bne  sp, a5, 1f
    li   a3, 0x11111111
    bne  s0, a3, 1f
    li   a3, 0x22222222
    bne  s1, a3, 1f
    li   a3, 0x33333333
    bne  ra, a3, 1f
    putc '.'
    j    2f
1:  putc 'F'
    addi s11, s11, 1
    mv   sp, a5               // restore sp so later cases are independent
2:
  .endm

  .section .vectors, "ax"
  .option push
  .option norvc
  .org 0x00
  j    trap                    // all exceptions (vectored mtvec base)
  .rept 31
  j    trap
  .endr
  .org 0x80
  j    start
  .option pop

  .text
trap:
  csrr t0, mcause
  li   t1, 2
  bne  t0, t1, 3f
  li   t5, SIM_OUT
  li   t6, 'I'; sw t6, 0(t5); li t6, 'L'; sw t6, 0(t5); sw t6, 0(t5)
  li   t6, 'E'; sw t6, 0(t5); li t6, 'G'; sw t6, 0(t5); li t6, 'A'; sw t6, 0(t5)
  li   t6, 'L'; sw t6, 0(t5); li t6, '\n'; sw t6, 0(t5)
  j    halt
3:putc 'X'                    // unexpected trap
  putc '\n'
  j    halt

  .globl start
start:
  li   sp, 0x138000
  li   s11, 0                  // failure counter

  // --- case 1: c.j over wrong-path cm.push
  c.j  10f
  cm.push {ra, s0-s1}, -16
10: check_pushpop

  // --- case 2: jal over wrong-path cm.push
  .balign 4
  jal  x0, 20f
  cm.push {ra, s0-s1}, -32
  c.nop
20: check_pushpop

  // --- case 3: taken beq over wrong-path cm.push
  .balign 4
  beq  x0, x0, 30f
  cm.push {ra, s0-s1}, -16
  c.nop
30: check_pushpop

  // --- case 4: c.j over wrong-path cm.pop
  .balign 4
  c.j  40f
  cm.pop {ra, s0-s1}, 16
40: check_pushpop

  // --- case 5: jalr over wrong-path cm.push, misaligned
  .balign 4
  c.nop
  la   t0, 50f
  jalr x0, 0(t0)
  cm.push {ra, s0-s11}, -64
50: check_pushpop

  // --- case 6: taken bne, two wrong-path cm.push
  .balign 4
  li   t0, 1
  bne  t0, x0, 60f
  cm.push {ra, s0}, -16
  cm.push {ra, s0}, -16
60: check_pushpop

  putc '\n'
  bnez s11, fail
  putc 'P'; putc 'A'; putc 'S'; putc 'S'; putc '\n'
  j    halt
fail:
  putc 'F'; putc 'A'; putc 'I'; putc 'L'; putc '\n'
halt:
  li   t0, SIM_CTRL
  li   t1, 1
  sw   t1, 0(t0)
4: j 4b
