  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1376288104
  li a1, -275391751
  li a2, -1483663703
  li a3, 224705241
  li a4, 141735448
  li a5, -822466358
  li t0, 1041102399
  li t1, 505758263
  li t2, 1511357338
  li s2, 316442082
  li s3, -1023425222
  li s4, -820487629
  li s9, 0x40000000
  add a0, a4, a1
  mulhu s2, s4, a1
  bltu s4, t1, L1
L1:
  slt a0, s2, a3
  srai s2, a0, 0
  j L2
  addi a5, t1, 1
L2:
  lhu a3, 86(gp)
  sll a4, s2, s3
  or s3, s2, s3
  j L3
  addi s4, s3, 1
L3:
  bltu a5, a3, L4
  addi a0, a4, 48
  addi a3, s3, 18
  addi a3, s3, -54
L4:
  lhu a0, 18(gp)
  bltu a3, a0, L5
L5:
  sltiu t0, a4, 1327
  sra t0, a1, s4
  sll t2, a5, a0
  or a5, a1, a1
  sw a4, 52(s9)
  sub s3, t2, s3
  slli a0, t2, 10
  slti t1, s2, 1089
  .2byte 0x0000
  and a5, t1, a0
  lh a1, 46(gp)
  add s3, s3, a1
  sub s4, a0, t0
  and a2, t0, t0
  slt a2, t1, a3
  srl a3, s2, t2
  sub s2, t0, t1
  andi t0, s4, -1258
  sw a5, 8(gp)
  lw s2, 176(gp)
  j L6
  addi a0, t2, 1
L6:
  slt a0, a3, t1
  divu a4, t1, a5
  beq s3, s3, L7
  addi s2, t2, -27
  addi s2, a0, -3
  addi s3, a4, 0
L7:
  lbu a2, 138(gp)
  lbu t1, 160(gp)
  add t0, t2, t2
  mulh a4, a0, t0
  ebreak
  csrr t1, 0x5c0
  divu a5, a4, a1
  j L8
  addi t0, s2, 1
L8:
  divu t0, a3, a4
  lhu s4, 218(gp)
  div t1, a2, t1
  slti t1, t2, -987
  xor t1, a5, s2
  sll a4, a4, a5
  xori s2, s2, -1736
  .2byte 0x0000
  xor s3, t2, a5
  and t1, s3, s3
  lw a4, 8(s9)
  lhu s4, 142(gp)
  div s4, a1, a1
  add a5, t1, t1
  slti s3, t0, 1671
  csrr a3, minstret
  sh a2, 28(gp)
  sw a3, 244(gp)
  mulhu s2, a5, t0
  .2byte 0x0000
  j L9
  addi t2, a3, 1
L9:
  sll s2, a5, a5
  or s2, a2, t2
  sltu t0, t2, a3
  .word 0xffffffff
  lh s4, 194(gp)
  and t0, a3, a1
  and a0, a4, t1
  beq a1, t2, L10
L10:
  j L11
  addi s4, a0, 1
L11:
  divu a2, a0, a1
  sltu t2, a1, a0
  j L12
  addi s2, t2, 1
L12:
  srai a3, t1, 30
  sra t1, a2, s3
  lbu a1, 22(gp)
  slti a2, t1, -777
  xor t2, a0, a2
  and a3, s4, a1
  slt t0, s4, s4
  sub a5, s4, t2
  j L13
  addi a5, a0, 1
L13:
  sh a3, 204(gp)
  xori a4, t2, 254
  ebreak
  add a2, a2, a3
  lh t0, 208(gp)
  mulh a1, s4, a1
  csrr a3, 0x5c0
  srli s2, t0, 28
  mulhsu a0, a1, t2
  sltiu a4, a3, 1027
  lh a3, 114(gp)
  sub t0, t1, t2
  .2byte 0x0000
  lb s4, 185(gp)
  add a3, t2, t0
  sw t2, 12(s9)
  sh a1, 208(gp)
  srl t2, a2, a1
  sw a3, 96(gp)
  lw a1, 148(gp)
  .2byte 0x0000
  bltu a5, a5, L14
  addi a2, s3, 5
  addi a0, a0, -11
  addi a4, t0, -58
L14:
  j L15
  addi t0, s4, 1
L15:
  .2byte 0x0000
  .word 0xffffffff
  sll t2, a4, a0
  xori s2, a3, -1448
  mulh s4, a3, a3
  sltiu s2, a1, 561
  sw a2, 216(gp)
  addi s3, a0, 1112
  add t0, a0, a1
  or a5, s3, t1
  sra t2, t1, a2
  sltu s3, t0, a1
  xor a0, a5, a1
  sltu t1, s3, t1
  xor t0, a4, t0
  srli s3, t1, 17
  sw a2, 48(gp)
  lh t2, 20(gp)
  blt a4, a4, L16
L16:
  csrr a2, minstret
  beq s3, s3, L17
  addi a0, s2, 50
  addi a4, a3, -49
L17:
  j L18
  addi a3, s4, 1
L18:
  bltu a3, s4, L19
  addi a5, s2, -59
  addi a3, a5, 58
  addi s4, s4, 61
L19:
  csrr s4, minstret
  bgeu s4, a4, L20
L20:
  sub t2, s2, a5
  mul a5, a1, t1
  srli a1, a3, 23
  add a2, a2, t0
  andi s2, a4, 1502
  xori t0, s4, 55
  sw t0, 12(gp)
  lw a5, 148(gp)
  xor t2, a0, a3
  j L21
  addi a2, a3, 1
L21:
  lhu a2, 168(gp)
  blt a5, s2, L22
  addi s3, a1, 6
  addi a5, a3, 42
  addi a2, a4, 51
L22:
  addi a1, a1, -375
  slt t2, s3, t2
  sh a5, 196(gp)
  sll a0, s4, t1
  add a2, a3, s4
  add s3, t0, s2
  xor t2, s2, a1
  lw s4, 36(s9)
  srai s4, a5, 22
  sub t1, t2, a2
  j L23
  addi s3, a0, 1
L23:
  ecall
  csrr a2, 0x5c0
  .2byte 0x0000
  andi t1, a0, 1527
  sw a0, 80(gp)
  ori a1, a1, -916
  sub t1, s4, t2
  or t2, a5, a3
  j L24
  addi a3, a2, 1
L24:
  sh a1, 106(gp)
  csrr a1, 0x5c0
  lbu t0, 102(gp)
  blt a0, t1, L25
L25:
  sltiu a3, a1, 1094
  or s2, a3, a0
  slt t1, t0, t2
  add a3, s4, a5
  srli a0, a3, 6
  addi a5, s4, -1012
  lw t2, 20(s9)
  sw t2, 120(gp)
  lw t1, 192(gp)
  ebreak
  or a2, a2, a1
  andi t1, a5, -292
  sra a2, a5, s3
  sw s3, 244(gp)
  lw t1, 36(gp)
  csrrw a0, mscratch, a3
  sw t0, 52(gp)
  sll s2, a4, t1
  sw a3, 4(s9)
  csrr a3, minstret
  sw a4, 24(s9)
  j L26
  addi s4, a4, 1
L26:
  slt a2, a2, a1
  bgeu t1, a0, L27
L27:
  or a3, a3, t1
  .word 0xffffffff
  andi s2, a3, 344
  xori a2, t1, 1354
  bge a5, a2, L28
  addi a4, a2, 25
  addi t0, a1, -2
  addi a5, s2, 53
L28:
  srai a2, a2, 24
  slt a0, a2, s3
  slt t1, a4, a1
  c.ebreak
  .2byte 0x0000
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

