  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1382782102
  li a1, -1023827911
  li a2, -2145543544
  li a3, -544772047
  li a4, 1160241785
  li a5, -976254300
  li t0, 1296717143
  li t1, 781906281
  li t2, 797531995
  li s2, 1478681337
  li s3, -1747473626
  li s4, 1289704459
  bne s4, a1, L1
  addi a1, a0, -13
  addi s3, a5, 60
L1:
  cm.push {ra, s0-s4}, -32
  addi a3, t2, 3
  cm.pop {ra, s0-s4}, 32
  cm.push {ra, s0}, -16
  addi a0, s3, 3
  cm.pop {ra, s0}, 16
  sw a5, 60(gp)
  lw a4, 100(gp)
  or s3, a4, a4
  andi a3, a2, -1946
  sll a2, a0, s3
  div s3, s2, s2
  andi t2, t0, 1955
  srl t0, s2, s4
  sltu t1, a3, a1
  lbu t1, 39(gp)
  addi a4, s4, -474
  bgeu t1, t1, L2
  addi a0, a0, -33
L2:
  slt a5, a3, a4
  srli t2, a4, 31
  sra t1, s3, t1
  sra t0, t1, a4
  xori s3, a2, 129
  andi t0, t1, 334
  mulhu s2, t1, a0
  sll s2, a1, s3
  andi t1, s2, -784
  cm.push {ra, s0-s4}, -32
  addi s2, a0, 3
  cm.pop {ra, s0-s4}, 32
  srli t1, a3, 23
  cm.push {ra, s0-s4}, -32
  addi s3, s3, 3
  cm.pop {ra, s0-s4}, 32
  addi a0, s3, -1185
  sub t1, t1, s4
  sw t2, 40(gp)
  lw s4, 132(gp)
  cm.push {ra}, -16
  addi s3, t1, 3
  cm.pop {ra}, 16
  bge a3, t1, L3
  addi t1, t2, 6
  addi t1, s4, -48
  addi a4, a5, 9
L3:
  ori a0, a1, 244
  sll t1, t0, t1
  or a1, a3, s2
  divu a0, s4, a2
  sltiu a0, s4, 1499
  sltiu a1, a2, -1114
  xori a2, t1, -1433
  and a5, t2, a0
  mulhu a2, a2, a4
  mulhu t0, a3, a3
  slti a2, a5, -2009
  blt t0, a3, L4
  addi t2, t1, -62
  addi t0, t2, -30
  addi s4, a3, 31
L4:
  and a2, a2, a2
  xori a0, a0, -1563
  sll s4, t2, a1
  sw t2, 208(gp)
  lw a0, 148(gp)
  add a1, s4, s2
  sub s3, t1, a1
  lhu a2, 14(gp)
  cm.push {ra, s0-s1}, -16
  addi t0, s3, 3
  cm.pop {ra, s0-s1}, 16
  slt a3, a3, s3
  beq a4, s2, L5
  addi t2, s4, 20
  addi t2, a1, -56
L5:
  addi s4, a1, 904
  cm.push {ra}, -16
  addi a5, t0, 3
  cm.pop {ra}, 16
  addi a0, a0, 1924
  sltu a4, a1, s3
  sw a2, 212(gp)
  lw a3, 124(gp)
  cm.push {ra, s0-s4}, -32
  addi t0, s2, 3
  cm.pop {ra, s0-s4}, 32
  mulhu t1, a4, a4
  sub a0, a3, t1
  bltu a1, a0, L6
  addi a1, a2, 36
L6:
  srli t2, s4, 13
  j L7
  addi t0, a2, 1
L7:
  j L8
  cm.push {ra, s0-s1}, -16
  addi a5, t0, 1
L8:
  or s2, s3, a5
  srl a4, a2, a1
  sw s3, 96(gp)
  lw a3, 64(gp)
  bltu t2, a0, L9
  addi a5, a5, 35
  addi a4, s3, -47
  addi a4, a2, -54
L9:
  and s2, s2, s4
  beq a1, s4, L10
L10:
  cm.push {ra, s0-s1}, -16
  addi s3, a1, 3
  cm.pop {ra, s0-s1}, 16
  andi s4, a3, -201
  sw s4, 56(gp)
  and a3, s2, a5
  cm.push {ra, s0-s1}, -16
  addi s3, a4, 3
  cm.pop {ra, s0-s1}, 16
  bge s3, a0, L11
  addi a5, a0, -62
  addi a4, s4, -39
  addi t0, s2, 22
