  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1788012930
  li a1, -1571256399
  li a2, 352288140
  li a3, -819353275
  li a4, 1698701523
  li a5, 400535555
  li t0, -796016047
  li t1, -325599139
  li t2, -973294971
  li s2, -2018078774
  li s3, -1342575
  li s4, 1864593
  li s9, 0x40000000
  li s10, 0x1ffffc
  srai t1, s4, 13
  c.ebreak
  sltiu s4, a4, 912
  or t2, a3, s3
  and s2, t0, s2
  sltiu t1, a1, -1374
  lbu s4, 250(gp)
  sltu a4, t0, t1
  andi a2, t2, 588
  slli s2, a5, 3
  and a2, a0, a2
  csrr a0, 0x5c0
  srai a4, a4, 20
  sra a1, a5, t1
  sra a0, s3, a2
  or t2, s3, a4
  xori t2, a4, 45
  sub a1, a0, t0
  ecall
  ebreak
  andi a1, a0, 1653
  and a3, s2, s4
  slt t0, a5, s4
  ecall
  ebreak
  srai a3, t0, 9
  xori a2, a4, 427
  slt s4, a1, a4
  addi a5, a4, 1427
  bne t1, s4, L1
  addi a1, s3, -52
L1:
  bge t1, t1, L2
  addi a3, s4, -18
L2:
  xori a2, s2, -1469
  slti a5, a0, -19
  lb t0, 128(gp)
  add a5, a3, s2
  srl a4, a5, t0
  sh s4, 24(gp)
  srli t2, a0, 6
  sll s4, a4, a1
  sub s4, t2, a2
  xor a0, a3, a1
  mulhsu a4, t1, a2
  .2byte 0x0000
  j L3
  addi t2, s3, 1
L3:
  srai t2, a2, 15
  sw a3, 8(gp)
  sra a3, s2, t1
  mul t1, a4, t0
  sll a1, t0, s2
  sltiu a4, a1, -326
  sll s4, s3, s3
  srai t0, s4, 21
  remu s3, s2, a5
  and t1, t2, a4
  srl a0, s3, a3
  bne a0, a3, L4
  addi a2, a3, -62
L4:
  slti a3, s2, 201
  sub t1, a1, a0
  beq t1, a2, L5
L5:
  and s2, a1, s2
  addi a1, t2, 2014
  slt s2, a1, t1
  sra t2, t1, s2
  add a3, t2, a3
  sub a3, a2, a1
  sw t2, 92(gp)
  lw t2, 92(gp)
  srli a1, a1, 6
  sra t1, a1, a2
  sw a3, 168(gp)
  lw a2, 100(gp)
  j L6
  addi a4, s4, 1
L6:
  bgeu a2, a5, L7
  addi a4, s2, -8
  addi t1, t0, 7
  addi t2, a4, -25
L7:
  mulhu t2, s2, a2
  and t1, a5, t1
  sw a0, 132(gp)
  and a0, a3, s2
  ori t2, s2, -1251
  lhu a5, 42(gp)
  slt a2, t2, t2
  sw a4, 48(gp)
  ori a3, a1, 1345
  sub a4, t0, s3
  slt a0, a3, a4
  xori t0, t2, 437
  bge s3, a1, L8
L8:
  j L9
  addi a5, t1, 1
L9:
  slt a5, a0, a2
  xor s4, a5, s2
  blt s4, t2, L10
  addi a3, a0, -42
  addi t0, a5, -12
L10:
  add t0, a4, s3
  lh a4, 224(gp)
  and t0, a5, a0
  sra a4, t2, s3
  addi a4, t0, 1205
  sltu s2, t1, a0
  xori t0, a0, 778
  add s4, a4, a2
  div s3, a3, a4
  lh t0, 178(gp)
  and a1, a1, s3
  ebreak
  beq s3, s3, L11
  addi a5, a1, -23
  addi s4, s3, 10
L11:
  addi s2, s4, -478
  beq s3, a4, L12
  addi s3, t0, 15
  addi a4, a1, 16
  addi a2, a3, 29
L12:
  bltu a5, a1, L13
  addi a2, a2, -2
