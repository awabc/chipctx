  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 235516492
  li a1, -630781462
  li a2, 2074735120
  li a3, -1794975317
  li a4, -682233490
  li a5, -1064461668
  li t0, 1270842592
  li t1, 1641768282
  li t2, -1750254941
  li s2, -185184618
  li s3, 1992059856
  li s4, -1992583857
  li s9, 0x40000000
  li s10, 0x1ffffc
  and a1, s4, s3
  and a0, a4, a2
  xori a1, a3, 942
  sltu a1, t0, a5
  add a1, a2, a0
  bge a5, a5, L1
L1:
  srl a0, s2, a4
  xor t0, s2, s2
  xor a3, a3, s4
  or a4, s3, a2
  sltiu a0, t1, 421
  sra s3, s4, a4
  j L2
  addi t1, t1, 1
L2:
  sw a5, 216(gp)
  sltu a0, a5, a3
  j L3
  addi t0, a2, 1
L3:
  bltu t2, t0, L4
  addi a5, s2, 52
  addi a2, a2, -34
  addi a4, t0, -17
L4:
  sll t1, a3, a5
  and a1, a3, t1
  sra t0, s2, a2
  sltu s2, s2, t1
  add t0, t2, a3
  xori a0, a0, 758
  and a4, s3, t0
  addi a0, a3, 1337
  sh t1, 122(gp)
  srai a0, a3, 16
  sltu a4, t2, t1
  sub s3, t1, a1
  lbu a5, 112(gp)
  sw a5, 184(gp)
  lhu t0, 14(gp)
  sltu a3, s4, a1
  bge s2, a5, L5
  addi a2, a5, -18
  addi s2, s3, 60
  addi t1, s4, 63
L5:
  div t1, a0, a0
  sw a1, 112(gp)
  lw a5, 188(gp)
  add t1, t1, a1
  mulhu a4, s4, t1
  lbu a2, 21(gp)
  or t2, t2, a3
  and a1, s3, t2
  and a1, a4, t1
  j L6
  addi s4, a1, 1
L6:
  slti t0, s4, -474
  sw s3, 176(gp)
  lw a5, 216(gp)
  sltu a2, a3, a4
  and t0, s2, a1
  or t0, a1, a1
  sw s2, 64(gp)
  lw t2, 184(gp)
  slt a1, a1, a2
  srai a3, s2, 30
  sub s4, a0, s3
  slli s3, a1, 19
  j L7
  addi a3, t2, 1
L7:
  sw s4, 160(gp)
  lw s3, 56(gp)
  j L8
  addi t1, a3, 1
L8:
  sw t1, 192(gp)
  lw s2, 44(gp)
  ebreak
  sw s2, 0(s9)
  j L9
  addi t0, a3, 1
L9:
  ori a1, s2, -230
  lw s3, 2(s10)
  lb s4, 27(gp)
  slti t0, t2, 86
  or a2, a1, s4
  ori a1, a0, -1382
  sw a0, 108(gp)
  lw t0, 4(gp)
  sll a0, a0, t1
  remu s4, s4, a2
  and s4, a2, a4
  beq t1, a0, L10
  addi a2, a4, 27
  addi a5, a4, 13
  addi s3, s4, -31
L10:
  sb a2, 115(gp)
  slli a0, t0, 22
  and t2, s3, a2
  srl a5, a0, a1
  srli t2, t2, 22
  blt s4, a1, L11
  addi a2, a2, 35
L11:
  csrr a4, minstret
  xor s2, t2, t0
  sw a3, 220(gp)
  lw a0, 40(gp)
  rem a1, t1, s2
  addi s3, s2, -1805
  lh a0, 3(s9)
  sub t1, a5, t0
  sh a0, 84(gp)
  lb s4, 138(gp)
  sw s4, 204(gp)
  bge s3, t1, L12
  addi a1, s3, 57
  addi a2, a4, 50
  addi s4, a2, -64
L12:
  lw a0, 2(s10)
  csrrw a1, mscratch, s2
  mul s3, a2, s4
  slti a2, a0, 1496
  bltu a5, s2, L13
L13:
  .2byte 0x0000
  slt s4, t2, s3
  csrr s4, 0x5c0
  ori a4, a3, -697
  slt a5, a0, t1
  beq a5, t2, L14
  addi a1, a0, -35
  addi a1, a4, -29
