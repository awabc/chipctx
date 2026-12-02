  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 285922386
  li a1, 501152055
  li a2, -1354074674
  li a3, 287317377
  li a4, 828247304
  li a5, 863408926
  li t0, 1389494165
  li t1, 785032895
  li t2, -28355091
  li s2, 1821307931
  li s3, -1000138242
  li s4, 1757412518
  li s9, 0x40000000
  slti a4, a3, -1512
  sw a2, 148(gp)
  lw a3, 52(gp)
  sw a1, 24(s9)
  sltu a4, a2, t2
  sll a1, a2, t2
  sll t1, a1, a4
  sltu t2, a2, s4
  mulhu a4, s2, a2
  srai s3, s4, 3
  xor a0, s4, t0
  sll a0, a2, t1
  xor t0, s3, t2
  bge a1, a5, L1
  addi a5, s4, -17
L1:
  addi a1, s2, 557
  andi t1, a5, -390
  lbu a1, 64(gp)
  or t1, t2, a0
  ori t0, a4, 1264
  sw s4, 88(gp)
  j L2
  addi a4, a3, 1
L2:
  or a5, a0, s3
  add t2, a5, t0
  sh a5, 214(gp)
  .word 0xffffffff
  xor a1, s3, t0
  srl s2, t0, a5
  ori a4, t0, 245
  or s4, s3, a3
  lhu s2, 200(gp)
  sb a2, 97(gp)
  slt s4, s3, s3
  add a4, a2, a2
  srai s4, a2, 11
  xor a5, t0, s4
  sw t1, 188(gp)
  lw a3, 168(gp)
  j L3
  addi a2, t2, 1
L3:
  .2byte 0x0000
  .2byte 0x0000
  blt s3, t1, L4
  addi s3, a0, 63
L4:
  sub a0, a2, s3
  sra a1, s4, a5
  bgeu s2, a2, L5
  addi s3, a4, -11
L5:
  addi a2, s4, -2002
  j L6
  addi s3, a4, 1
L6:
  addi t0, t2, -792
  slt a5, s2, t0
  div s4, t0, t2
  sw s4, 216(gp)
  slli a4, a1, 26
  sw a3, 56(gp)
  lw s2, 220(gp)
  addi t1, a2, -581
  sra a5, a2, s2
  rem t2, t0, a1
  sltu t0, a5, a3
  sw t2, 188(gp)
  ori t2, a4, 1299
  sra a4, s4, a2
  xor a2, a5, s3
  ebreak
  bne a3, s2, L7
L7:
  addi a2, t0, 1589
  bgeu s4, a0, L8
  addi s4, s4, -60
L8:
  srai s3, s2, 14
  slli a5, s3, 18
  mulh t1, s2, a3
  sll s3, a0, a3
  sub s2, a0, s4
  xor t1, a2, s3
  blt t0, a2, L9
  addi a4, a1, 34
  addi a1, a0, 23
L9:
  sw a3, 64(gp)
  lw t0, 36(gp)
  j L10
  addi a1, s4, 1
L10:
  bltu t2, t2, L11
L11:
  blt a1, s3, L12
L12:
  ecall
  and s4, a2, t2
  sw t1, 12(s9)
  mulhu s2, a4, t1
  xori a4, t0, 1780
  addi a1, a5, 536
  sll a2, a1, t0
  or t2, a5, s4
  and a3, s3, t0
  j L13
  addi t2, t1, 1
L13:
  csrrw s2, mscratch, t2
  srli a4, s2, 10
  sra t2, a0, a5
  sw s2, 124(gp)
  lw a1, 64(gp)
  j L14
  addi t0, a4, 1
L14:
  j L15
  addi a3, t1, 1
L15:
  xor a2, s4, s4
  sltu t2, a5, a0
  sw t1, 36(gp)
  lw a5, 52(gp)
  xor t0, t1, s2
  bltu t1, t0, L16
  addi t0, a1, 0
