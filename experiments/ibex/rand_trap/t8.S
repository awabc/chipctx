  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1342688909
  li a1, 2004944634
  li a2, -621413214
  li a3, -997341670
  li a4, -275177716
  li a5, 1768768914
  li t0, -297668102
  li t1, -1398923022
  li t2, 265429105
  li s2, -1771840445
  li s3, -1911321859
  li s4, -113111097
  li s9, 0x40000000
  sw t2, 16(gp)
  lw t0, 204(gp)
  andi t0, t2, -310
  addi a5, t2, 1889
  mul a5, s4, a1
  mulhsu s2, a4, a5
  srli a4, a1, 6
  sw s3, 56(gp)
  srl s2, s4, s3
  bne s4, a0, L1
  addi a4, s2, 19
L1:
  slt a3, s2, t1
  add t1, a2, a4
  slti a4, t0, 963
  rem t2, a3, a0
  srl t1, s3, t2
  or a1, a4, a2
  add s3, a3, s2
  and a5, a1, s3
  or s4, a5, a4
  divu a1, a4, a1
  sw a1, 48(gp)
  mul a3, a2, a1
  sltiu a4, a4, -1017
  sra a2, a2, a1
  sltu a1, a0, a4
  sltu s3, a0, a0
  beq s4, s3, L2
  addi a5, a4, 29
L2:
  lh s4, 94(gp)
  sw a1, 52(gp)
  lw a3, 128(gp)
  and s3, t0, s3
  sh a5, 172(gp)
  srl s3, a4, a5
  j L3
  addi a3, s2, 1
L3:
  srl t1, a0, t1
  sll t1, a5, t1
  sll t0, a5, s3
  csrrw a1, mscratch, s4
  srl a1, a1, s4
  bne s4, a0, L4
  addi s2, t0, 56
L4:
  sh s4, 174(gp)
  sw a4, 28(gp)
  mulhu t1, a5, s3
  sll t2, a4, t0
  sll t0, a2, t1
  j L5
  addi s4, t0, 1
L5:
  sll a4, a1, s3
  sra s2, a1, s2
  slt a4, t2, t1
  lhu s4, 180(gp)
  mulh t1, a3, s4
  j L6
  addi s2, s2, 1
L6:
  sw s3, 28(gp)
  lw a2, 56(gp)
  xori a0, s2, 557
  sltu a2, a3, t2
  or t0, s2, a1
  bltu a2, s4, L7
  addi t0, a4, -34
  addi s2, t0, 43
L7:
  ebreak
  mulhsu s2, a0, a2
  srl a1, a3, t0
  and a0, a3, a1
  srl t2, s2, s3
  bgeu s2, a5, L8
  addi a0, a5, 7
  addi a5, a3, -25
  addi a3, a2, -27
L8:
  sra t0, a3, t2
  sra s4, s3, a0
  sh t2, 144(gp)
  sw a3, 212(gp)
  lw s2, 136(gp)
  srli s3, a1, 28
  sra s4, a1, a1
  slti s3, t2, -1070
  slti a2, t0, 1125
  sll a5, s2, t2
  add a2, t0, a3
  lb a5, 80(gp)
  andi a4, s2, 1480
  blt s4, t0, L9
  addi a2, a2, -6
  addi a5, a4, 22
  addi t0, a4, -55
L9:
  or a3, a0, a1
  xor s4, s3, a4
  bgeu a1, a5, L10
L10:
  sw s4, 24(gp)
  j L11
  addi t0, a3, 1
L11:
  bge s3, t2, L12
  addi a3, a2, 60
  addi t2, a0, 0
  addi a0, a2, -12
L12:
  j L13
  addi a1, a1, 1
L13:
  lhu s2, 232(gp)
  blt a2, t1, L14
  addi s3, t1, 25
  addi s3, s2, 20
  addi a1, s2, -54
L14:
  c.ebreak
  srai t2, s2, 28
  addi s2, a3, -241
  sra a5, a1, a4
  sub a1, a4, t0
  bgeu a0, t1, L15
  addi s2, a3, 14
  addi t1, a0, -44