L13:
  sw a1, 60(gp)
  lw a2, 228(gp)
  sll a1, a5, a1
  sub a2, a0, t0
  slt s4, t1, s4
  ori t0, s2, -1463
  div a0, a4, a4
  or a4, a3, a5
  slti s4, a1, -1799
  sltu t0, a3, a4
  sub s4, a0, a0
  and a0, t1, a2
  sra a1, s4, t2
  sw t0, 24(gp)
  lw s2, 112(gp)
  andi s4, a0, 1556
  sw a4, 236(gp)
  xor s3, t1, s3
  xor a4, s2, t0
  sb a2, 82(gp)
  sw a1, 4(gp)
  lw t0, 228(gp)
  divu t2, t1, t0
  add a3, t2, a0
  j L14
  addi s2, s4, 1
L14:
  bgeu t1, a1, L15
  addi t0, s3, -1
  addi t2, s4, -47
L15:
  sw a0, 196(gp)
  lw a5, 180(gp)
  .2byte 0x0000
  slli a3, a0, 28
  sub a4, s3, a4
  add a3, t2, a0
  lbu a4, 69(gp)
  sltu a1, a1, t1
  lhu t1, 226(gp)
  ecall
  sll a1, t2, t0
  srl t1, a1, a5
  and t2, a4, s2
  srl s4, s4, s3
  or t2, a0, s3
  xor t0, a4, s3
  slti t2, s3, -489
  slt a0, a5, a4
  csrrw t0, mscratch, a2
  slt s4, t2, s3
  sra a3, a3, a3
  beq a2, t0, L16
L16:
  slt s2, t1, t1
  sub a1, a3, a4
  bgeu a4, a1, L17
  addi a1, s4, -63
L17:
  xor s3, s4, t0
  sb t1, 77(gp)
  sltiu t1, a1, -359
  andi s4, a2, 287
  add t1, t1, a3
  and s3, s2, a3
  sw t2, 216(gp)
  lw a2, 136(gp)
  sh a4, 108(gp)
  srai s4, a5, 22
  .word 0xffffffff
  ori s3, s2, -1945
  slti s4, a1, 1917
  slti a1, a0, -97
  sw a4, 36(gp)
  lw a2, 96(gp)
  sltiu t1, s2, -409
  ebreak
  or a3, a1, a1
  sra a1, s4, s2
  add a3, s2, t0
  div a3, s4, t0
  ebreak
  ecall
  .2byte 0x0000
  sw s4, 8(gp)
  lw s2, 100(gp)
  addi a2, t2, 1749
  or a1, a5, a1
  .word 0xffffffff
  csrr a1, minstret
  .2byte 0x0000
  mul a5, a1, a4
  remu a3, a5, a4
  sll t1, a1, a4
  sll t2, a3, a3
  add s2, a4, t0
  or a2, a4, a2
  j L18
  addi t1, a0, 1
L18:
  sltiu s2, t2, 1190
  sltu a1, t2, s3
  sub s4, a3, t1
  addi a1, s2, -1864
  andi a1, s3, 429
  .word 0xffffffff
  csrr s2, minstret
  sltu a3, a2, a2
  addi a5, a3, 609
  mulh s4, a5, a0
  blt a0, a4, L19
  addi t1, t1, 20
  addi s4, a5, -25
L19:
  lhu a4, 164(gp)
  beq a4, t1, L20
  addi a0, a3, 62
  addi s4, a2, 32
L20:
  sltiu t2, s2, -1697
  bne a5, s4, L21
L21:
  addi a5, a4, -497
  xor a2, t0, t1
  sra s3, a0, a1
  add a3, a2, s4
  and s4, t1, t2
  add t1, a2, a3
  beq a0, t1, L22
  addi a5, a0, -12
  addi a4, a1, 10
L22:
  add s4, a5, t2
  xori a0, a2, 251
  sltu t0, a3, t1
  beq a1, a4, L23
  addi a2, s2, -35
L23:
  add s2, a3, s4
  add t2, a5, s3
  sra a4, a5, a2
  lb s2, 142(gp)
  sra a2, s3, s4
  sltiu s3, a5, -414
  sra a5, t1, t1
  sltu a4, a5, a4
  slli t1, s4, 26
  bltu t0, s3, L24
  addi t1, s3, 8
  addi s3, t2, 51
L24:
  xor t0, s2, a5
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

