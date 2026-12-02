  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -2076793454
  li a1, 505986068
  li a2, 708242993
  li a3, -914880769
  li a4, 1965962833
  li a5, -2144393133
  li t0, 894787922
  li t1, 822470767
  li t2, 1911955850
  li s2, 208743316
  li s3, 30742816
  li s4, -1516643981
  li s9, 0x40000000
  li s10, 0x1ffffc
  or a1, s4, a3
  sll s2, a0, t2
  or a2, t0, s3
  add a3, t0, a3
  slt t0, a1, a1
  xori a4, t0, 1798
  lb a1, 225(gp)
  lh t1, 248(gp)
  sll a1, t2, a3
  divu a0, a3, t0
  xor s3, a1, a5
  and s4, s3, s4
  addi a0, a2, -770
  andi s4, s3, 1860
  bne a1, t0, L1
  addi s2, s3, -29
L1:
  srl t2, a2, a3
  xori a0, t1, 1481
  lhu t1, 2(gp)
  sra a3, a1, a1
  or t1, t2, a2
  sll t1, a1, t1
  sll t1, t2, s4
  ebreak
  .word 0xffffffff
  csrr a3, minstret
  sltu a3, s3, s4
  sll a5, s2, a0
  csrr s2, 0x5c0
  sltu a3, t2, a3
  sub a4, a4, t1
  csrr s3, minstret
  sll s4, t2, a2
  csrrw a2, mscratch, a1
  sltu t0, a2, s2
  sh s3, 52(gp)
  sltu s3, a0, a1
  sll a0, t0, a4
  divu s2, a5, a3
  sub a3, a4, a0
  xori s3, a5, -766
  sub a2, t1, t2
  sw t0, 212(gp)
  mulhu t1, t2, t2
  sltiu a5, a1, -847
  sltu a1, t1, s3
  bgeu s2, s2, L2
  addi t2, a3, -23
  addi a2, a2, -47
  addi a3, s3, -25
L2:
  srl s3, s2, s3
  andi s2, s4, -1788
  add a3, t1, a3
  lhu t0, 56(gp)
  bne a2, a3, L3
  addi s2, t2, 24
  addi s3, a5, 48
  addi s4, s4, -43
L3:
  bltu a3, a1, L4
  addi t0, a1, 48
  addi a5, t1, 12
  addi s2, t2, -41
L4:
  lh a0, 112(gp)
  srl a4, a2, s4
  bgeu s3, a0, L5
  addi s2, s3, 51
  addi s2, t1, -11
  addi a2, a5, -26
L5:
  srl a5, s4, a1
  xor t0, a3, a1
  and a4, s2, t2
  sw s4, 204(gp)
  lw s3, 116(gp)
  .2byte 0x0000
  .2byte 0x0000
  mulhsu a3, s3, s3
  or a2, a3, a5
  csrr a3, 0x5c0
  sltu t0, a1, t0
  j L6
  addi a1, t0, 1
L6:
  sw s4, 184(gp)
  lw t2, 84(gp)
  andi t0, t2, 84
  sub a3, s4, a0
  beq a2, s4, L7
  addi a1, t2, -32
  addi s2, s2, 26
  addi a5, s4, -2
L7:
  sw s3, 36(gp)
  lw t1, 248(gp)
  sw a4, 228(gp)
  xor a5, a0, a4
  sw a3, 72(gp)
  lw s2, 172(gp)
  sltiu a3, s3, 1079
  j L8
  addi s4, a2, 1
L8:
  and s2, a3, s3
  xor a4, a0, s4
  ecall
  ebreak
  divu a5, s2, a0
  xor a5, s2, t1
  bne s4, a4, L9
  addi s4, a1, 24
  addi a1, s3, 40
L9:
  sra s3, a0, a3
  xor a1, t2, a3
  blt s3, t2, L10
L10:
  xor s2, t2, s2
  slt a5, a3, t2
  sw a5, 120(gp)
  slli a2, a4, 25
  lbu a3, 182(gp)
  sra s3, s3, a1
  andi a3, a3, -973
  csrr a3, minstret
  sw t0, 216(gp)
  lw s4, 100(gp)
  slt s4, t2, a1
  andi t1, s3, -1502
  lh a3, 8(gp)
  blt t0, s3, L11
  addi s2, t2, -34
  addi a3, s2, -51
  addi a4, a3, -6
L11:
  sll a4, a5, a1
  .word 0xffffffff
  mulh a4, a4, t0
  and t2, a2, a3
  c.ebreak
  sra a3, a1, t0
  blt t1, a0, L12
  addi a5, a5, 35
  addi a0, a5, 12
L12:
  or a3, t1, a1
  ecall
  add s3, a0, t1
  remu a0, a1, a0
  lhu a1, 128(gp)
  ori a1, a5, -126
  or t0, t0, a3
  lhu t1, 138(gp)
  sw a4, 188(gp)
  lw t0, 224(gp)
  j L13
  addi s2, t0, 1