L15:
  or a4, a1, a1
  xor s2, t1, t1
  slt a0, a1, a3
  and a4, a4, a0
  lh t0, 10(gp)
  sll s3, a5, t2
  addi t0, a5, 114
  slt a1, s2, a1
  blt a4, t0, L16
  addi a3, t1, 24
  addi a4, a3, 57
  addi a0, t1, 24
L16:
  blt s4, a2, L17
  addi a2, a5, -3
  addi t1, a4, 7
  addi a0, a5, 48
L17:
  divu t2, t1, a4
  .word 0xffffffff
  and a1, s4, t1
  and a3, a3, s2
  slt a2, t2, s3
  lb a4, 146(gp)
  slt a3, a2, a1
  csrrw t0, mscratch, a5
  slt a3, a1, t1
  sltiu a1, a4, 1259
  xori t2, a0, 1273
  sra a5, a1, s2
  sw t0, 176(gp)
  sw a0, 216(gp)
  lw s2, 168(gp)
  and s3, a0, a0
  slli a2, a3, 5
  sw t1, 32(gp)
  ebreak
  sltu s4, a3, t1
  .word 0xffffffff
  remu s2, a5, s2
  c.ebreak
  csrrw s3, mscratch, t1
  sra a4, s4, a2
  .2byte 0x0000
  slt a1, t0, s4
  xor t0, t1, a5
  sub a4, s4, s2
  xor s4, a0, a4
  sw t0, 84(gp)
  lw a5, 200(gp)
  srli t1, a4, 16
  remu a1, a0, s4
  slli s4, s4, 5
  beq t1, a2, L18
  addi s4, a3, 22
  addi s4, s2, -45
L18:
  srl s3, t2, a2
  slti t2, a0, -543
  bltu s3, s3, L19
  addi a2, s2, 63
  addi a1, a5, -19
  addi s3, a1, 6
L19:
  xor a3, t0, s4
  ori t0, a5, 840
  lb s3, 155(gp)
  csrrw t0, mscratch, a4
  srli a1, a5, 1
  j L20
  addi t2, t1, 1
L20:
  andi a1, a5, 302
  ori s3, a0, 1945
  j L21
  addi t1, t0, 1
L21:
  sh s2, 16(gp)
  sll a1, t2, a1
  ebreak
  ebreak
  sub a1, a2, a1
  sltu t1, t1, s3
  sub a3, t0, a5
  or s4, t0, s3
  lw a3, 40(s9)
  bne t2, a3, L22
  addi s4, t1, -48
  addi t1, t0, 39
L22:
  sw a0, 128(gp)
  slt a0, a5, a4
  sb a4, 69(gp)
  xori t2, a4, -787
  sub a2, a4, a4
  sw a0, 136(gp)
  slli s3, a0, 15
  andi t0, s4, 2006
  or a2, t0, s2
  j L23
  addi t0, a0, 1
L23:
  and s3, s3, a3
  addi s4, s3, -1398
  and a3, t2, s2
  mulhsu a5, a5, t1
  slli t0, a0, 23
  sra t1, s3, t0
  rem a0, a4, s4
  sltiu a5, s2, 535
  slt a5, s2, a5
  or a1, a5, a5
  .word 0xffffffff
  srl a4, a2, a4
  c.ebreak
  sltiu a5, s2, 143
  .2byte 0x0000
  slt a1, a4, t2
  bgeu s2, s2, L24
  addi s2, a1, -43
L24:
  sltu s4, t0, t1
  sltiu t0, a1, -802
  or s2, a4, a0
  sub a1, s2, t2
  sw a4, 4(s9)
  sra t2, a5, a0
  srl s3, t0, a5
  sub t1, s4, s2
  addi t2, a0, -458
  xor t2, a2, a2
  sll t0, t0, s2
  sll t2, s3, a2
  div a3, s3, a4
  remu a1, a2, s2
  or a5, s4, s3
  slti s2, s3, -2035
  bge a4, s3, L25
  addi a2, s4, -13
L25:
  slt a4, a5, t0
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

