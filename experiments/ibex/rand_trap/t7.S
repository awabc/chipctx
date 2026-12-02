  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 826385290
  li a1, 87884503
  li a2, -316805062
  li a3, -663349345
  li a4, 1089526571
  li a5, 1053251217
  li t0, 1412333541
  li t1, -1957601451
  li t2, -1082784981
  li s2, -446404973
  li s3, 39641542
  li s4, 1473097621
  li s9, 0x40000000
  ori a5, a1, -1812
  srai a4, a2, 0
  xor a1, a2, t1
  sw a3, 160(gp)
  lw s4, 128(gp)
  sltu s2, t2, a3
  or a2, a3, s2
  and a1, a2, a4
  ori a1, t0, -1565
  xor s3, s2, a2
  sw a3, 116(gp)
  lw t1, 200(gp)
  sw s3, 68(gp)
  lw s4, 208(gp)
  rem s3, t0, s4
  sll s3, a2, s3
  xori s2, s2, 487
  sw s3, 144(gp)
  lw t2, 236(gp)
  mulh a5, s2, s2
  addi a4, s2, -483
  xor s4, t1, a3
  andi a3, a0, -1219
  bgeu a0, a3, L1
  addi a0, t2, 42
  addi a5, s4, 56
L1:
  mulh t2, t0, t1
  bge t1, t2, L2
  addi a4, t2, -6
  addi s2, a3, 39
  addi t1, s4, 49
L2:
  ori a4, t2, -1837
  divu t1, a1, s2
  sra a5, t2, t2
  sw a2, 44(gp)
  remu a4, s3, s3
  slli a1, s4, 0
  slt a0, s2, t2
  sll a2, t2, a1
  c.ebreak
  slt s4, s4, a3
  blt a1, t0, L3
  addi a5, s2, 41
  addi a2, s2, -49
L3:
  xor a2, t0, s3
  sll a3, s2, a4
  sw a3, 128(gp)
  addi a3, s2, 1409
  sra a4, t0, t2
  sh a0, 12(gp)
  sll s2, a0, a3
  srl s2, a2, a4
  xor a4, a4, a0
  divu a0, a3, s3
  j L4
  addi a5, s4, 1
L4:
  slti t0, a0, 488
  bne t0, a3, L5
L5:
  srl a5, a4, s4
  slti s3, a3, -1180
  slti a4, s3, -515
  j L6
  addi a0, a3, 1
L6:
  add a5, a5, s3
  sltu a3, s3, s4
  lw a5, 52(s9)
  c.ebreak
  srl t0, s4, s3
  slli a2, t1, 10
  or t2, a1, s4
  sll t0, a5, a3
  bgeu a3, a2, L7
  addi t2, t2, 21
  addi t2, a2, -9
  addi a2, a1, -51
L7:
  slli s3, a5, 30
  xori s2, a3, 386
  srli a5, a0, 1
  bltu a2, t1, L8
  addi a4, t0, 23
L8:
  sw a1, 4(gp)
  lw a2, 252(gp)
  lh t2, 244(gp)
  slt a4, t0, t1
  bne t2, t0, L9
  addi s4, a3, 18
  addi a4, a3, 48
  addi a3, t0, 12
L9:
  rem a0, a1, a5
  lhu a4, 148(gp)
  xori t1, a5, 1788
  addi a2, t2, 802
  sw a3, 44(gp)
  div a1, a1, t0
  sll t1, t0, a3
  srli a3, a4, 20
  srai t0, a5, 31
  srl a5, a1, a0
  sw t1, 12(gp)
  and a0, s4, a0
  lhu s3, 0(gp)
  or a3, t2, a0
  slli a0, a2, 12
  slt s2, t0, a1
  andi a0, s3, -1783
  .2byte 0x0000
  sltiu s2, a5, 446
  and a2, t2, a5
  lhu s4, 2(gp)
  sltiu t0, a3, -486
  slti a5, a3, -1411
  j L10
  addi s3, t2, 1
L10:
  or a4, s2, a5
  sll t2, a0, a5
  or t1, a0, a3
  or s3, a0, a5
  .2byte 0x0000
  mulh t2, a1, s3
  slt a5, a1, s3
  j L11
  addi t1, t2, 1
