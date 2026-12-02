  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1559102680
  li a1, -236441853
  li a2, 1023479955
  li a3, -1514950554
  li a4, 1252288471
  li a5, 988969565
  li t0, -1650250909
  li t1, -1382694188
  li t2, -1175154573
  li s2, -1473578164
  li s3, -1209725110
  li s4, -946323554
  li s9, 0x40000000
  li s10, 0x1ffffc
  or a3, s3, s3
  sw t2, 84(gp)
  lw t0, 24(gp)
  sra a3, t2, s2
  bne a4, t2, L1
  addi a5, a1, -30
  addi t1, t0, 55
L1:
  lhu a3, 198(gp)
  sb a0, 242(gp)
  srai s4, s3, 0
  slt s3, s4, s4
  lw a2, 2(s10)
  j L2
  addi s2, t0, 1
L2:
  slt s3, t2, a1
  ebreak
  mulh s4, a3, a5
  ebreak
  blt a4, s4, L3
  addi a0, s2, -62
  addi t1, s3, 41
L3:
  or a0, s2, a5
  j L4
  addi a0, t1, 1
L4:
  xor t0, a2, s3
  sub s3, a3, a0
  bge t0, a4, L5
  addi a0, t0, 61
L5:
  remu s4, a2, a3
  srli a4, s4, 6
  slli t2, a2, 11
  slt a4, t1, a0
  slt s2, a0, s2
  xor a0, a2, s2
  sw s2, 172(gp)
  lw t0, 8(gp)
  addi s4, a5, 666
  lbu s3, 23(gp)
  andi a1, a3, -1793
  bge t1, a2, L6
  addi t2, s3, -50
  addi t1, a0, 24
L6:
  lw s3, 0(s9)
  ecall
  sltiu a1, s2, 1581
  sh a5, 214(gp)
  add t1, s3, a5
  andi a2, a2, -1152
  and a0, s3, t2
  bgeu t1, s4, L7
  addi t1, s2, -18
  addi t2, a3, 55
L7:
  rem a5, a5, t1
  sub a2, a3, a2
  addi s3, a4, -418
  add a3, t2, s4
  sltu a5, a5, a5
  and a0, t0, s4
  sltiu t0, t0, -852
  xor t0, a3, t1
  sra s3, t2, a5
  csrr a4, 0x5c0
  addi s2, s4, 1146
  sltu t1, a3, s4
  sltu t2, a4, a1
  ori a3, t2, -1272
  xor t1, a5, a1
  mulh a5, a3, a1
  sll s4, t2, a5
  j L8
  addi s3, s2, 1
L8:
  sw t2, 52(gp)
  lw a3, 160(gp)
  ebreak
  sw a5, 0(s9)
  sub t2, s2, a2
  mulhsu a0, a0, a0
  sll s2, a0, a5
  andi t1, s3, 1336
  sub a4, t0, s3
  rem t1, s4, s4
  xor s2, a5, a0
  sw a0, 108(gp)
  lw a3, 100(gp)
  srai t0, a2, 6
  xor a5, t1, a5
  sltu s4, s3, a5
  slt a1, t0, a1
  sb t2, 26(gp)
  xor a4, a4, s2
  slt a0, a4, t2
  sw a5, 3(s10)
  srl a0, t2, s3
  j L9
  addi t1, a3, 1
L9:
  lh a2, 3(s10)
  sw s3, 140(gp)
  sra t1, a4, s2
  srl t2, s4, t1
  lh s3, 118(gp)
  srai t1, s2, 5
  slt s4, t2, a2
  or t2, a4, t2
  sltu t1, t1, s4
  sh a1, 40(gp)
  sra t0, a3, s3
  j L10
  addi s2, a0, 1
L10:
  slli a3, s4, 4
  ori s4, s4, 7
  xor t0, t2, a1
  slt t0, s2, a0
  lw s3, 2(s10)
  sltiu a4, s3, -915
  sub t2, t1, t1
  beq a5, t2, L11
  addi s2, a4, 44
  addi a5, s3, 36
L11:
  ebreak
  sw a4, 0(s9)
  bge a3, a5, L12
  addi a1, a5, -35
  addi a3, a3, -53
  addi s4, s3, 4
L12:
  csrr a3, minstret
  remu s4, s4, s2
  lh a0, 198(gp)
  sltiu t0, t0, -586
  sra s4, a4, a4
  beq s2, t1, L13
  addi s2, a2, -7
  addi a0, a3, -32
L13:
  add a1, t1, s3
  sll t2, a2, s4
  j L14
  addi s3, t1, 1
L14:
  .2byte 0x0000
  sltiu s2, a3, 60
  blt a5, a3, L15
