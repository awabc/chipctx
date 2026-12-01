  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -544121104
  li a1, -1552461398
  li a2, -2119845296
  li a3, 11948934
  li a4, -1800387369
  li a5, -519606845
  li t0, 966648405
  li t1, -1472498778
  li t2, -1125229012
  li s2, -1670967639
  li s3, 388387290
  li s4, -896883309
  sb t0, 136(gp)
  sltiu a5, a0, -2005
  j L1
  cm.push {ra, s0-s1}, -16
  addi a0, t0, 1
L1:
  add s4, a1, s2
  sll s2, a3, a3
  add a1, a2, t2
  mulhsu s2, t1, t2
  addi t0, a3, -858
  add s2, s4, a0
  xor s3, s2, a2
  sh a0, 206(gp)
  sll t2, a0, s4
  j L2
  addi t2, s2, 1
L2:
  sll a5, a1, s2
  srai t0, a3, 1
  xori s2, a5, -1133
  sub t1, a4, a5
  addi a4, a1, -1840
  ori t2, t0, -15
  mulhsu a1, t0, s3
  slt t0, t2, a5
  sltiu s3, a4, 73
  sub a2, a4, a2
  sw a0, 228(gp)
  lw a0, 196(gp)
  and a0, a5, a4
  srai a4, a2, 18
  lbu a1, 72(gp)
  div t0, s2, a2
  beq t1, a5, L3
L3:
  sub a2, a2, s3
  and a3, a0, a3
  srli s2, t2, 5
  slt t1, s2, a4
  sltu s3, a0, s2
  cm.push {ra, s0-s4}, -32
  addi t2, a4, 3
  cm.pop {ra, s0-s4}, 32
  div a1, s3, s2
  sub a3, s4, a2
  sra t1, t1, a0
  cm.push {ra, s0-s4}, -32
  addi s4, a0, 3
  cm.pop {ra, s0-s4}, 32
  sll a3, t1, a3
  bge s2, s2, L4
  addi a0, s2, -43
L4:
  sw t0, 32(gp)
  lw s3, 16(gp)
  sw a1, 12(gp)
  lw a2, 240(gp)
  mulh t1, a0, s4
  xori a5, a0, -831
  cm.push {ra, s0-s1}, -16
  addi t1, a2, 3
  cm.pop {ra, s0-s1}, 16
  sb a2, 113(gp)
  sub a1, a1, s3
  sltiu s4, a0, -405
  addi s3, a1, 52
  bge a3, a0, L5
  addi s2, a0, -38
  addi t2, t0, -50
L5:
  cm.push {ra, s0}, -16
  addi t1, a5, 3
  cm.pop {ra, s0}, 16
  sw a4, 152(gp)
  lw s3, 92(gp)
  cm.push {ra}, -16
  addi t0, a0, 3
  cm.pop {ra}, 16
  sltu t1, a3, t0
  xori s2, a5, -337
  sltu a4, t1, t1
  cm.push {ra, s0}, -16
  addi t1, t1, 3
  cm.pop {ra, s0}, 16
  andi a0, a5, 553
  divu a3, a3, s4
  sw s3, 172(gp)
  cm.push {ra, s0-s2}, -16
  addi s2, s3, 3
  cm.pop {ra, s0-s2}, 16
  add t2, a5, a1
  lbu t0, 165(gp)
  div t1, s4, a0
  cm.push {ra}, -16
  addi a3, a1, 3
  cm.pop {ra}, 16
  cm.push {ra, s0}, -16
  addi a5, a0, 3
  cm.pop {ra, s0}, 16
  xori s4, a1, 1191
  slti s2, t2, 879
  xori a4, a3, -554
  beq s2, a2, L6
  addi s3, a0, 7
  addi t1, t2, 45
L6:
  cm.push {ra, s0}, -16
  addi a1, a4, 3
  cm.pop {ra, s0}, 16
  mulhu t1, s3, a3
  sltiu s4, s3, -1632
  mulhu a5, a0, s2
  mulhu s3, a1, t1
  xori s4, t2, -274
  mul s3, s2, t0
  j L7
  cm.push {ra, s0-s1}, -16
  addi a0, s4, 1