L13:
  xori t1, s4, -381
  andi t2, a3, -131
  sub s3, s3, t2
  ori a4, a1, 1792
  slli s2, t1, 3
  j L14
  addi a3, a1, 1
L14:
  add a1, s4, a3
  .2byte 0x0000
  srli t1, a0, 31
  xor a0, a0, s3
  sb a1, 239(gp)
  sw s2, 64(gp)
  lw s4, 124(gp)
  sll a3, t0, t0
  ecall
  ebreak
  sltiu t1, s3, -1672
  c.ebreak
  mul a3, a3, s3
  srl t0, a5, a5
  ori a3, a3, -1714
  sll a3, t2, t0
  csrrw a0, mscratch, a2
  sra a5, t0, a2
  sw s3, 124(gp)
  lw s2, 180(gp)
  lbu t2, 238(gp)
  sll a1, t0, t1
  lhu a1, 18(gp)
  j L15
  addi t1, a3, 1
L15:
  sra a5, t1, s4
  lb a0, 170(gp)
  ecall
  ebreak
  ecall
  lh s4, 220(gp)
  sw s3, 188(gp)
  lw s3, 76(gp)
  sb a4, 85(gp)
  sltu t2, s2, a2
  sw a1, 20(gp)
  sw s2, 136(gp)
  lw a1, 0(gp)
  add s3, a0, t0
  and a3, a1, a1
  ori t1, a3, 219
  mulh t0, a3, t2
  bne a1, t2, L16
  addi a3, a3, 11
  addi s2, a3, -51
L16:
  xori t0, t2, 28
  andi a5, t1, 372
  blt s4, t0, L17
  addi s4, s2, -7
  addi s4, a5, 17
L17:
  sltu s3, a4, t1
  lhu t0, 202(gp)
  bge a5, s4, L18
  addi t1, a5, 60
  addi s3, a0, -41
  addi t2, a2, 44
L18:
  mulhsu a5, a5, s3
  sw a0, 108(gp)
  lw s3, 16(gp)
  sltu t0, a0, t0
  blt a4, a1, L19
  addi t0, t0, 28
  addi a1, s4, 0
L19:
  .word 0xffffffff
  csrrw a3, mscratch, t1
  sw a0, 88(gp)
  sub a4, a0, a4
  and a2, a4, a5
  ecall
  ebreak
  ori a3, a5, -735
  sra t2, a5, s4
  sw t2, 176(gp)
  sw a1, 16(gp)
  lw t0, 64(gp)
  and a4, a3, a2
  sltu a3, a3, a0
  andi t1, t2, 1102
  div s2, s4, a5
  sw t1, 196(gp)
  c.ebreak
  slt a0, t0, t2
  sub t1, a5, t2
  sub t1, s2, t2
  slli s2, t2, 14
  sb a2, 168(gp)
  sb s3, 200(gp)
  sll t2, t0, a2
  bne a3, a1, L20
L20:
  ori a5, s3, -1884
  sw a0, 8(gp)
  lw s3, 164(gp)
  sra t0, a4, s4
  sltu s2, t1, s3
  addi t2, a5, 1554
  sltiu a3, a0, 791
  c.ebreak
  bne a2, t0, L21
  addi s2, s4, 39
  addi a4, a2, 53
  addi a3, s3, -3
L21:
  slti a3, a3, -1764
  srl s3, t0, a1
  or t0, a3, s4
  and a2, s2, a0
  sltu a4, t0, a0
  bne a3, s3, L22
  addi a2, a3, -4
  addi s4, t2, -63
L22:
  xor a0, t0, t2
  blt a0, s3, L23
L23:
  sw s3, 132(gp)
  lw s3, 212(gp)
  lhu a3, 68(gp)
  lh t0, 170(gp)
  sb s4, 141(gp)
  .word 0xffffffff
  csrr s3, minstret
  or a2, t2, a1
  xor t1, t1, s2
  .2byte 0x0000
  slti t2, s2, -563
  slt s4, a4, a4
  slli s4, s3, 13
  lhu s3, 84(gp)
  bne a5, a0, L24
  addi s3, a1, -18
  addi a2, t1, 4
L24:
  bgeu t2, t1, L25
  addi t0, a2, 46
  addi s2, a0, 12
L25:
  sw a0, 256(gp)
  sw a1, 260(gp)
  sw a2, 264(gp)
  sw a3, 268(gp)
  sw a4, 272(gp)
  sw a5, 276(gp)
  sw t0, 280(gp)
  sw t1, 284(gp)
  sw t2, 288(gp)
  sw s2, 292(gp)
  sw s3, 296(gp)
  sw s4, 300(gp)
  j finish

