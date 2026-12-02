  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1503003588
  li a1, -2079621295
  li a2, -606033902
  li a3, -961013394
  li a4, 1558809083
  li a5, 72590276
  li t0, -873767414
  li t1, -1551878999
  li t2, 1708093357
  li s2, 1678376449
  li s3, 1026477107
  li s4, -1761078828
  li s9, 0x40000000
  li s10, 0x1ffffc
  csrr s4, minstret
  beq a4, t1, L1
  addi t0, a4, -32
  addi a1, t0, 44
  addi s4, s4, -61
L1:
  add a5, t0, s2
  add t1, a2, a2
  sra t2, t0, a1
  mul a4, a3, s2
  lh a0, 20(gp)
  ori s2, t1, -1431
  and t2, a1, a1
  ori t0, a0, -1242
  and s3, t1, a0
  slti a1, t0, 1216
  xor a3, a3, a3
  ecall
  ebreak
  xor a1, t2, t0
  lhu s2, 196(gp)
  bge a3, a3, L2
  addi t1, a5, 63
  addi s2, t1, 22
  addi a4, a3, 7
L2:
  slt s3, s4, t0
  slt a1, a4, a5
  srai t2, s3, 25
  srl s3, s4, a3
  sub a1, s4, a5
  srl s4, a2, t2
  slti s4, a1, -132
  mul s2, a5, a3
  add t0, a2, a4
  sltiu s2, s3, 1486
  .2byte 0x0000
  srl a1, a5, t1
  srl a3, t1, a2
  xori a2, a0, -1627
  sra t0, s2, a0
  srl a1, a5, a5
  slti a4, s2, 924
  andi t0, a4, -670
  c.ebreak
  xor t1, a3, t2
  xori a2, s4, -1126
  xor a2, s3, t0
  sub a3, s3, t2
  srl a4, s4, t2
  ori a0, s2, 748
  blt t1, t0, L3
L3:
  slti s4, s4, 1891
  lh a5, 252(gp)
  remu s3, t2, t1
  and s3, a3, s2
  xori s4, a4, 184
  slti t0, t2, 2016
  add a0, t0, a3
  sra t2, a2, a4
  slli a2, t1, 18
  csrrw s3, mscratch, a1
  ori t0, a4, 1697
  mulhsu t2, t0, a2
  sw t2, 52(gp)
  lw a1, 80(gp)
  sra s4, a1, s4
  bgeu s4, a0, L4
  addi t0, t0, 29
L4:
  sra a4, a1, s3
  add s3, t1, t2
  or a0, a1, a0
  j L5
  addi s4, t1, 1
L5:
  csrr a4, 0x5c0
  blt t1, a5, L6
  addi a1, s3, -41
L6:
  sw a0, 168(gp)
  lw t1, 64(gp)
  slli a2, s3, 19
  slli t0, a3, 19
  divu t0, t0, t2
  ori a3, s4, 1638
  mulhsu a0, s3, s2
  srai s2, a2, 17
  sw s3, 96(gp)
  lw a3, 16(gp)
  bge a0, a2, L7
L7:
  xori s3, t0, 1362
  bge a0, s3, L8
L8:
  lb a1, 93(gp)
  sltu s4, t1, t2
  and a3, a4, a0
  add t1, a4, s4
  blt s3, s4, L9
  addi t1, s2, -31
  addi s4, a2, 9
  addi t1, s3, 39
L9:
  sw a2, 180(gp)
  slt a4, t2, s2
  bltu a5, s3, L10
  addi t0, t0, 47
L10:
  sw s4, 52(gp)
  lw t2, 28(gp)
  sub a0, t2, a5
  and s3, a3, t2
  rem a1, a1, t2
  sw a1, 56(gp)
  lw a1, 180(gp)
  lhu t1, 162(gp)
  sub t1, t0, s4
  addi a0, t2, 1752
  srl s3, a0, a5
  sw s4, 164(gp)
  lw a2, 92(gp)
  sltu a0, t1, s4
  .word 0xffffffff
  add t2, a3, s4
  mulhu a1, a3, s2
  sw a2, 172(gp)
  lw s3, 96(gp)
  ori t0, t1, 1907
  srl a0, a1, a5
  sltiu t1, t1, 262
  sw s3, 200(gp)
  lw a0, 200(gp)
  addi s2, a2, -1275
  beq a0, a0, L11
  addi a5, t2, 42
  addi a1, a4, -55
