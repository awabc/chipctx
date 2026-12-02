  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 353519255
  li a1, -1891428952
  li a2, -1848783638
  li a3, -257549140
  li a4, 1720973879
  li a5, -467081262
  li t0, 654123148
  li t1, -1822665658
  li t2, -1766187581
  li s2, 1671543557
  li s3, 1759088904
  li s4, 1083812330
  li s9, 0x40000000
  li s10, 0x1ffffc
  srli t2, s4, 13
  mulhsu a0, s4, t2
  lh a2, 3(s9)
  or t2, a1, a0
  slt s2, t0, t0
  sll t1, s2, a2
  add a0, a2, a1
  slti t1, t1, -1438
  sltu a3, a2, a0
  lbu a2, 104(gp)
  sltiu s4, t2, 1605
  lw a4, 36(s9)
  or s2, t2, s3
  sltiu t1, s4, -1609
  sw a4, 136(gp)
  lw a5, 132(gp)
  sltu a3, a3, a0
  addi s4, a3, -1122
  bltu a0, a2, L1
  addi a2, s4, 41
L1:
  sltiu a5, a1, 268
  or a3, a2, a5
  sltu t2, a0, s2
  ori a5, t1, -1998
  ori t2, s2, 1742
  .word 0xffffffff
  sub a3, s3, s4
  ori a0, a2, 660
  and s2, a1, t1
  slt s2, a1, a5
  sw t2, 204(gp)
  lw a0, 220(gp)
  add a5, a5, s3
  slti a2, a2, 1050
  slti s4, a0, -1004
  mulhsu a0, a5, a2
  lh a2, 3(s10)
  sw s3, 160(gp)
  sub a2, a3, s3
  slli a1, t0, 12
  sra t1, s4, s4
  slti s2, a0, -493
  and a2, s2, a5
  sra a0, t0, s2
  sub s3, s2, s4
  lw a3, 12(s9)
  sub t2, a1, s2
  div s2, a4, a3
  rem t2, s4, s3
  blt a3, a0, L2
  addi a4, t0, -20
L2:
  sll t1, t2, s2
  c.ebreak
  sw a4, 236(gp)
  and a4, a4, s2
  add a2, s4, a5
  sw a0, 188(gp)
  lw a3, 24(gp)
  sll s3, s4, t1
  sw t0, 108(gp)
  lw s2, 232(gp)
  sra s4, a5, t0
  xori a4, t0, -1704
  sh s4, 3(s10)
  sw a3, 3(s10)
  slli a1, t2, 26
  div t2, s3, a4
  or s3, a5, t2
  lw s2, 1(s9)
  sltiu s2, a1, 297
  srl a4, s3, s4
  beq s3, a4, L3
  addi a0, a0, 19
  addi a3, s3, 6
  addi s3, a0, -53
L3:
  andi t2, a4, -1288
  xori t2, t0, -239
  srli s3, a0, 17
  sra t0, s4, a0
  sra t1, t0, s4
  slti s2, s2, 1798
  div a4, t1, t2
  csrr a0, minstret
  sra s2, a3, s2
  sub s4, a1, s3
  ori t1, a1, 1723
  srli t2, s4, 29
  slti t1, a2, -2001
  bltu s4, a3, L4
  addi s3, a4, 15
L4:
  addi t2, s3, 1905
  or s4, t1, a5
  div a2, s2, a3
  or a5, a2, s4
  and s2, t0, t0
  slti a0, s3, -515
  mulhsu t2, a1, a2
  lh a2, 3(s9)
  srl s2, a2, a1
  blt s2, t1, L5
L5:
  slti t0, a0, -1673
  sra a5, t1, t1
  sltiu t1, t1, 1531
  slt t2, t1, a4
  sll a3, a5, t1
  divu a1, a1, a3
  sll s4, t2, t0
  and s2, s2, a0
  ecall
  blt t2, t1, L6
  addi a1, t2, 7
L6:
  add t1, t1, a5
  sltiu a2, s3, 282
  srai a0, t0, 21
  .word 0xffffffff
  lw s4, 2(s10)
  slli a1, s4, 12
  sw a5, 64(gp)
  lw a4, 204(gp)
  sltu s4, a1, a0
  ori a5, t1, 448
  sw a0, 180(gp)
  j L7
  addi s3, a2, 1
