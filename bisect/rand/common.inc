// Shared harness for simple_system self-checking tests (boot at 0x100080, vectored mtvec at
// 0x100000). Prints '.'/'F' per check, then PASS or FAIL, then halts via SIM_CTRL.
  .equ SIM_OUT,  0x20000
  .equ SIM_CTRL, 0x20008

  .macro putc ch
    li   t6, \ch
    li   t5, SIM_OUT
    sw   t6, 0(t5)
  .endm

  // expect rA, rB: '.' if equal, else 'F' and count a failure in s11
  .macro expect ra_, rb_
    beq  \ra_, \rb_, 91f
    putc 'F'
    addi s11, s11, 1
    j    92f
91: putc '.'
92:
  .endm

  .section .vectors, "ax"
  .option push
  .option norvc
  .org 0x00
  .rept 32
  j    trap
  .endr
  .org 0x80
  j    start
  .option pop

  .text
trap:
  putc 'X'                     // any trap is unexpected in these tests
  putc '\n'
  j    halt

finish:
  putc '\n'
  bnez s11, 1f
  putc 'P'; putc 'A'; putc 'S'; putc 'S'; putc '\n'
  j    halt
1:putc 'F'; putc 'A'; putc 'I'; putc 'L'; putc '\n'
halt:
  li   t0, SIM_CTRL
  li   t1, 1
  sw   t1, 0(t0)
2:j    2b