L7:
  or t0, t1, t0
  divu a2, s2, a1
  and a3, t1, t2
  blt s3, t2, L8
  addi a2, a0, -50
L8:
  lh s2, 172(gp)
  sh a4, 18(gp)
  sltiu a3, t1, -1705
  andi a2, s2, 1076
  j L9
  cm.push {ra, s0-s1}, -16
  addi t2, a2, 1
L9:
  cm.push {ra, s0-s2}, -16
  addi a2, a4, 3
  cm.pop {ra, s0-s2}, 16
  beq s3, s2, L10
  addi t2, a4, 0
  addi a5, s2, 24
  addi t2, a0, -14
L10:
  sh t2, 158(gp)
  sub a0, a3, t1
  and a4, a3, a0
  lb t0, 178(gp)
  mul a2, t2, s3
  or a3, a1, a0
  sll s4, t1, a5
  rem s4, a1, a1
  lhu a2, 78(gp)
  mulhsu t0, a5, s4
  cm.push {ra, s0-s4}, -32
  addi a5, s4, 3
  cm.pop {ra, s0-s4}, 32
  cm.push {ra, s0-s1}, -16
  addi a0, a2, 3
  cm.pop {ra, s0-s1}, 16
  slt a4, a4, t0
  sltiu a1, a0, -223
  addi a5, t1, 1292
  mulh s4, a2, a1
  bge a5, t0, L11
L11:
  andi a1, t0, 1810
  add a0, a3, a4
  mulhsu s2, s2, a0
  ori a1, t0, -523
  cm.push {ra, s0-s1}, -16
  addi a1, t2, 3
  cm.pop {ra, s0-s1}, 16
  or s4, t0, a2
  xori a4, s3, 524
  cm.push {ra, s0-s4}, -32
  addi t2, t1, 3
  cm.pop {ra, s0-s4}, 32
  mulh s4, t1, a1
  xori s4, a5, -716
  sw s2, 248(gp)
  mul a1, s2, t2
  lhu t1, 40(gp)
  lb t2, 3(gp)
  divu t1, t2, a5
  bgeu s4, a5, L12
  addi a5, t1, -44
  addi a5, s4, 8
L12:
  cm.push {ra}, -16
  addi s2, a4, 3
  cm.pop {ra}, 16
  sw a1, 208(gp)
  lw t1, 148(gp)
  bne t2, a0, L13
  addi s3, a1, -47
L13:
  sra s3, a4, a0
  cm.push {ra, s0}, -16
  addi a0, t1, 3
  cm.pop {ra, s0}, 16
  sub a1, a4, a1
  blt a4, s3, L14
  addi a3, a3, -14
  addi t1, s2, -15
L14:
  xori s4, s3, -38
  andi a1, a4, -542
  bne s2, t0, L15
  addi t1, a1, -37
  addi s2, t0, 36
  addi t2, a5, -30
L15:
  sub a3, a5, t2
  sra a0, a5, s2
  cm.push {ra, s0-s2}, -16
  addi s3, a3, 3
  cm.pop {ra, s0-s2}, 16
  remu s3, a0, s3
  sll s2, a5, a2
  and a3, a4, s2
  slti a1, a0, -806
  bne s3, s4, L16
L16:
  sw a2, 140(gp)
  lw t0, 244(gp)
  slt a2, a4, a1
  add t1, t2, a4
  sltiu a1, s2, 263
  sw a3, 84(gp)
  lw a0, 180(gp)
  cm.push {ra, s0-s1}, -16
  addi a4, a3, 3
  cm.pop {ra, s0-s1}, 16
  sb a3, 98(gp)
  bge a0, s4, L17
L17:
  j L18
  addi s4, s3, 1
L18:
  bltu s3, a4, L19
L19:
  andi a3, s3, -1288
  sra a3, a5, a0
  bgeu s4, s2, L20
  addi s2, a5, -39
  addi t2, a4, 1
L20:
  sub a0, a5, s4
  j L21
  addi a5, s4, 1
L21:
  cm.push {ra}, -16
  addi s2, a3, 3
  cm.pop {ra}, 16
  divu t0, a0, s4
  lhu a2, 234(gp)
  srai s4, s2, 31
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