L15:
  ecall
  sll t2, a4, t2
  sltiu a3, s4, -40
  div t0, s4, a0
  beq a0, t1, L16
  addi t1, a2, -53
  addi a0, s2, 43
  addi s3, s2, -43
L16:
  bne a2, a1, L17
  addi t2, a3, -34
  addi t0, s3, 32
  addi a0, a2, -26
L17:
  mulhu t2, s3, a1
  ebreak
  sw s3, 0(s9)
  ori s3, a4, 760
  sw a5, 60(gp)
  lw a1, 184(gp)
  sh a0, 3(s10)
  beq a4, a1, L18
  addi a5, a4, -4
L18:
  sra a5, a1, s3
  ebreak
  sw t1, 0(s9)
  srli a4, a4, 1
  sh a2, 10(gp)
  or s2, a0, s4
  bge a5, a1, L19
L19:
  or a0, t2, a5
  ecall
  sltiu s4, a5, -123
  remu t0, a2, a0
  sll t0, t0, t0
  bge a2, s3, L20
L20:
  srl t2, a0, t0
  j L21
  addi a1, a5, 1
L21:
  bltu s3, a3, L22
  addi a5, t2, -27
L22:
  bne t2, t0, L23
  addi a3, a0, -60
L23:
  .word 0xffffffff
  sltu t1, t1, a5
  sltu a3, a0, a1
  bgeu a2, a0, L24
  addi s3, t0, -27
  addi a1, s2, -41
L24:
  slli t0, a5, 1
  csrrw a5, mscratch, t1
  sw a0, 100(gp)
  lw a4, 144(gp)
  mulhu a0, t2, s3
  sh a0, 52(gp)
  sltiu a4, s3, 784
  sltu a0, a1, s4
  sltu a5, t0, s4
  addi a3, a5, -1036
  sltiu s4, s4, 54
  sub s3, s3, a5
  bltu a3, s2, L25
  addi a1, a1, 55
  addi t0, a3, -63
L25:
  .word 0xffffffff
  lw s3, 2(s10)
  bge s4, t0, L26
  addi a4, t0, 37
  addi a1, s3, 48
L26:
  xori t2, a2, -138
  sltu s2, s4, s2
  j L27
  addi a4, a4, 1
L27:
  sw a1, 200(gp)
  lw t0, 96(gp)
  ori s4, s2, -62
  and a5, a0, a0
  addi a1, a4, 1117
  csrr a2, minstret
  mulh a1, t1, s4
  sra a1, s3, t0
  srl s4, s3, t0
  sw s2, 232(gp)
  lw a5, 112(gp)
  mul a2, t0, a4
  lh a1, 3(s10)
  sub s4, a5, t1
  bge t1, a0, L28
  addi a5, s2, 53
  addi a2, t2, -58
L28:
  sub s3, s3, t1
  andi t2, a3, -1418
  sub t0, a4, s4
  slt a0, t0, a3
  mul s2, s2, s3
  .word 0xffffffff
  lw s4, 2(s10)
  ebreak
  sw a4, 0(s9)
  xori a1, s3, 935
  lw t2, 1(s9)
  bge s3, t2, L29
  addi t2, s2, 18
  addi a5, t0, 30
L29:
  or s3, a5, s3
  srl t2, a2, a3
  srl a1, t1, a4
  sub s3, t2, a1
  lh a4, 64(gp)
  xori a1, s3, -169
  slti s3, t1, -643
  csrr a2, 0x5c0
  add t2, s2, s3
  bgeu a5, a2, L30
  addi t2, a2, -57
L30:
  sltu t0, s4, t2
  add a0, t2, a3
  andi t0, a3, 104
  or s4, a2, t1
  sw t2, 96(gp)
  lw s4, 88(gp)
  lw s4, 2(s10)
  and t2, s3, a2
  bgeu a2, t1, L31
  addi a5, a5, 35
  addi a1, s2, -5
  addi t2, s3, -18
L31:
  sltiu s4, t0, -139
  sw a4, 144(gp)
  lw a4, 192(gp)
  sw a1, 244(gp)
  sll s4, t1, s4
  sb t2, 220(gp)
  slti a0, t2, -503
  sub a3, a3, a3
  xori t2, a0, -238
  ori a5, s4, -856
  xor s2, t1, a2
  sra a1, a4, a3
  sb a5, 144(gp)
  sll a5, a0, a4
  and a5, t0, s4
  addi a3, a5, -1383
  and a5, s3, t1
  .2byte 0x0000
  and a4, a4, s2
  and s4, t2, a3
  srl t2, a0, s3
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