L14:
  addi a4, s3, 998
  addi a3, s4, -1737
  ori a3, s4, 2002
  sltiu t0, s4, 1184
  xor a4, a1, a4
  sltu t0, a2, t0
  srl a0, a1, a1
  slt a4, a0, a2
  or a3, t0, t1
  mul a3, t0, a2
  sub a5, a1, s3
  sltu a3, s4, a1
  sub s4, a1, s3
  bne t1, s4, L15
  addi a2, a1, -53
L15:
  slli t2, a2, 31
  sb t1, 190(gp)
  sub s2, s4, s2
  slti s4, a3, 91
  j L16
  addi a0, s3, 1
L16:
  add s4, s3, a0
  srli a1, s4, 24
  sw a2, 228(gp)
  sw a1, 84(gp)
  sra a0, a0, a3
  bne t0, t0, L17
  addi t0, s4, -18
L17:
  lh t0, 238(gp)
  sub s4, a0, a3
  sh a0, 8(gp)
  or a0, t0, a2
  xori a2, t2, 1445
  slt a0, s2, t1
  lbu s4, 123(gp)
  bgeu s3, s2, L18
L18:
  slt t2, a1, t0
  srl t2, s2, s2
  sub t0, a4, t0
  bgeu t0, s2, L19
  addi s2, t1, -9
L19:
  ori t1, t0, -1167
  srl a0, s4, s3
  slt t2, t2, a1
  slli t1, a3, 5
  csrrw a1, mscratch, a1
  sra t0, s3, t2
  andi s3, a4, -368
  lhu s2, 26(gp)
  j L20
  addi a4, a3, 1
L20:
  and t0, s3, a5
  sltu t2, s4, a0
  div a3, s2, a1
  sw a2, 44(gp)
  lw t1, 228(gp)
  sltu a4, a3, s2
  lb s2, 171(gp)
  sub s3, a5, t2
  add s4, s3, a4
  divu t1, t0, a4
  and s4, s2, a0
  add a5, s2, a4
  sw s2, 92(gp)
  lw s2, 40(gp)
  sra a4, t2, a5
  sw a3, 188(gp)
  lw t1, 100(gp)
  bge a3, a5, L21
  addi t2, s2, 31
  addi a0, t0, -41
  addi a2, a1, -20
L21:
  slt s4, s2, s4
  bltu t0, s2, L22
  addi a0, s2, -29
L22:
  sub s4, t2, t1
  slti a5, s2, 1920
  sltu a5, s2, a2
  lw t2, 2(s10)
  sw a2, 160(gp)
  lw t1, 40(gp)
  sw a1, 48(s9)
  slt t1, a5, a1
  lh t0, 24(gp)
  and t1, a3, s4
  sb s4, 201(gp)
  ori t2, t1, 806
  addi a5, a3, -1869
  add s2, a0, s3
  mul s3, t2, a3
  addi a4, a2, -764
  sub a3, t2, a2
  sll a1, a0, a0
  and t2, t2, s2
  sltu a3, t2, s3
  c.ebreak
  add s4, t2, t2
  or a3, t1, s4
  andi s2, s2, -893
  bne a3, a1, L23
L23:
  remu a5, t1, a0
  sll t2, a4, t0
  blt t0, s3, L24
  addi t1, s2, 33
  addi a4, a0, -51
L24:
  bne s4, s3, L25
L25:
  addi t1, a2, -989
  sw a1, 204(gp)
  lw a2, 232(gp)
  or s3, t2, s3
  sw a3, 228(gp)
  lw s4, 132(gp)
  xor a2, t1, t2
  sb s3, 247(gp)
  slt a4, t1, t2
  j L26
  addi s3, a4, 1
L26:
  or a1, t0, s3
  or a5, t0, a3
  lw a4, 2(s10)
  sh s4, 84(gp)
  csrr t0, 0x5c0
  xori t0, t1, 1539
  mul s4, a5, a5
  lhu s2, 64(gp)
  sw a1, 56(gp)
  lw a3, 32(gp)
  sub s3, t2, a1
  slt s3, s4, a3
  xor a3, a4, a0
  addi s3, a3, -1259
  slli a5, a3, 12
  slt s3, t2, s3
  sltu s4, t1, a0
  sltu s2, t2, a1
  slti a4, s3, 477
  srl a1, a0, t1
  andi a1, a5, -528
  or t1, t1, a0
  srli s2, a2, 25
  mulhsu a5, a5, t2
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

