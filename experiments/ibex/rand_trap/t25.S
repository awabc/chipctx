  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 681188867
  li a1, -1414497816
  li a2, 1831807507
  li a3, -1132404503
  li a4, 485122693
  li a5, 1543517100
  li t0, 1805056913
  li t1, 39748143
  li t2, -227111196
  li s2, -1291606771
  li s3, -977851961
  li s4, -83668085
  li s9, 0x40000000
  li s10, 0x1ffffc
  sll a3, a0, t0
  xori a5, t1, 544
  ori t1, a1, 586
  sub a2, a5, t1
  srai t0, t0, 14
  sltiu a3, a1, -1823
  or t2, t0, a4
  slt s2, a5, t1
  slt a1, s4, a0
  slt t0, s2, a2
  and a5, a2, t2
  sltu a1, s4, s2
  or a1, t2, a4
  sb t2, 29(gp)
  lw a3, 2(s10)
  sub a4, t1, t0
  blt s3, t1, L1
  addi t1, a1, 55
  addi a4, a3, -9
  addi s4, t0, -19
L1:
  ori s4, a4, -994
  remu s4, t2, t0
  sra t2, a2, a3
  addi t0, s4, -2021
  sub a2, s4, t2
  sw a5, 148(gp)
  sltiu a5, a5, -1580
  sub a4, t2, s4
  sub s3, s4, a1
  rem s4, t0, s3
  sltu t2, t0, a3
  bge a5, t2, L2
L2:
  lw a1, 1(s9)
  sltiu t1, t1, -1077
  sb a4, 59(gp)
  and s2, s3, a1
  bge s3, t2, L3
L3:
  j L4
  addi s4, a3, 1
L4:
  sll a2, t2, s2
  slti a4, t0, -386
  srai s3, t0, 4
  blt s4, a1, L5
  addi s3, a2, 58
  addi a4, a4, 49
L5:
  lh a0, 3(s10)
  sw t0, 180(gp)
  lw t2, 0(gp)
  sw t1, 36(gp)
  lw a1, 188(gp)
  sw t1, 124(gp)
  lw s4, 28(gp)
  addi a5, a2, 1489
  sh a0, 12(gp)
  slli a2, a3, 14
  sub a1, a5, s4
  or a4, t2, a5
  srai a1, s4, 12
  sltiu s2, s3, 1434
  sll a3, s2, t1
  ori s2, t1, -114
  srli t1, a0, 26
  bltu a2, s4, L6
  addi a5, a1, -37
  addi t2, t0, 53
  addi a4, s4, -54
L6:
  and a0, t0, t2
  or a0, a5, s2
  bltu t1, a2, L7
  addi a5, t1, -51
  addi s4, s3, 56
  addi a5, a0, -8
L7:
  ori t1, t0, 349
  xori s2, a5, 39
  add s4, s3, t0
  ebreak
  bgeu s4, t0, L8
  addi t1, a2, 31
L8:
  sll a3, a4, a4
  remu s3, s2, a4
  j L9
  addi a5, a3, 1
L9:
  sub a1, a2, a1
  sub a2, s2, a5
  xor a5, a3, s3
  srl s2, a4, a3
  lb t1, 79(gp)
  lh a0, 38(gp)
  sra a0, a1, t0
  sltu a3, s4, t2
  csrrw t0, mscratch, s3
  lhu a5, 196(gp)
  slt a2, a5, a2
  beq a2, a4, L10
  addi a3, a4, -7
  addi s3, t2, -29
L10:
  xor t0, t1, a3
  add t2, s4, t1
  sltu s4, s2, a1
  sll a2, s3, t0
  addi s4, t1, -1118
  slli a4, t0, 26
  xori s3, a5, -1040
  lw s2, 2(s10)
  srli s4, a2, 23
  sw s2, 32(gp)
  lw t2, 88(gp)
  slli t2, a2, 9
  sw t2, 136(gp)
  lw a4, 28(gp)
  sh a0, 128(gp)
  bne s4, t0, L11
  addi s2, s4, -4
  addi a5, a0, -31
L11:
  j L12
  addi a2, a0, 1
L12:
  mulh a1, a2, a1
  addi t0, a3, -615
  srai s2, t1, 27
  mulhu a1, s2, a1
  csrr a0, 0x5c0
  beq t0, a2, L13
L13:
  remu a3, a0, t2
  remu t2, t2, a3
  sltiu a4, s4, -826
  srai a5, a5, 28
  addi a4, t2, 1112
  add a3, s3, a1
  blt a4, s4, L14
  addi a0, s2, 41
  addi s2, a1, 60