L11:
  sll a5, a2, a2
  lbu t1, 9(gp)
  cm.push {ra, s0-s1}, -16
  addi a2, a1, 3
  cm.pop {ra, s0-s1}, 16
  sra a2, s3, t2
  or t1, a1, t0
  blt t1, a5, L12
  addi a4, t2, 5
  addi t1, t2, -53
L12:
  mul a3, s3, s2
  div t1, t2, t2
  or a0, a5, a0
  mul a3, a2, a4
  or a4, s4, a5
  lh a2, 46(gp)
  mulhsu a5, a2, t1
  slli t2, s2, 5
  cm.push {ra, s0}, -16
  addi a0, s2, 3
  cm.pop {ra, s0}, 16
  sw a3, 28(gp)
  lw a4, 128(gp)
  rem s3, a5, a4
  bgeu t2, t0, L13
  addi a4, a0, 17
L13:
  bgeu a0, a1, L14
L14:
  and t0, t2, a1
  lbu a5, 136(gp)
  sltiu t0, t0, -1410
  bgeu t1, t1, L15
  addi a4, a3, -61
  addi a0, t2, 33
L15:
  add a4, s3, s3
  add a2, t2, a1
  sltiu t1, a3, 210
  beq a2, a1, L16
  addi s2, a5, 43
L16:
  cm.push {ra, s0-s2}, -16
  addi t1, s2, 3
  cm.pop {ra, s0-s2}, 16
  slli s2, t1, 7
  sltu a2, t0, a3
  slti s2, s3, -470
  rem a3, s4, a0
  add s2, s4, a1
  cm.push {ra, s0-s1}, -16
  addi a5, t1, 3
  cm.pop {ra, s0-s1}, 16
  cm.push {ra, s0-s1}, -16
  addi t0, t0, 3
  cm.pop {ra, s0-s1}, 16
  mul s2, a5, s2
  ori s2, a2, 1820
  sll t1, s2, a2
  mulh s3, t1, a5
  srai t1, a0, 4
  slli s3, a0, 22
  cm.push {ra, s0-s4}, -32
  addi a2, a2, 3
  cm.pop {ra, s0-s4}, 32
  add s2, s2, a1
  sltiu s3, a3, 15
  bge t2, a4, L17
  addi s4, a0, 24
  addi t0, a4, -20
L17:
  srai a5, a0, 13
  sub a0, a0, t1
  mulhsu t1, a5, t1
  add a2, a1, a3
  cm.push {ra, s0-s1}, -16
  addi a4, t0, 3
  cm.pop {ra, s0-s1}, 16
  srai a2, a5, 17
  j L18
  addi s4, t2, 1
L18:
  srl t2, a0, s3
  sw s3, 40(gp)
  lw a0, 96(gp)
  remu a1, t2, s2
  cm.push {ra, s0}, -16
  addi s3, a2, 3
  cm.pop {ra, s0}, 16
  bne a3, a5, L19
  addi a2, s2, -63
  addi a0, a4, -38
L19:
  sltiu a3, s3, 1335
  remu t2, s3, s2
  and s2, t2, a2
  lb a3, 144(gp)
  xori t0, s3, -287
  sll a3, s4, t0
  bgeu a5, a5, L20
  addi t0, t0, 27
  addi t2, t0, 9
L20:
  blt s3, s2, L21
  addi s2, t1, -20
L21:
  sw a2, 112(gp)
  lw a0, 236(gp)
  sw t2, 28(gp)
  beq t1, t0, L22
  addi a5, a2, 10
  addi t2, a0, 5
L22:
  blt a4, s3, L23
L23:
  beq s2, a5, L24
L24:
  sub s2, a3, a3
  ori a0, s2, -398
  cm.push {ra, s0-s4}, -32
  addi s2, t0, 3
  cm.pop {ra, s0-s4}, 32
  bgeu a0, a2, L25
  addi t2, a3, 10
L25:
  sll a2, s2, a5
  and a3, a2, a1
  mulh t2, t1, a0
  sll t2, a0, a5
  xori a4, t2, 1418
  slti s3, t1, -26
  slt s4, a1, t0
  ori s2, t2, -631
  or a1, a1, a3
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

