  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 189963082
  li a1, 446333181
  li a2, 1449418665
  li a3, -1141039821
  li a4, -101562192
  li a5, -1500591035
  li t0, 579222143
  li t1, 99562544
  li t2, 1036168857
  li s2, -1872470703
  li s3, 391269738
  li s4, 1569927520
  srli s4, t0, 25
  sh t1, 186(gp)
  srl t1, a3, a4
  bge t0, t2, L1
  addi t2, s2, 40
  addi s2, a3, 22
L1:
  lbu a0, 83(gp)
  j L2
  cm.push {ra, s0-s1}, -16
  addi t2, s2, 1
L2:
  sw s2, 144(gp)
  lw s3, 244(gp)
  j L3
  addi t1, a1, 1
L3:
  xori a2, a0, 1353
  j L4
  addi a0, s2, 1
L4:
  ori s2, a5, -116
  cm.push {ra}, -16
  addi a4, a0, 3
  cm.pop {ra}, 16
  sw a3, 148(gp)
  sll a0, a5, a5
  cm.push {ra, s0-s4}, -32
  addi t0, t0, 3
  cm.pop {ra, s0-s4}, 32
  addi s2, s3, 174
  ori s4, s4, 1535
  cm.push {ra, s0-s1}, -16
  addi t2, a4, 3
  cm.pop {ra, s0-s1}, 16
  add t0, s2, a5
  addi s2, s3, 675
  srai s3, a5, 17
  lh a0, 10(gp)
  sltu t1, a4, s2
  ori a5, a2, 115
  slti t0, a1, -972
  andi a3, s3, 637
  sub t0, s3, s4
  or a5, a5, s3
  sltiu a2, a1, -262
  cm.push {ra}, -16
  addi t1, a4, 3
  cm.pop {ra}, 16
  and a3, a5, s2
  j L5
  addi a5, s3, 1
L5:
  slti a2, t0, 173
  srli s3, t0, 26
  add t0, a2, a3
  srai s2, t2, 14
  slt t1, s3, s4
  cm.push {ra}, -16
  addi t2, a5, 3
  cm.pop {ra}, 16
  j L6
  cm.push {ra, s0-s1}, -16
  addi a4, a1, 1
L6:
  cm.push {ra, s0-s2}, -16
  addi s4, t2, 3
  cm.pop {ra, s0-s2}, 16
  mulh a0, t1, s4
  add a4, a3, s3
  mulh t0, a0, s2
  addi a4, t2, 834
  and a1, t2, a1
  sra a4, a2, a0
  sw a0, 124(gp)
  lw t0, 216(gp)
  and a5, a0, a0
  add a0, a1, t1
  j L7
  cm.push {ra, s0-s1}, -16
  addi a1, t2, 1
L7:
  srl a1, a5, t0
  sw a4, 168(gp)
  lw a5, 64(gp)
  mulh s4, s4, t0
  rem a0, a5, t1
  sw s2, 24(gp)
  lw a0, 252(gp)
  bge t0, s4, L8
  addi a0, a3, -9
  addi t2, a4, -46
  addi t0, a3, 45
L8:
  slt a0, a5, a5
  bgeu a1, t1, L9
L9:
  cm.push {ra, s0-s2}, -16
  addi s4, s3, 3
  cm.pop {ra, s0-s2}, 16
  lbu s4, 52(gp)
  sh a2, 198(gp)
  rem s2, a1, s3
  add a0, a5, a1
  j L10
  addi s3, t1, 1
