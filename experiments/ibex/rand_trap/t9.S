  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1874977265
  li a1, -2145654257
  li a2, 1699244022
  li a3, -1273379331
  li a4, -16333316
  li a5, 2047791482
  li t0, -399322722
  li t1, 185820306
  li t2, -1774855733
  li s2, -2047858134
  li s3, -2135784112
  li s4, 31948058
  li s9, 0x40000000
  srl a1, t1, t0
  lb t1, 95(gp)
  sltiu a5, a0, 822
  slli t2, a4, 21
  ecall
  sll a4, a3, a2
  addi a5, a5, -313
  xor a1, a2, s3
  sw a0, 188(gp)
  sw t0, 8(s9)
  or s2, s2, a2
  addi t2, s2, -1395
  sra a2, a5, s4
  sw s2, 224(gp)
  lw t1, 60(gp)
  sub a0, t2, t2
  sltu s2, a1, s2
  csrr a1, minstret
  srli s4, t0, 24
  sub a3, a2, a4
  sw s3, 128(gp)
  lw a0, 20(gp)
  sw a3, 176(gp)
  j L1
  addi t1, a3, 1
L1:
  and a1, a5, s4
  sw a2, 216(gp)
  lw t0, 216(gp)
  sra t1, s4, s3
  andi t0, a4, 102
  sh a3, 218(gp)
  sb t2, 75(gp)
  rem a0, t2, a4
  slt a1, a1, s4
  sub a2, a0, a3
  sra a2, s4, t1
  sw s3, 192(gp)
  lb t2, 99(gp)
  sra a0, t1, s4
  srai t1, a1, 8
  sra t2, a5, a1
  addi a1, t2, 762
  sll t0, t1, t2
  slt s4, a4, s3
  andi t0, a0, 1971
  remu a1, a1, a3
  sra a1, s3, a3
  sh s3, 172(gp)
  lh a1, 194(gp)
  lb s3, 99(gp)
  and a2, a3, s2
  sw s3, 160(gp)
  srai a4, s2, 30
  sltiu s4, a5, -1117
  sb s3, 192(gp)
  div s2, a4, a5
  sw t2, 56(gp)
  sw t2, 12(gp)
  mulhu t2, s3, a3
  xor a4, a0, s4
  bne a2, s3, L2
L2:
  xor a5, t1, a1
  sh a4, 248(gp)
  beq a5, s2, L3
  addi t2, a4, 56
  addi a5, s2, 15
L3:
  sra a1, a0, a4
  xori a4, a5, 1286
  sh s4, 218(gp)
  blt t1, a1, L4
  addi s4, a5, -25
L4:
  j L5
  addi s2, a2, 1
L5:
  sub a3, t0, s3
  sltiu a2, a4, -345
  slt t1, a0, s2
  srl s4, s3, a3
  remu t2, a4, s2
  sw a5, 208(gp)
  mulhsu a1, t2, a5
  or a1, t0, a0
  addi s4, s4, 250
  csrr a1, 0x5c0
  lbu a1, 202(gp)
  sub a5, s3, s4
  sw a1, 124(gp)
  lw t0, 84(gp)
  slti t0, a1, -184
  c.ebreak
  csrr a0, 0x5c0
  remu a1, t1, a0
  sltu t2, a5, t0
  sra a3, a1, a5
  sw s2, 96(gp)
  mulhu t2, t0, a0
  slti t2, t2, 712
  or a5, s2, s4
  and t0, a1, s4
  srli a3, t0, 1
  xori s2, a3, 291
  csrr a1, 0x5c0
  andi s3, t1, 1916
  andi a1, a2, 1491
  slli a1, a0, 23
  add t2, s4, a4
  lbu a0, 207(gp)
  bltu a4, t0, L6
  addi s3, s4, -46
  addi a2, s3, -49
  addi a4, a1, 17
L6:
  or s2, t1, s2
  add t2, a0, a2
  sw a3, 148(gp)
  addi s3, a4, 1564
  lw a2, 36(s9)
  lb a5, 55(gp)
  sw a2, 68(gp)
  lw a4, 68(gp)
  lbu t1, 157(gp)
  slli a4, a3, 6
  sw a4, 240(gp)
  c.ebreak
  blt t2, a5, L7
  addi a0, s2, 36
  addi a0, a1, 52
  addi t1, s3, -11
L7:
  bge a2, s3, L8
  addi a3, a1, -53
L8:
  lbu a3, 193(gp)
  bge a2, t2, L9
  addi s3, t1, 51
  addi t1, t1, -30
L9:
  add a4, a1, s2
  sub t1, s4, a0
  sw t2, 104(gp)
  .word 0xffffffff
  slti a3, a2, 461
  srai s2, s3, 20
  mulhsu a1, t2, a0
  sub a3, t0, a3
  sltu t0, s2, t1
  sub s2, a4, a4
  sltu t0, a4, s4
  and s2, a1, s4
  sltu t1, a0, a1
  sra a5, t1, a2
  xor s2, a5, a2
  mul a4, s4, a3
  divu a3, a0, s4
  slli s2, a5, 2
  xori a1, a0, -177
  sub a2, a2, t2
  addi a5, s2, -1006
  addi s3, t1, -1036
  j L10
  addi a5, a0, 1
L10:
  j L11
  addi t0, a5, 1
L11:
  xori s4, s2, 1239
  addi a3, a3, 951
  add a3, s4, a0
  srai a3, a1, 19
  xor a5, a5, a5
  sw t0, 8(gp)
  lw s3, 76(gp)
  slti a5, a0, -1939
  sltiu s3, t1, -2046
  c.ebreak
  andi a2, a2, 320
  csrrw a5, mscratch, t1
  csrr t2, minstret
  ecall
  ebreak
  sra t1, a0, s3
  srai a1, t0, 24
  remu t1, a2, s2
  sub a1, s2, t1
  sub a0, a5, s3
  sw s3, 240(gp)
  lw t2, 32(gp)
  slli t0, a1, 4
  xor a3, t1, a2
  add a2, s2, a3
  lh a2, 98(gp)
  slli a1, a1, 8
  ori a4, a4, 447
  or a0, s3, a5
  sll a3, a4, a4
  csrr t1, minstret
  sw t0, 76(gp)
  lw s4, 52(gp)
  j L12
  addi a4, a4, 1
L12:
  csrrw a0, mscratch, a0
  mul a4, a2, a4
  blt t2, t1, L13
L13:
  mulh a4, a1, a0
  sltu t2, a4, s3
  sw a2, 140(gp)
  mulhu s2, t1, t0
  addi a4, s3, 2013
  sh a2, 14(gp)
  srai s4, t1, 20
  add a0, a2, a4
  srl a1, a5, a4
  bne a3, a5, L14
  addi s2, a1, -11
L14:
  add t1, a2, s3
  slt s2, s3, s2
  j L15
  addi s4, t1, 1
L15:
  sltu t0, t1, t2
  csrr s4, minstret
  csrrw t2, mscratch, t1
  sltu t1, a2, s3
  mulh t1, s3, s4
  xor a2, s3, a2
  sw t0, 92(gp)
  sub a4, s4, t1
  sw a0, 192(gp)
  sll a4, s2, t1
  beq a0, a3, L16
  addi a3, s2, 2
L16:
  xor a0, s2, a2
  xori t1, a2, 1771
  or t1, t2, s2
  divu t1, s2, a3
  srl a4, s2, s3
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