L14:
  slt a1, a1, a3
  sub t1, t1, s4
  and s3, a0, s3
  sh a3, 214(gp)
  sw s4, 88(gp)
  lw t0, 244(gp)
  and t0, a3, a4
  bne a3, t2, L15
L15:
  csrr a2, minstret
  j L16
  addi s2, t0, 1
L16:
  slti s3, a0, 1317
  j L17
  addi t0, s2, 1
L17:
  or a4, t1, a5
  or t1, s3, a4
  sh s2, 3(s10)
  add t1, t1, a5
  mulhsu s3, t0, a2
  slt s2, a4, a0
  .word 0xffffffff
  lw a1, 2(s10)
  srl s3, s4, s2
  sw a0, 112(gp)
  lw s3, 232(gp)
  sh s3, 244(gp)
  slt t0, a3, a1
  srli a2, s4, 10
  ori a4, a5, 1296
  sh t0, 32(gp)
  andi t2, t2, 615
  div t0, a1, s2
  sra t0, a5, a2
  lhu a2, 208(gp)
  ori a0, t2, 1513
  bne a4, s4, L18
  addi a0, s3, -52
L18:
  sub a5, a1, s4
  mulhsu a2, t2, t1
  srai a2, a3, 24
  sra t2, a0, t2
  srai a3, t2, 31
  blt t0, s2, L19
  addi t0, a0, -58
  addi a5, s4, -32
  addi s3, a2, 19
L19:
  sltu s3, s3, a5
  sw a3, 228(gp)
  lw t1, 252(gp)
  lhu a0, 84(gp)
  beq s4, t1, L20
  addi s3, s4, -38
  addi a5, t2, -53
L20:
  sw a0, 112(gp)
  lw a1, 176(gp)
  mul a1, a4, t1
  xor s2, a0, s2
  ebreak
  sw t1, 0(s9)
  srli s2, t2, 13
  xori t2, a4, 1484
  beq a4, a1, L21
  addi s3, a4, -21
L21:
  sw s3, 216(gp)
  ori a2, a1, 1160
  sh t1, 3(s10)
  slt a2, t0, s4
  csrrw s3, mscratch, t1
  srli s2, a5, 29
  slti s3, a0, -1698
  bne s2, s2, L22
  addi s3, s2, -52
  addi t2, t1, 8
L22:
  ori a4, s4, -1322
  lhu a3, 30(gp)
  csrr a1, minstret
  andi a5, t1, -623
  rem t0, a1, s3
  and a1, s4, a1
  and a5, s4, a4
  slli a1, a1, 30
  bltu t1, a2, L23
  addi t1, a1, 58
  addi a5, s4, 55
L23:
  lb t0, 154(gp)
  bge t2, s2, L24
  addi t1, a3, 43
L24:
  xori s3, s2, 948
  ecall
  lhu a2, 80(gp)
  and s2, a2, a0
  ecall
  srli a2, a1, 31
  xori s2, a0, 547
  and a5, a1, a1
  slt a0, a4, a1
  slti a3, s4, 775
  sw a4, 0(gp)
  lw a1, 84(gp)
  blt t2, a4, L25
L25:
  mulhu a2, a1, a5
  sh a0, 36(gp)
  srai t0, a0, 17
  sub a0, a4, a5
  or a5, s4, t1
  and s2, s3, a1
  andi a0, a3, -1340
  sw a5, 60(gp)
  lw t0, 216(gp)
  sw a2, 204(gp)
  srl a3, s3, a0
  sra a1, s4, a0
  xor a0, a2, s3
  add s4, a3, s4
  srli a1, s4, 3
  ori t1, a3, -735
  srl t1, a4, s4
  sltu a5, t0, s3
  sll a4, s3, t1
  j L26
  addi a1, s2, 1
L26:
  sb a5, 194(gp)
  ori a1, s2, -1429
  lh t2, 188(gp)
  lhu a5, 26(gp)
  sra s2, a4, a4
  sltiu s4, a0, -201
  slti a3, a5, 575
  xori a4, a4, -489
  sltiu a0, a3, 180
  rem s3, t2, a3
  xori t0, s3, 407
  sw t0, 244(gp)
  lw a2, 128(gp)
  bltu t0, t2, L27
  addi a5, a3, 48
L27:
  csrr s3, 0x5c0
  xori a1, a3, -112
  lb s4, 12(gp)
  sw a5, 144(gp)
  lw a0, 124(gp)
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

