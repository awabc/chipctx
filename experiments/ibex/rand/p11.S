  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -147531839
  li a1, 375314994
  li a2, 51147202
  li a3, 1258326099
  li a4, -1743226477
  li a5, -844385151
  li t0, 2071004980
  li t1, 1996119480
  li t2, 121896630
  li s2, -1891713581
  li s3, -154900306
  li s4, 1470713325
  mul s3, a4, t1
  lbu t1, 208(gp)
  cm.push {ra, s0-s1}, -16
  addi a1, s4, 3
  cm.pop {ra, s0-s1}, 16
  beq a4, a0, L1
L1:
  addi a4, t0, -2044
  srl a0, t1, t0
  sltiu s2, s3, 162
  xori a4, a5, -1082
  add s4, a1, a0
  srai t1, a2, 12
  xori a3, s4, 1095
  xor t0, a3, a0
  j L2
  cm.push {ra, s0-s1}, -16
  addi s2, a4, 1
L2:
  addi s2, s3, -1704
  cm.push {ra}, -16
  addi a3, t1, 3
  cm.pop {ra}, 16
  beq a4, t0, L3
L3:
  add s2, s3, a3
  sw s2, 64(gp)
  slli s2, a2, 9
  sltiu a3, s2, -494
  srl s3, t2, a3
  cm.push {ra}, -16
  addi s2, a1, 3
  cm.pop {ra}, 16
  or a0, t2, a4
  lh t0, 250(gp)
  mulhsu s4, a1, a2
  slli s3, s2, 17
  sub a3, s4, a0
  add t1, a3, a0
  and a5, t2, s2
  slt a2, t1, a5
  sw s2, 8(gp)
  lw a2, 180(gp)
  lh a0, 38(gp)
  sub a4, a5, a2
  add t2, a5, s4
  cm.push {ra, s0}, -16
  addi s4, s4, 3
  cm.pop {ra, s0}, 16
  bgeu a5, a1, L4
  addi a1, t0, -57
  addi t1, s2, -61
  addi s2, s3, 33
L4:
  addi a0, s2, -1306
  sw t0, 168(gp)
  lw a4, 232(gp)
  slti t2, a1, -1804
  andi a1, t1, -1124
  srli s2, s3, 0
  andi a2, s3, -659
  bge s3, t1, L5
  addi a5, t0, 0
L5:
  srl t0, a3, a3
  and a5, a3, a2
  srli a0, s4, 10
  srl t1, a4, a3
  ori t2, t1, 1658
  addi a0, a4, 254
  mul a4, s3, s2
  sw t1, 12(gp)
  sub a2, a0, s3
  sltiu s3, t2, 972
  cm.push {ra, s0-s2}, -16
  addi s3, a3, 3
  cm.pop {ra, s0-s2}, 16
  slt s4, a0, t1
  lhu a2, 176(gp)
  lb t2, 81(gp)
  j L6
  cm.push {ra, s0-s1}, -16
  addi s4, a3, 1
L6:
  cm.push {ra, s0-s2}, -16
  addi t0, a2, 3
  cm.pop {ra, s0-s2}, 16
  sltu a0, t0, t2
  sw a5, 164(gp)
  sub s4, s3, s4
  slt t0, a1, a4
  cm.push {ra}, -16
  addi a5, a4, 3
  cm.pop {ra}, 16
  ori a1, a0, 1404
  beq a0, a3, L7
  addi a0, a2, 21
  addi s3, a2, 56
  addi a2, t2, 48
L7:
  cm.push {ra}, -16
  addi t1, s2, 3
  cm.pop {ra}, 16
  blt t2, t2, L8
  addi t2, t2, 1
