  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1669682615
  li a1, -21190687
  li a2, 1019200491
  li a3, 1581264143
  li a4, -1020284123
  li a5, -287498975
  li t0, -2087385698
  li t1, 1283667999
  li t2, -713576978
  li s2, -1569287329
  li s3, 71334843
  li s4, 178888470
  li s9, 0x40000000
  li s10, 0x1ffffc
  ori s4, a4, 1870
  sw s2, 120(gp)
  lw s2, 60(gp)
  j L1
  addi a0, t0, 1
L1:
  srl a3, a2, t0
  lhu s4, 14(gp)
  srli t0, a1, 19
  srli s3, a4, 23
  sra a2, t2, a3
  xori t2, s2, 1654
  slli s4, t2, 15
  csrr s3, minstret
  sw a2, 84(gp)
  andi a0, a4, 578
  sh s4, 78(gp)
  lw a4, 32(s9)
  addi t0, t1, -217
  sra t2, a2, a0
  sh a5, 170(gp)
  sll s3, s4, s3
  lw a4, 2(s10)
  and s3, a2, t0
  srl a4, s2, t2
  j L2
  addi s2, a0, 1
L2:
  ori s4, t1, -783
  andi a0, a2, -191
  sb a0, 70(gp)
  lhu t1, 52(gp)
  sltiu a5, t2, 2024
  sb a0, 64(gp)
  lw a3, 2(s10)
  sw a4, 92(gp)
  sltu a1, a1, a2
  slt s4, t2, a3
  add s4, a1, a0
  or a2, a3, a4
  lh s4, 3(s10)
  sll s3, a5, a0
  ori a5, a3, -1427
  csrr a1, 0x5c0
  sll a1, t2, t1
  ori a2, t1, -1301
  ebreak
  sw s4, 92(gp)
  lbu a2, 6(gp)
  sh t1, 54(gp)
  sh a3, 68(gp)
  beq a2, a2, L3
  addi a2, a2, -44
  addi a5, t2, -21
  addi t2, t1, -51
L3:
  add a1, s2, s3
  bltu a1, a5, L4
L4:
  bgeu t2, t0, L5
L5:
  j L6
  addi a0, t0, 1
L6:
  slt s4, a2, t2
  sh a1, 134(gp)
  beq a2, t0, L7
  addi a5, a0, -8
  addi a1, t2, 5
  addi t0, s2, -46
L7:
  slti t2, a1, -1090
  ecall
  sub s3, a5, a1
  sltu a2, t1, a5
  ebreak
  srl t1, a5, a2
  bne s3, a5, L8
  addi s3, a2, -54
L8:
  sltiu s2, s2, 81
  slt s4, t1, t2
  or a0, a1, s4
  sw t1, 24(gp)
  lw a1, 88(gp)
  lhu a5, 234(gp)
  sw a4, 128(gp)
  lw s2, 36(gp)
  sll s2, t0, a3
  sll s2, a0, a1
  add s2, a1, s3
  sra a0, s4, a0
  sb t1, 58(gp)
  slti t2, t0, -730
  ori a4, s4, 1237
  addi a3, s4, -1724
  srl a2, s2, s4
  beq a4, a4, L9
L9:
  addi s4, s4, 1228
  bne s4, s4, L10
L10:
  j L11
  addi a5, a2, 1
L11:
  andi a3, s4, -1932
  andi t0, s2, -111
  add a0, t2, t2
  andi t0, s4, -1990
  slti a1, t0, 1445
  sh s2, 206(gp)
  mulh a4, a5, t0
  slli a1, a2, 15
  rem a3, t0, a4
  andi t2, a3, -1100
  j L12
  addi a0, s3, 1
L12:
  sub a3, a0, t2
  sw s2, 112(gp)
  lw a4, 164(gp)
  andi a3, t0, 112
  srl a1, s2, s2
  andi s2, t1, -1813
  sra a1, s4, a1
  add s2, s3, t2
  .word 0xffffffff
  lw a5, 2(s10)
  ebreak
  sw a4, 0(s9)
  or s4, t0, a1
  ori a2, t1, -695
  bne a5, a1, L13
  addi a3, t2, 45
  addi t0, a4, -36
  addi t0, a2, 8
L13:
  j L14
  addi s2, a2, 1