L16:
  slti s2, s4, 748
  sltu a3, s3, t2
  sll s4, s4, s4
  xor t1, s3, a1
  mul a1, s3, a0
  j L17
  addi a4, a1, 1
L17:
  blt a4, t2, L18
  addi t2, a2, 3
L18:
  lhu s2, 48(gp)
  xor a2, t1, a0
  sw t1, 196(gp)
  sra a1, s2, s2
  srl t2, t1, a1
  xori t1, s3, 1977
  sra t0, a1, t1
  sw a4, 16(gp)
  lw s3, 84(gp)
  bltu s3, s2, L19
L19:
  lbu t1, 182(gp)
  sra s3, t2, t1
  rem a2, a0, a4
  xor a2, s4, t0
  csrr a3, 0x5c0
  srli t2, s4, 16
  bltu a0, a2, L20
  addi s4, a0, -15
  addi t1, a2, -31
  addi a0, s3, 60
L20:
  lhu t0, 32(gp)
  sub a4, a2, a5
  j L21
  addi a3, a1, 1
L21:
  bgeu a0, a2, L22
  addi a2, a0, 30
  addi a4, t1, -54
  addi a3, a0, 40
L22:
  slt a2, s2, a5
  andi a2, s4, 1691
  ori t2, a4, 94
  slti a1, s4, -347
  ecall
  xor a2, s2, a0
  bgeu t2, t0, L23
  addi a1, a1, 8
L23:
  slti s2, a2, 2003
  sw t1, 252(gp)
  lw a5, 176(gp)
  or t1, a4, s4
  sra s4, s4, a4
  srli a4, t0, 15
  csrr a5, minstret
  sh a3, 96(gp)
  sltiu a1, t0, -1986
  mul t2, a3, s3
  xor t0, a3, a5
  j L24
  addi s4, a0, 1
L24:
  mulhsu a3, s2, a1
  sw a4, 16(gp)
  sltu s3, s2, t2
  sra s2, a5, t2
  or a2, t1, a2
  bne a2, a4, L25
  addi s4, a0, -14
  addi a2, t1, -13
L25:
  xor a3, s4, s2
  mulh s3, t0, a1
  mulhsu a1, a0, a2
  xori t2, s3, -1929
  ecall
  xori a1, t2, -212
  sll a2, s4, a2
  bge s4, t2, L26
L26:
  sub t0, t0, t1
  lh s2, 150(gp)
  sw t2, 248(gp)
  blt s4, s3, L27
  addi a2, t2, -17
  addi a5, t2, 44
L27:
  lhu s4, 116(gp)
  slti s4, t0, -1006
  and t2, t1, t1
  srai a5, a4, 27
  .2byte 0x0000
  sltu s2, t2, t0
  sll t2, a5, a0
  sw a2, 240(gp)
  slti t0, a1, -966
  xori a4, a3, 1253
  bge a0, s2, L28
  addi s3, t1, -13
  addi a3, a5, -3
  addi a3, t0, 35
L28:
  xor t2, t0, a1
  srai a2, s3, 15
  .2byte 0x0000
  c.ebreak
  sra s4, t2, a1
  ecall
  sw a2, 16(gp)
  srai a2, a3, 0
  mulhu s2, a2, a2
  sub a1, t0, a4
  addi t2, s3, 1192
  add s4, a2, t0
  sltu s3, a4, a5
  and s4, a4, a4
  remu a5, s2, t2
  srai t2, a2, 12
  j L29
  addi t0, a1, 1
L29:
  srl a2, a1, s2
  bge s4, a3, L30
  addi t0, a4, 54
  addi s4, t2, 28
  addi a4, s2, -19
L30:
  or a4, a1, a4
  addi a3, s2, 670
  csrr a3, minstret
  div s3, t0, a2
  andi a5, t1, 496
  sb a0, 64(gp)
  sltiu t1, t1, 542
  blt s2, t0, L31
  addi s4, a1, 37
  addi t0, a4, -14
L31:
  remu a3, a1, a2
  and s2, s2, a0
  remu a2, t1, a5
  lbu a5, 132(gp)
  add a1, a5, a2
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