L8:
  ori t0, s2, -892
  cm.push {ra, s0-s2}, -16
  addi t2, a4, 3
  cm.pop {ra, s0-s2}, 16
  add t2, a1, t2
  sw t2, 204(gp)
  lw a0, 60(gp)
  srai s4, a2, 29
  xori t0, a4, 1990
  sll t0, t1, t2
  xor t0, s2, a0
  and a0, a0, a3
  sll s3, a4, a5
  sltu t1, a1, t1
  or t2, s2, a4
  lhu t0, 210(gp)
  sw a3, 108(gp)
  lw t2, 68(gp)
  and s4, s3, a5
  andi a5, a3, -1255
  sub a3, a2, s4
  slt a1, t0, t0
  bgeu a3, t0, L9
L9:
  sll s2, s3, a5
  slt t2, s3, a5
  cm.push {ra}, -16
  addi a3, a1, 3
  cm.pop {ra}, 16
  sltu t2, s2, t2
  slli a3, a2, 11
  j L10
  addi a4, s3, 1
L10:
  sub s3, t1, a1
  ori t1, t0, 1475
  add a5, a0, s3
  j L11
  cm.push {ra, s0-s1}, -16
  addi a2, t0, 1
L11:
  addi a3, s2, -1922
  xori a1, s4, -484
  mulh a5, a4, a4
  blt t0, a2, L12
  addi t0, a2, 39
  addi a3, s4, -17
L12:
  sub a5, a4, t1
  add a5, s3, s2
  or s3, a4, a5
  sw a2, 36(gp)
  lw s2, 252(gp)
  sw a1, 8(gp)
  lw s4, 52(gp)
  sh t1, 24(gp)
  sw a1, 128(gp)
  lw a0, 172(gp)
  mulh t2, t0, t2
  sw a1, 20(gp)
  lw s3, 80(gp)
  slti a2, t1, -1569
  slti t1, t0, 1217
  sw t2, 244(gp)
  div a4, s3, s4
  and a3, s2, a0
  ori s3, t0, 1210
  or s4, a5, a1
  addi t1, a4, -1242
  cm.push {ra, s0}, -16
  addi s4, t1, 3
  cm.pop {ra, s0}, 16
  sw a0, 212(gp)
  lw a1, 104(gp)
  j L13
  cm.push {ra, s0-s1}, -16
  addi a5, t2, 1
L13:
  slti s3, t0, 99
  sw t0, 68(gp)
  lhu a3, 158(gp)
  sw a4, 96(gp)
  bgeu a3, t2, L14
  addi s3, a0, -49
L14:
  sltu a4, t0, a0
  sub a3, t2, a4
  bne a2, t2, L15
  addi t1, t1, 26
  addi a3, a5, 23
L15:
  srli a2, a1, 13
  andi s4, a4, 974
  slt s2, a5, a4
  blt t0, s3, L16
L16:
  slli a5, a1, 27
  div t1, s3, t1
  bne a1, a4, L17
L17:
  lb t1, 167(gp)
  cm.push {ra, s0-s1}, -16
  addi a3, a5, 3
  cm.pop {ra, s0-s1}, 16
  xori a1, a5, 239
  andi a4, t1, 1225
  cm.push {ra}, -16
  addi s4, t2, 3
  cm.pop {ra}, 16
  sltiu a5, a0, 1192
  sw s4, 188(gp)
  mulhu s2, s2, a2
  or t1, a4, a0
  div t2, a2, s2
  cm.push {ra, s0-s4}, -32
  addi s3, t0, 3
  cm.pop {ra, s0-s4}, 32
  mulh t2, a1, a5
  add a1, a5, a1
  sw a1, 216(gp)
  lw a2, 112(gp)
  srli t2, a5, 22
  xori a5, s3, 1950
  mul s4, a1, s4
  xori s3, a5, -1317
  cm.push {ra, s0-s4}, -32
  addi t2, s3, 3
  cm.pop {ra, s0-s4}, 32
  xori a0, a1, -851
  and a2, s3, t0
  ori t0, t0, 196
  cm.push {ra}, -16
  addi a0, t1, 3
  cm.pop {ra}, 16
  xori a2, a2, -1908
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

