  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 306671827
  li a1, -305419184
  li a2, 335399608
  li a3, -1262298496
  li a4, 1345704537
  li a5, 1389803639
  li t0, -1459302929
  li t1, 88774231
  li t2, -739710141
  li s2, 2132696047
  li s3, -1956115428
  li s4, 1546879875
  sw t0, 132(gp)
  lw t0, 152(gp)
  lbu a2, 225(gp)
  andi s2, a0, -451
  cm.push {ra, s0}, -16
  addi a4, t2, 3
  cm.pop {ra, s0}, 16
  xori t2, t1, -1516
  sw t2, 112(gp)
  sltu a0, t1, a4
  sw a1, 196(gp)
  lw t2, 188(gp)
  cm.push {ra, s0-s2}, -16
  addi a2, a1, 3
  cm.pop {ra, s0-s2}, 16
  srl a3, a5, t0
  slti s3, a4, -587
  j L1
  cm.push {ra, s0-s1}, -16
  addi a4, t1, 1
L1:
  sw a2, 176(gp)
  lw a2, 112(gp)
  sll s4, a0, a5
  sltu a4, t1, t0
  slt t1, s3, a3
  cm.push {ra, s0-s4}, -32
  addi a4, t2, 3
  cm.pop {ra, s0-s4}, 32
  srli a2, t1, 25
  slt t2, s2, a5
  xori s4, a2, -1240
  cm.push {ra, s0-s2}, -16
  addi t0, a0, 3
  cm.pop {ra, s0-s2}, 16
  mulhu a0, a5, a1
  sra t1, t1, a2
  j L2
  addi t2, t1, 1
L2:
  cm.push {ra, s0-s1}, -16
  addi s4, t1, 3
  cm.pop {ra, s0-s1}, 16
  sw a2, 120(gp)
  lw t2, 16(gp)
  sb s2, 245(gp)
  bgeu t0, a3, L3
  addi a1, a0, -37
  addi a4, a2, 58
L3:
  sll s2, t0, a3
  or s2, a3, t0
  cm.push {ra, s0-s4}, -32
  addi s3, a4, 3
  cm.pop {ra, s0-s4}, 32
  lh t1, 106(gp)
  sw s3, 0(gp)
  lw a1, 208(gp)
  j L4
  addi s3, a3, 1
L4:
  blt a5, a4, L5
  addi t0, a3, 8
  addi t1, s4, 11
  addi t2, t1, 3
L5:
  sltiu s3, a5, 221
  srli t1, t1, 5
  sb a5, 207(gp)
  cm.push {ra}, -16
  addi t0, s4, 3
  cm.pop {ra}, 16
  sw a4, 164(gp)
  xor t0, s2, a5
  sw a2, 48(gp)
  lw a3, 24(gp)
  or s4, a1, t0
  rem t1, s2, a0
  sltu s2, a3, t2
  bgeu a0, s3, L6
L6:
  sltu a5, t0, a5
  sw a1, 176(gp)
  sub t2, t2, a5
  andi s2, a5, 1595
  lhu s2, 226(gp)
  slt t0, a5, t2
  srai a3, a1, 9
  or a2, s3, s3
  mul a5, t2, t0
  sw a4, 24(gp)
  lw a2, 48(gp)
  sw a2, 20(gp)
  lw a5, 216(gp)
  and a3, t1, a2
  andi t1, a5, -605
  sw a2, 200(gp)
  xori a1, a3, 498
  lhu t2, 176(gp)
  sw a3, 148(gp)
  lw s2, 80(gp)
  cm.push {ra}, -16
  addi t0, s4, 3
  cm.pop {ra}, 16
  rem t1, a1, s2
  sw a5, 96(gp)
  mul a0, a1, t0
  add t0, a5, a2
  addi s3, t1, -364
  srl a3, a3, a3
  sw s2, 12(gp)
  lw s2, 60(gp)
  sub a0, s3, a2
  lbu a1, 222(gp)
  sb t0, 86(gp)
  sh t1, 170(gp)
  sll s3, t1, t1
  sb a4, 90(gp)
  srai a2, a4, 19
  xor a1, t2, a1
  lhu a5, 132(gp)
  cm.push {ra, s0}, -16
  addi t2, t0, 3
  cm.pop {ra, s0}, 16
  lhu s3, 30(gp)
  xor a0, a3, a2
  j L7
  cm.push {ra, s0-s1}, -16
  addi t0, a2, 1
