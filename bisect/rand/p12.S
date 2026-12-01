  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -109218082
  li a1, 714727545
  li a2, -1535019803
  li a3, -537925359
  li a4, 1332934744
  li a5, 435754673
  li t0, 249924358
  li t1, -257462711
  li t2, -1450550792
  li s2, 1743640679
  li s3, 1369322020
  li s4, 1470611294
  or a0, s3, t2
  srl t0, t1, a1
  cm.push {ra, s0-s4}, -32
  addi t2, a5, 3
  cm.pop {ra, s0-s4}, 32
  and s4, a0, t2
  rem a1, t0, s2
  lbu t1, 196(gp)
  xor s4, a1, a3
  sltiu a5, s4, 490
  sll a3, a5, a5
  rem t2, a2, a0
  beq a0, t2, L1
  addi s3, t0, -53
L1:
  andi s2, a1, -590
  xor a4, a0, t0
  slli s2, s3, 29
  xori a5, a4, 1892
  sll a2, t1, t2
  add s4, a3, s2
  cm.push {ra}, -16
  addi a5, a2, 3
  cm.pop {ra}, 16
  divu a3, s2, a1
  cm.push {ra, s0-s1}, -16
  addi t2, a2, 3
  cm.pop {ra, s0-s1}, 16
  cm.push {ra}, -16
  addi s3, a4, 3
  cm.pop {ra}, 16
  sra t2, t2, t1
  sw s3, 80(gp)
  lw a4, 20(gp)
  sra t2, s3, s4
  sh s4, 130(gp)
  lb s4, 136(gp)
  add a3, t0, t1
  mul s2, s4, a4
  andi s2, a1, 798
  cm.push {ra, s0-s4}, -32
  addi s3, s4, 3
  cm.pop {ra, s0-s4}, 32
  add s4, s4, a2
  bne t0, t2, L2
  addi a1, s4, 26
  addi a3, a4, 5
  addi s4, s3, 61
L2:
  sw a3, 200(gp)
  lw a1, 36(gp)
  ori a5, a1, -887
  lbu s4, 92(gp)
  sw a5, 12(gp)
  lw t0, 224(gp)
  srli a0, s3, 29
  add a5, a1, a3
  cm.push {ra, s0-s2}, -16
  addi a5, a4, 3
  cm.pop {ra, s0-s2}, 16
  sll t2, a2, t2
  slt t1, t0, s2
  j L3
  addi a3, t1, 1
L3:
  srl a3, t0, t2
  mulh t1, s3, a0
  mul s3, a4, a5
  ori t1, a5, -653
  xor a3, t2, a2
  srli t0, a5, 18
  andi s2, a5, 76
  sw s2, 208(gp)
  lw s3, 132(gp)
  xori t0, t1, -552
  xor a3, a4, a1
  divu a0, s3, s4
  cm.push {ra, s0}, -16
  addi a4, a2, 3
  cm.pop {ra, s0}, 16
  beq t2, a4, L4
L4:
  bgeu a2, a3, L5
  addi a3, a2, 15
  addi t2, a0, -38
L5:
  xori t1, t2, -1245
  remu s3, a2, t0
  sw a5, 196(gp)
  cm.push {ra}, -16
  addi a0, s4, 3
  cm.pop {ra}, 16
  cm.push {ra}, -16
  addi t1, a5, 3
  cm.pop {ra}, 16
  cm.push {ra, s0-s2}, -16
  addi s3, t0, 3
  cm.pop {ra, s0-s2}, 16
  cm.push {ra, s0-s1}, -16
  addi a5, a1, 3
  cm.pop {ra, s0-s1}, 16
  add a1, t0, a1
  bgeu a0, a1, L6
L6:
  sw t1, 104(gp)
  lw s2, 172(gp)
  xori t2, a5, -1334
  sw a0, 184(gp)
  lw a5, 60(gp)
  cm.push {ra, s0-s1}, -16
  addi s2, a2, 3
  cm.pop {ra, s0-s1}, 16
  srl a3, a1, t1
  lh t0, 194(gp)
  slti s2, s3, 914
  sltu a5, t0, a4
  div t2, s3, t1
  sltu t0, a1, a1
  sw a5, 76(gp)
  lw a2, 140(gp)
  ori a4, a5, 1719
  sll s2, t0, a3
  sw a5, 148(gp)
  lw s2, 200(gp)
  sub a5, s3, t2
  bne a1, a4, L7
  addi a1, s3, 15
  addi a2, t1, -6
  addi a4, a1, -5