L11:
  divu a4, s4, s4
  bgeu a0, a5, L12
  addi t2, t0, -12
  addi t2, t1, 60
  addi t2, a4, 16
L12:
  divu a5, a3, a5
  lhu s2, 196(gp)
  sub a5, a4, s4
  addi a5, t0, 940
  lw t0, 56(s9)
  ebreak
  and t2, t0, a5
  add a3, s2, s4
  sltiu a5, t1, -1020
  slt s4, a0, s3
  or a1, s4, s2
  sb a0, 131(gp)
  bge a3, t1, L13
  addi a5, a1, -15
  addi t0, s4, 12
L13:
  add a3, s2, s2
  srl a3, a3, t2
  sltiu a4, a1, 817
  and a0, a4, a4
  sb a4, 155(gp)
  or a1, a0, s3
  srli t2, a5, 16
  sltiu s2, a0, 1028
  sra s2, t1, s4
  addi t2, s2, 2024
  j L14
  addi s3, a0, 1
L14:
  sub a3, t1, a4
  .2byte 0x0000
  sh a0, 60(gp)
  and a2, t0, s3
  beq s2, a1, L15
  addi a5, s2, 53
  addi a0, a3, 7
L15:
  slti t0, s4, 1453
  xor t1, a1, a0
  sw s4, 144(gp)
  ori a5, s4, 1935
  sltu a0, a1, t1
  mulhsu a0, a5, a4
  sra a0, a5, a3
  xor a2, a5, t2
  sltu a5, t0, t1
  xor a0, a3, t2
  srli a0, a5, 1
  csrr a3, 0x5c0
  slti a3, a4, -736
  sra s4, s4, s3
  csrr t2, 0x5c0
  mul t0, s3, t0
  mulhsu a1, t2, s2
  slli s3, a2, 5
  bgeu a1, t1, L16
  addi t1, a3, 7
  addi s2, s3, 59
  addi a4, a0, 41
L16:
  j L17
  addi a2, a4, 1
L17:
  c.ebreak
  add a0, t2, t2
  sw a3, 24(s9)
  and s4, s4, a3
  .2byte 0x0000
  bne s2, s3, L18
L18:
  xor t1, t1, a1
  srl a3, a5, a3
  or t1, a2, a4
  csrrw t1, mscratch, a5
  addi s2, a5, 965
  xor a5, t0, s3
  sw a1, 168(gp)
  lw t0, 176(gp)
  bne a3, t0, L19
  addi s3, a3, -9
  addi t2, s4, -35
L19:
  sh t1, 158(gp)
  sw a4, 132(gp)
  lw t1, 128(gp)
  xori s4, t0, -1750
  sub t1, t0, a1
  bne s2, a0, L20
  addi a5, s4, -22
  addi a2, a1, 12
L20:
  and a1, a1, a5
  addi a3, t1, -1405
  csrr t0, minstret
  add s4, s2, a5
  sra s2, t2, s3
  xori s4, s2, 1086
  ori a0, s3, 1421
  lhu a1, 160(gp)
  slli s2, a2, 31
  lbu t1, 18(gp)
  sw s4, 100(gp)
  lw s3, 20(gp)
  mul s4, s4, a5
  slli t1, t0, 15
  add t2, t0, s2
  sub s4, a0, a1
  sw t0, 4(s9)
  ori a3, a4, -1572
  sub a2, t2, s2
  xor a4, a3, t2
  xor a3, t0, a4
  sub t2, t1, s3
  sltu a1, s4, a2
  sb s4, 165(gp)
  sb t0, 200(gp)
  xor a2, a0, a3
  bge t1, a0, L21
L21:
  add a0, a3, t0
  add s4, a1, s4
  beq a1, s2, L22
  addi t2, s4, -34
L22:
  bgeu s4, s4, L23
  addi t0, s3, -44
  addi t0, s3, 9
L23:
  bne s2, a1, L24
  addi a1, t0, -60
  addi a1, a2, 10
L24:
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