L10:
  mulhsu a1, a0, s2
  add s4, a1, t2
  mulhsu s2, a2, a1
  cm.push {ra, s0-s4}, -32
  addi s3, a3, 3
  cm.pop {ra, s0-s4}, 32
  lh t0, 202(gp)
  mulhsu a1, t0, t2
  cm.push {ra, s0-s2}, -16
  addi t0, s4, 3
  cm.pop {ra, s0-s2}, 16
  sb s3, 247(gp)
  sw a2, 252(gp)
  cm.push {ra, s0}, -16
  addi t2, t1, 3
  cm.pop {ra, s0}, 16
  slt a3, a2, s2
  ori a3, s4, 1336
  sw s2, 108(gp)
  lw s2, 136(gp)
  srai t0, a3, 23
  sra t1, a2, t0
  lh a3, 14(gp)
  cm.push {ra}, -16
  addi a1, t0, 3
  cm.pop {ra}, 16
  srai a3, a3, 4
  cm.push {ra, s0-s1}, -16
  addi a4, a3, 3
  cm.pop {ra, s0-s1}, 16
  add s2, s4, s3
  cm.push {ra, s0-s1}, -16
  addi a4, a2, 3
  cm.pop {ra, s0-s1}, 16
  sub a1, s4, a1
  sra a4, a0, a5
  sw a5, 12(gp)
  lw s3, 220(gp)
  slti a1, a3, 1965
  ori t2, a5, -1424
  sb t1, 128(gp)
  divu s4, a5, s3
  bgeu s3, s3, L11
  addi a1, a5, -35
  addi s3, t1, 26
L11:
  sltu a4, s3, s4
  bgeu s3, s4, L12
  addi a2, a5, 52
L12:
  sltu t2, a2, a5
  xori a4, s3, 1903
  addi a2, s4, -564
  bge s2, s4, L13
  addi a1, a4, 5
  addi t0, a0, -30
L13:
  slt t2, a4, a3
  slti a5, t0, -1481
  slti a1, a2, -1232
  lbu s2, 94(gp)
  srl t0, s3, s4
  bltu a2, s2, L14
  addi t0, a3, -21
L14:
  div a3, a4, a5
  sll t1, t0, t0
  remu s2, a4, s3
  cm.push {ra, s0-s2}, -16
  addi s3, s4, 3
  cm.pop {ra, s0-s2}, 16
  add a3, s4, s3
  and s3, a3, t1
  mulhsu t1, a3, a3
  sub t2, s3, t1
  remu s3, a2, a2
  blt a0, a0, L15
  addi t2, a1, 63
L15:
  divu a5, a5, a5
  lbu a2, 17(gp)
  or a5, a3, a1
  addi a3, t1, -1699
  xori a3, s4, 2024
  slli a1, t2, 31
  xori t1, t1, 1543
  sll a0, s4, a4
  j L16
  addi t1, t2, 1
L16:
  sll a0, a3, a4
  and t1, t2, a3
  slt a2, s2, t0
  sltu a0, a2, a1
  add t1, a2, a0
  sltiu a5, t0, -1630
  add a0, t0, t1
  cm.push {ra, s0-s2}, -16
  addi a3, a3, 3
  cm.pop {ra, s0-s2}, 16
  slli a2, a5, 22
  cm.push {ra, s0-s1}, -16
  addi s2, a0, 3
  cm.pop {ra, s0-s1}, 16
  or t1, a4, t1
  divu a0, a5, s3
  addi a0, s3, -2019
  and s3, a1, a0
  divu t1, a0, a3
  sll t1, a5, t1
  cm.push {ra, s0-s4}, -32
  addi a0, t0, 3
  cm.pop {ra, s0-s4}, 32
  sw a1, 92(gp)
  slt t0, t2, a5
  lbu t0, 197(gp)
  xori a2, a5, -169
  ori s4, t1, -658
  rem s2, s4, s4
  cm.push {ra}, -16
  addi a0, a2, 3
  cm.pop {ra}, 16
  bgeu s4, s3, L17
L17:
  slti s2, s3, -1654
  ori s4, s3, -2035
  sltu t0, a1, a5
  andi t1, a1, -77
  sb s3, 5(gp)
  slt a3, a3, t2
  andi s2, a5, 1781
  sltu a1, a0, a1
  sub a1, a3, a4
  sltu t0, a3, s3
  sll t1, s3, s4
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