L11:
  sltu s4, s2, a3
  srli a3, t0, 6
  lh s4, 194(gp)
  .word 0xffffffff
  .2byte 0x0000
  andi s2, t2, -1796
  sub a4, s3, t1
  and t1, s3, s2
  sll a3, t1, a3
  .word 0xffffffff
  xor s3, t2, a3
  lb a3, 239(gp)
  lhu t1, 86(gp)
  mul a3, s3, a1
  j L12
  addi a5, a2, 1
L12:
  rem s3, a5, s4
  slti t1, t1, -1148
  sub t0, a2, t0
  srai t2, t1, 3
  xor t2, a1, t1
  slt s3, t2, s3
  sub t0, s2, s3
  sh t2, 60(gp)
  j L13
  addi a3, a5, 1
L13:
  xor t2, a1, t0
  bge a2, a3, L14
L14:
  xor a2, a3, s2
  sll a2, s4, t2
  and s3, s4, t0
  or s3, a2, t0
  srli a4, a4, 24
  srli s2, s2, 30
  add a3, t1, t0
  add s4, t1, a5
  slt t2, a3, a5
  srl a4, t1, a5
  sll a0, s4, a3
  ecall
  ebreak
  bgeu s3, t2, L15
  addi t2, a1, 41
  addi a3, s3, -19
  addi a1, a3, -40
L15:
  slti t0, s4, 233
  j L16
  addi t2, s2, 1
L16:
  bgeu a1, a5, L17
L17:
  blt a4, t2, L18
  addi t2, t2, -32
  addi s3, a2, -41
  addi a3, a0, -43
L18:
  mulhsu a1, s3, s3
  csrr a0, 0x5c0
  add a0, a1, a0
  lhu a4, 68(gp)
  srai s4, t0, 13
  slt a5, a3, s3
  sltu a3, a2, t1
  mul s3, a5, s3
  xori a0, t2, -1016
  bge s4, t1, L19
  addi t1, a5, -38
  addi a0, s2, 0
  addi t2, a5, 31
L19:
  j L20
  addi a2, s2, 1
L20:
  sub a5, a4, t2
  sw t1, 192(gp)
  lw a3, 112(gp)
  ecall
  ebreak
  srl a3, a0, a2
  sb a0, 9(gp)
  addi a1, s4, 554
  add s4, a5, s3
  srl s2, t2, a2
  or t2, a3, a2
  sll a5, t0, t2
  mulhu a3, a3, a3
  xor s3, a0, a4
  bne a5, s3, L21
  addi t2, s4, 50
L21:
  bltu s3, a1, L22
  addi t1, s4, -63
L22:
  xori t2, s4, -283
  and s3, s4, a1
  ebreak
  sll t1, a3, a4
  sra t2, s2, a5
  sb t2, 35(gp)
  sltu a0, a3, a0
  sw a0, 148(gp)
  lw t0, 136(gp)
  xor s4, a5, t0
  sll a3, t2, t2
  sw a0, 208(gp)
  lw t1, 156(gp)
  srli t1, s2, 2
  bne s3, a4, L23
  addi a4, s3, -51
  addi a5, s2, -37
  addi t1, a0, -6
L23:
  .word 0xffffffff
  sw a5, 240(gp)
  lhu a1, 170(gp)
  j L24
  addi s2, a1, 1
L24:
  mulh s4, a5, s3
  slt t0, t0, t2
  srli s4, a5, 7
  j L25
  addi s3, a2, 1
L25:
  mulhu a3, a2, s2
  lhu a5, 242(gp)
  slt a1, a3, a2
  divu a5, s2, a3
  bge a2, t2, L26
L26:
  srli s3, a0, 22
  bltu a1, a1, L27
  addi a0, a3, -55
  addi a2, a5, -61
  addi a5, a0, -53
L27:
  or t1, s2, a2
  sltiu t0, s2, 148
  sltu a0, a4, s4
  ecall
  sw a5, 16(gp)
  rem a1, t0, t1
  bgeu s2, a5, L28
  addi a3, a1, -42
L28:
  bne t0, a5, L29
  addi s2, s4, 61
  addi a1, s4, 32
  addi a5, t2, -8
L29:
  sra t2, t2, s4
  .2byte 0x0000
  lb a1, 111(gp)
  or a4, s4, t2
  lh s4, 30(gp)
  ecall
  ebreak
  lhu a0, 224(gp)
  sltiu a1, a2, 220
  mulhsu a4, t0, t1
  divu t1, a2, a3
  and t2, s4, a3
  mul a3, a1, a4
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