L7:
  or a4, s3, a1
  sw s4, 232(gp)
  lw t1, 244(gp)
  ori t1, t0, -439
  slt t2, s4, t1
  sw s2, 172(gp)
  lw s4, 156(gp)
  srl a1, s3, a4
  lbu a4, 215(gp)
  addi a4, t0, -884
  or a1, t2, a4
  slt a1, t2, t0
  slli s2, a1, 14
  ori t2, a4, -503
  or a3, t2, a1
  sub t2, t2, t1
  srai t2, a2, 3
  ori a0, t1, 1229
  slt t2, t2, t1
  beq t0, t2, L8
  addi t0, a2, -58
  addi a5, a1, 6
L8:
  cm.push {ra, s0-s1}, -16
  addi a3, a4, 3
  cm.pop {ra, s0-s1}, 16
  beq t0, t2, L9
L9:
  j L10
  cm.push {ra, s0-s1}, -16
  addi s3, a5, 1
L10:
  and a1, a0, a1
  slt a2, a2, t2
  srl t2, a5, a3
  sltu a2, a4, t1
  slli a5, a2, 18
  addi t0, a3, 860
  ori a1, s2, 1350
  slti a0, s2, -1970
  add t2, a5, a2
  cm.push {ra, s0}, -16
  addi a3, t2, 3
  cm.pop {ra, s0}, 16
  cm.push {ra, s0}, -16
  addi a1, a1, 3
  cm.pop {ra, s0}, 16
  beq a5, a4, L11
  addi a3, a5, 17
  addi a5, a0, 16
  addi s3, s4, 58
L11:
  cm.push {ra}, -16
  addi a3, s2, 3
  cm.pop {ra}, 16
  lbu t1, 103(gp)
  cm.push {ra, s0-s1}, -16
  addi t2, t0, 3
  cm.pop {ra, s0-s1}, 16
  cm.push {ra, s0}, -16
  addi s3, a2, 3
  cm.pop {ra, s0}, 16
  mulh s4, t1, a2
  xor t0, a3, a2
  sw t1, 228(gp)
  lw a5, 220(gp)
  sw a2, 88(gp)
  sll t2, s4, a2
  sw a2, 116(gp)
  lw s3, 248(gp)
  bge a2, a1, L12
  addi a2, t1, -27
L12:
  cm.push {ra, s0}, -16
  addi t2, t2, 3
  cm.pop {ra, s0}, 16
  mulh s3, a4, a4
  slti t2, a4, -1806
  andi a0, t1, -410
  sw a2, 28(gp)
  and a1, s4, t2
  xori t2, a3, -1330
  rem a4, a1, a2
  sub a5, a0, a2
  xor a4, a5, a4
  lh a1, 86(gp)
  sw a1, 220(gp)
  beq a4, a5, L13
L13:
  ori a3, s4, 1876
  srli a0, a1, 0
  slt t1, t1, s3
  j L14
  cm.push {ra, s0-s1}, -16
  addi t0, s4, 1
L14:
  and a2, s2, t1
  lbu s4, 152(gp)
  sra a0, a3, a5
  andi a5, s4, -1506
  xori a1, s2, -2000
  ori a4, a5, 721
  andi a1, a5, 133
  sltu t0, a2, a3
  beq a3, a4, L15
L15:
  cm.push {ra, s0}, -16
  addi s3, s3, 3
  cm.pop {ra, s0}, 16
  sll a5, t2, a1
  sub t0, s2, a1
  j L16
  cm.push {ra, s0-s1}, -16
  addi t2, a5, 1
L16:
  sw t1, 216(gp)
  lw s4, 76(gp)
  xori a1, a0, -1578
  add s4, a3, a5
  cm.push {ra, s0-s2}, -16
  addi a2, t2, 3
  cm.pop {ra, s0-s2}, 16
  j L17
  cm.push {ra, s0-s1}, -16
  addi a5, a1, 1
L17:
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