L14:
  bne t0, t2, L15
  addi s4, s4, -49
  addi s4, a3, -44
L15:
  sll a3, t1, t2
  add t1, t1, a2
  xor a5, s2, a3
  andi a5, a4, -1690
  lh a5, 210(gp)
  mulh t0, s2, a3
  .2byte 0x0000
  ecall
  andi s4, t0, 739
  ori s3, t1, 676
  sra s4, t2, s2
  add a4, t2, a4
  j L16
  addi a4, a0, 1
L16:
  sh s3, 3(s10)
  j L17
  addi a2, s2, 1
L17:
  slti a3, t1, -815
  or t0, t1, t1
  lw t2, 52(s9)
  j L18
  addi a3, t2, 1
L18:
  and s2, a3, s3
  div t1, s3, a5
  ebreak
  sw a2, 0(s9)
  xor t2, a4, a2
  srl a5, a3, t2
  sb a3, 243(gp)
  sw t0, 52(gp)
  lw s2, 128(gp)
  sb t1, 130(gp)
  andi s3, a3, 600
  sub a2, t0, a2
  ori t1, a1, 380
  sub t0, a0, a0
  bge a2, a5, L19
L19:
  xor a3, a0, a4
  srai a1, a1, 12
  csrrw s3, mscratch, a1
  or t2, a2, a4
  sw s3, 48(gp)
  lw s3, 0(gp)
  lh a5, 3(s10)
  sub s3, s4, t0
  c.ebreak
  andi s3, s2, -104
  and a3, t1, a4
  add s4, s3, a0
  or a4, t1, s4
  lh s2, 3(s10)
  sub a5, t2, s2
  csrr a0, 0x5c0
  beq a4, a0, L20
L20:
  xor t1, a2, a5
  sltu t2, s2, a4
  sll t1, s3, a0
  xori a1, t2, -1774
  sll a2, a1, s3
  sll t2, t2, s2
  .2byte 0x0000
  j L21
  addi s4, t2, 1
L21:
  slt a1, t0, a3
  sw s3, 120(gp)
  lw a3, 72(gp)
  srli a3, t0, 12
  bgeu a3, s3, L22
  addi a1, t0, 0
  addi s2, a5, 40
L22:
  remu t1, a1, a1
  csrrw a2, mscratch, a3
  sltu t0, a5, a2
  sw t0, 88(gp)
  lw t2, 196(gp)
  srl t2, a5, s3
  add s2, a4, a2
  ebreak
  sw a3, 0(s9)
  lhu t0, 216(gp)
  sltiu t0, a0, 1399
  and t2, a1, a2
  srl t0, a4, s2
  xor a2, t1, a3
  slti a5, a0, 1007
  lhu a2, 66(gp)
  xor a0, t2, a1
  slli t1, a2, 23
  ebreak
  slli a0, a4, 11
  mulhu s3, a1, a0
  sltiu s3, a1, -637
  add a0, a1, s3
  sltu t0, a2, s2
  lh a2, 3(s10)
  sub a3, a1, t2
  rem a5, t0, s2
  slt a1, t0, a1
  bne t2, t1, L23
  addi a5, a2, 31
  addi t1, t0, 5
  addi t1, a4, 62
L23:
  mulhsu a2, s2, t1
  c.ebreak
  sll s2, t1, a2
  ori s3, t2, 1596
  .2byte 0x0000
  lbu s3, 147(gp)
  j L24
  addi a5, a1, 1
L24:
  sw t2, 184(gp)
  or t1, t1, t2
  ori t0, a2, -1034
  sra t1, t0, s3
  divu s4, t2, a0
  lh t1, 28(gp)
  sub t0, t2, a2
  srli a2, a2, 2
  bgeu s4, a1, L25
L25:
  and a0, a4, a0
  xor s3, a3, t2
  sw t0, 132(gp)
  lw a2, 220(gp)
  xor a1, a0, s3
  addi t0, a3, -511
  sltu t2, s2, s2
  j L26
  addi s2, a2, 1
L26:
  sw t0, 136(gp)
  rem t0, t0, t0
  addi a2, a3, -222
  sw t2, 3(s10)
  bge a5, a1, L27
  addi a3, a2, 29
  addi a1, t0, 62
  addi a5, s3, 12
L27:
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

