  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1248648639
  li a1, 1939553512
  li a2, -709963691
  li a3, -651533376
  li a4, -1513687630
  li a5, 683988189
  li t0, -170271147
  li t1, 2095282335
  li t2, 481115418
  li s2, -1070148385
  li s3, 1844303561
  li s4, -1647322913
  bge a2, s4, L1
  addi s2, t2, 32
  addi s2, a4, -33
  addi s2, t0, 27
L1:
  sub a4, s2, a2
  mul t0, a5, s2
  mulhu a3, a0, s2
  slti s4, t0, -681
  sw s4, 36(gp)
  lw a1, 156(gp)
  srl a3, s3, a5
  andi a1, a1, 1527
  j L2
  addi a5, a1, 1
L2:
  sll a3, a3, a1
  xor t2, a3, s2
  slt a1, t1, s3
  mulhu t1, a0, s2
  add a2, a3, s2
  sw a5, 176(gp)
  lw t1, 4(gp)
  sub s3, t0, a5
  sub a4, a1, a4
  beq a0, s3, L3
L3:
  sltiu a1, s3, 1577
  xori s3, t1, -2030
  and a2, a4, t1
  add a3, a1, s4
  addi t0, s2, 1364
  sra t1, s4, s4
  divu t0, a0, s4
  sw s2, 236(gp)
  mulhu s3, a1, s4
  lbu a1, 33(gp)
  xor t1, t0, t2
  sra t1, a5, a1
  div s3, s3, s4
  sh a5, 170(gp)
  sltu a3, t1, a4
  ori t1, t0, 579
  sub s2, a0, a3
  xori s4, t0, 1825
  blt t0, s4, L4
  addi s2, a0, -45
  addi t1, a0, 56
L4:
  and t1, a2, t1
  slt t0, a3, a1
  srl a2, a4, a3
  lhu s2, 80(gp)
  add a1, a0, t1
  add a5, t1, t1
  sltiu a5, a2, -2025
  j L5
  addi t1, s4, 1
L5:
  sw s2, 128(gp)
  lw t2, 232(gp)
  sll t0, t1, a5
  sw a3, 148(gp)
  srl t1, a5, t1
  sw a2, 64(gp)
  lw a2, 60(gp)
  slt s4, t0, a2
  sltiu a4, t0, -1579
  slt s4, a2, a5
  bltu s2, s4, L6
L6:
  sb t2, 43(gp)
  andi s2, a0, -342
  srai a1, s3, 29
  sw s3, 196(gp)
  div a2, t2, t2
  or a1, t2, a3
  sra a4, a0, a3
  or a3, t0, a3
  slti s2, s2, 232
  slt a1, t2, t0
  sh t1, 24(gp)
  mul a1, t2, a5
  and s3, a5, a2
  remu s3, s4, s3
  mulhsu a2, a2, a4
  lhu a3, 32(gp)
  sra a4, a2, a5
  sh a3, 194(gp)
  andi a4, a3, -1561
  xori a0, t2, 1628
  sb t2, 70(gp)
  sll a3, a1, a2
  sub s3, a4, a4
  sltu s4, a3, t2
  sltu a3, a2, s2
  sw s3, 208(gp)
  xor s4, t1, t2
  xori s2, t2, -1404
  xori a0, s4, -233
  slt a5, t0, a4
  srli t1, s2, 14
  mulhsu a5, t0, a5
  or t2, a5, a2
  srli s2, t0, 16
  and a4, t0, t0
  add t2, t0, a4
  mulh a5, a5, a1
  sub s4, t0, a2
  and t1, s2, a2
  andi t0, t1, -162
  addi t0, a2, 608
  sll s2, a4, a4
  blt a4, s4, L7
  addi a5, a2, -22
L7:
  xori t0, s4, -598
  bltu a5, a4, L8
  addi t0, t1, 29
L8:
  srl a0, t0, a3
  sub a1, t2, a2
  or t0, t2, a3
  ori a2, s3, 363
  sw s2, 44(gp)
  sltiu t1, t0, -1903
  srai t2, s2, 18
  sltu a2, t2, a5
  divu t1, s4, a1
  or t2, s2, a0
  sw a5, 84(gp)
  lw a4, 112(gp)
  sra a0, s4, s2
  or a5, a4, a5
  andi a1, a1, 195
  or a1, t0, s3
  sw s2, 124(gp)
  lw a4, 72(gp)
  ori t0, t0, 688
  ori t2, t0, 1069
  slli a2, a2, 25
  sub t0, a4, a1
  slli s2, a2, 27
  sub a3, t1, a1
  sll t2, a2, s2
  ori s4, a3, -1536
  or t2, a3, a4
  xor s3, t1, s3
  xori a4, t0, 1325
  slli a3, a5, 31
  andi a5, a0, 1950
  blt a1, t2, L9
L9:
  sll t2, s4, a3
  sll a4, t1, s3
  srli t1, a2, 4
  rem a4, a4, s3
  sub a3, a3, a4
  sra t1, a5, t1
  mul t1, t1, a0
  sltu a5, a0, a5
  sw t0, 152(gp)
  lw a2, 32(gp)
  addi a1, t0, 1294
  blt s3, a3, L10
  addi s4, s3, -42
  addi t0, a4, 11
L10:
  sll s2, a2, a1
  and t1, a3, t0
  mulhu a3, s2, a5
  j L11
  addi t1, a1, 1
L11:
  lhu s3, 230(gp)
  sh s3, 198(gp)
  sb t0, 122(gp)
  sw t0, 56(gp)
  lw a1, 192(gp)
  sub a5, s2, s2
  xori a1, s3, 1999
  addi a5, s2, -1499
  blt s4, s2, L12
L12:
  xori t2, t0, -1608
  rem a0, a2, a5
  rem t2, t2, a4
  sltiu s2, t0, 1723
  div t0, s2, a3
  div a3, a5, a3
  andi a0, t1, -1265
  srl a2, s4, s2
  lb a4, 102(gp)
  xor s3, a4, s3
  mulh a0, t2, a5
  add t1, s4, t1
  and s3, s4, a0
  mulhsu t0, a5, t1
  sltu a4, s2, a4
  bne a1, a2, L13
  addi s4, t2, -29
L13:
  srai t2, a2, 19
  ori t1, a3, -155
  or a3, t2, t1
  sltu t0, a2, s3
  addi a0, a1, -961
  bne t0, t0, L14
L14:
  sll a4, t1, a0
  or a3, a1, a4
  j L15
  addi a0, t1, 1
L15:
  sw a4, 200(gp)
  lw t2, 156(gp)
  xori a1, t2, 1431
  or t2, t1, s2
  srli a4, a2, 11
  sw a1, 208(gp)
  lw t1, 92(gp)
  lbu t0, 72(gp)
  sw a2, 88(gp)
  mulhu s3, a0, a4
  sll t0, a1, s3
  srai a2, t1, 25
  srai t0, a5, 5
  lb t1, 247(gp)
  sw a5, 120(gp)
  lw a3, 204(gp)
  xori a1, t2, -277
  sw t1, 148(gp)
  sltu a3, t0, a3
  xor a2, a2, a0
  mulh s3, a4, s3
  mulh s4, a1, s2
  lbu a4, 131(gp)
  sh a3, 100(gp)
  xor a2, a5, a1
  add s3, s4, a0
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