L7:
  lb a1, 237(gp)
  srl s3, a2, a0
  sw s3, 88(gp)
  lw t1, 240(gp)
  and t1, s2, t0
  srai a4, a3, 22
  sw t2, 76(gp)
  cm.push {ra}, -16
  addi s4, a5, 3
  cm.pop {ra}, 16
  srai s3, a5, 3
  addi a1, s4, -1003
  or a0, a5, t0
  sw s3, 44(gp)
  lw s2, 184(gp)
  bgeu a4, a2, L8
  addi s3, t0, -15
L8:
  lb s4, 79(gp)
  srl t2, s2, t1
  bgeu a1, t2, L9
  addi s2, s2, -31
L9:
  or t0, t1, a1
  cm.push {ra, s0}, -16
  addi t1, a2, 3
  cm.pop {ra, s0}, 16
  ori s3, a3, 402
  sw a0, 212(gp)
  lw a2, 0(gp)
  slti a4, t2, -1655
  addi a4, t1, 1376
  andi a1, a1, -1447
  bltu a1, a0, L10
  addi s2, t1, -43
  addi t0, a1, 40
L10:
  j L11
  cm.push {ra, s0-s1}, -16
  addi a3, t0, 1
L11:
  srai s2, s4, 26
  and s3, a2, t1
  srl t1, s2, t1
  slti s4, t2, -1858
  remu a5, s3, s4
  slti a3, a3, -733
  mul a0, t2, s2
  or t0, a4, a2
  slt t1, a5, a0
  sra a0, a2, s3
  srai a5, a0, 22
  and a2, a4, a0
  sw a3, 240(gp)
  sll a5, t2, t0
  sw t0, 52(gp)
  lw a4, 184(gp)
  slli t0, t1, 10
  sw a5, 100(gp)
  lw t2, 216(gp)
  lh a0, 82(gp)
  andi a1, t0, -1414
  srli a0, t2, 5
  cm.push {ra}, -16
  addi s4, s3, 3
  cm.pop {ra}, 16
  sra s3, a2, a2
  sltiu s4, t2, 1419
  lhu t0, 118(gp)
  sh t1, 66(gp)
  bgeu s4, a0, L12
  addi a3, a1, 36
L12:
  sw a0, 116(gp)
  lbu s2, 251(gp)
  cm.push {ra, s0}, -16
  addi s3, a2, 3
  cm.pop {ra, s0}, 16
  xori t1, t2, -1289
  xor a1, s4, a1
  xor s4, s4, a5
  mulhu a2, a5, s2
  lh a0, 60(gp)
  cm.push {ra, s0-s4}, -32
  addi s2, a0, 3
  cm.pop {ra, s0-s4}, 32
  sub a3, t1, t1
  xor a5, s3, s3
  bgeu a0, t1, L13
L13:
  sw a0, 208(gp)
  lw a0, 156(gp)
  blt s3, a5, L14
  addi t1, s4, 21
L14:
  sltiu a4, s4, 805
  lh t2, 192(gp)
  slli t0, a2, 9
  cm.push {ra, s0-s2}, -16
  addi s2, a2, 3
  cm.pop {ra, s0-s2}, 16
  bne t0, a4, L15
  addi a3, s3, -32
  addi a0, a0, -21
L15:
  div t2, a2, a0
  ori t1, a5, -1458
  sub a5, a1, s3
  lhu a3, 120(gp)
  sw s3, 24(gp)
  slti s4, a5, -1591
  slti t1, t1, 1946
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