L7:
  srl t2, a0, s2
  slt a4, a5, a5
  sll s2, a2, a3
  mulh a0, a5, t1
  sltu t2, s3, s3
  bltu s2, a2, L8
  addi s4, s2, -58
  addi t1, a0, 43
  addi t2, a5, -7
L8:
  blt s4, t2, L9
  addi a1, s2, 47
L9:
  or t1, s3, t0
  mulh t0, s3, a1
  blt s4, s4, L10
  addi a4, s4, 6
  addi a0, a1, -10
  addi s3, s3, -21
L10:
  sh s4, 248(gp)
  slli s2, a2, 8
  rem a5, a0, a3
  slti s3, a3, -1933
  blt a0, a0, L11
L11:
  lhu a2, 68(gp)
  j L12
  addi s4, a3, 1
L12:
  lh s3, 172(gp)
  .word 0xffffffff
  or a2, s2, t0
  slti t2, t1, -1507
  sra t1, a5, a1
  bne s3, a3, L13
L13:
  blt t1, a3, L14
L14:
  bltu a5, a4, L15
  addi s4, t0, 50
L15:
  or a0, s4, a4
  j L16
  addi t1, a4, 1
L16:
  sra a2, t0, s4
  slt a5, a4, s4
  sll t0, s3, a0
  sra s4, t0, t1
  sw a2, 56(s9)
  and a3, a4, a4
  lh a4, 254(gp)
  sw a3, 156(gp)
  lw a0, 44(gp)
  csrrw t2, mscratch, a4
  j L17
  addi s4, t2, 1
L17:
  ecall
  add t2, t2, a0
  sh s3, 146(gp)
  sll a1, s2, a3
  sra a2, s4, t1
  sltu t1, a5, a1
  addi s3, t1, 1576
  ori a3, s3, -641
  j L18
  addi t0, t1, 1
L18:
  or t1, s3, t1
  lh a4, 128(gp)
  sltu a1, t0, s2
  sw s3, 72(gp)
  lw s2, 252(gp)
  sltiu t2, a1, -856
  lw t0, 2(s10)
  beq t1, s4, L19
  addi s2, a5, 44
L19:
  slt s3, s4, a3
  j L20
  addi t2, t2, 1
L20:
  mulh a2, t2, a2
  xor a1, a3, a0
  mulhsu a0, a0, t0
  sra a2, a4, s4
  ori t1, t1, 854
  sltu a5, a3, a2
  sh a3, 248(gp)
  lh a4, 92(gp)
  sll s2, a3, s4
  mulh s2, a2, a4
  sub s3, a3, a4
  mulh t2, a1, t2
  j L21
  addi t2, s2, 1
L21:
  slt s2, s4, a1
  ebreak
  sw s3, 0(s9)
  ecall
  xori a0, a0, -1159
  div a3, t2, a1
  blt a1, t1, L22
  addi s2, s4, 31
L22:
  beq s2, s4, L23
L23:
  add a5, t1, a4
  sub t1, s3, a0
  xori a5, t2, -1198
  j L24
  addi s3, s3, 1
L24:
  sub s3, s3, a0
  add a1, s2, t0
  csrr a3, minstret
  bltu a5, a5, L25
  addi a0, s4, -34
  addi s4, a1, -18
  addi a5, a4, 37
L25:
  andi t0, s3, -132
  sw a5, 36(s9)
  srli t0, a4, 25
  sra t2, a0, a2
  lbu a1, 6(gp)
  or s3, t0, s3
  slt t0, a5, a3
  or t1, a0, s3
  sra t0, s3, a1
  xor t1, s3, a5
  slti a4, a3, -1633
  lhu a1, 0(gp)
  j L26
  addi a4, a4, 1
L26:
  remu a0, a3, s3
  sltiu s3, a5, 1264
  xor a4, t2, a2
  sw s3, 140(gp)
  lw s2, 20(gp)
  and s2, t2, t0
  sra s4, s4, s4
  addi s3, a2, 967
  sltiu a3, s2, 124
  slt a3, t2, s3
  or t0, a2, a0
  bge s2, s4, L27
L27:
  sw t0, 8(gp)
  lw s2, 232(gp)
  sb t2, 26(gp)
  bge a0, t1, L28
  addi a0, a3, 57
L28:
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

