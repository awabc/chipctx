  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1681628404
  li a1, -1624122517
  li a2, -1101565439
  li a3, 1481139439
  li a4, 1335001170
  li a5, -1797597855
  li t0, -1717542585
  li t1, 1627731196
  li t2, 1170240282
  li s2, 495512814
  li s3, -933956546
  li s4, -1077820370
  li s9, 0x40000000
  li s10, 0x1ffffc
  mulh t2, t0, s4
  csrr a2, 0x5c0
  and a0, t0, t1
  sh t2, 12(gp)
  srai a3, t0, 3
  csrr a2, 0x5c0
  sw s3, 240(gp)
  lw a3, 212(gp)
  j L1
  addi a0, t2, 1
L1:
  sw t0, 128(gp)
  mulhsu t1, t1, a3
  sltiu s3, s4, -1298
  slti s4, a0, 1522
  sltiu a3, a1, 99
  addi s3, t1, 1072
  xori a2, s3, -1160
  sh a3, 218(gp)
  lhu t2, 116(gp)
  sra a0, a0, a5
  xor a5, a5, a3
  and a4, s4, a1
  ori t1, t1, 287
  beq s4, t1, L2
  addi t0, t0, 62
L2:
  sh s2, 68(gp)
  ori s3, a1, 1554
  slt t0, t1, a3
  lbu a3, 46(gp)
  sltu a2, a5, a4
  sw a5, 252(gp)
  lw t1, 4(gp)
  sb t1, 138(gp)
  slt a4, t1, a5
  ori a2, s2, -1323
  srli a1, s2, 3
  srai s3, a2, 11
  and t2, s2, a5
  and a2, t0, t0
  ori a5, t2, -1944
  csrrw a1, mscratch, t1
  j L3
  addi a0, a1, 1
L3:
  slt t0, t1, s4
  slt s2, s3, s4
  add a4, t0, t2
  sw s3, 100(gp)
  bgeu t1, a4, L4
  addi a1, a3, 30
  addi a2, a1, -63
  addi t0, a5, -46
L4:
  ecall
  ebreak
  srai s3, a1, 16
  sltiu s4, t0, -876
  sw a5, 168(gp)
  lw s4, 200(gp)
  ecall
  sll a1, a1, a4
  lhu t0, 176(gp)
  sltu s2, a0, t2
  ecall
  ebreak
  xor s4, s2, t1
  add t2, a0, a3
  c.ebreak
  sltu t0, s2, s3
  ori a1, a3, -1000
  bltu a4, t2, L5
  addi a3, t0, 4
  addi a3, s2, -59
  addi a1, s3, 32
L5:
  c.ebreak
  csrr a4, minstret
  ecall
  ebreak
  andi t1, t2, 220
  c.ebreak
  xor a5, a4, t0
  srl s3, t2, a3
  sw a1, 224(gp)
  lw a5, 152(gp)
  sltu t1, a2, t2
  sub a0, a3, s3
  lb t0, 53(gp)
  ori a5, s2, -997
  .word 0xffffffff
  csrr s4, minstret
  srl t0, a3, a0
  mulhsu a3, t2, a2
  srli a5, t0, 24
  sra a2, s3, a1
  sub t0, s3, a4
  sw t0, 188(gp)
  sll t1, t0, s4
  remu a2, t0, a2
  .word 0xffffffff
  csrr a5, minstret
  lb s3, 102(gp)
  mulhsu a0, a4, t2
  slt a0, t0, s4
  .2byte 0x0000
  srl t2, a1, a3
  slti a5, a2, -266
  slt t1, a2, a1
  slt a2, t0, s4
  slt t0, s2, a1
  div t1, t1, s2
  bltu s3, t0, L6
  addi a4, a1, -7
L6:
  add a3, s2, a2
  ori a4, s4, 1987
  sw t1, 24(gp)
  lw a0, 20(gp)
  ori a5, s4, 862
  sub s2, a0, t2
  blt s4, a5, L7
  addi a5, a1, -36
  addi s2, t2, 23
L7:
  csrr a2, 0x5c0
  sll t2, a5, a4
  and a1, t1, t2
  csrr t0, 0x5c0
  srl s4, s3, a3
  ori a0, a3, 388
  sltiu a4, t1, -1644
  bge t0, a4, L8
  addi t1, s4, -13
L8:
  sltu a3, s3, t0
  mul s4, s3, t1
  xori a5, a3, 863
  slt t0, t0, a0
  and a3, a3, a2
  xor a5, t2, t0
  mulhu a5, a2, s4
  slli a5, a1, 25
  sltu s2, a5, s3
  ori s3, a3, -1640
  beq s3, a0, L9
  addi s4, a2, 11
  addi a4, a1, -55
L9:
  bge t0, t2, L10
  addi a3, t0, 48
  addi s4, a3, 62
L10:
  xor t1, s4, s4
  sw a3, 16(gp)
  bltu t0, a2, L11
  addi t0, t1, 63
L11:
  xor a3, t2, a0
  srli a2, a1, 10
  add a4, t0, t2
  srai a4, a5, 9
  bltu a3, s4, L12
  addi a5, s4, -49
  addi t1, s3, 2
L12:
  sw a1, 96(gp)
  lw a4, 40(gp)
  csrrw a4, mscratch, t0
  and t1, a0, a3
  xor s4, a1, a0
  xor a0, a3, a5
  sltu t2, a2, a1
  or t1, a3, a2
  .word 0xffffffff
  srli a3, a4, 4
  lhu a3, 218(gp)
  slli a3, s2, 19
  sltu s3, a0, a0
  sltiu s3, t0, 724
  and t2, t1, a3
  sub t2, a1, t2
  sll a5, t2, t1
  .word 0xffffffff
  sll a5, t1, a1
  sh a4, 86(gp)
  addi a0, t1, 1432
  slli a5, a1, 4
  sw a5, 252(gp)
  sra t0, s4, t0
  sw s3, 112(gp)
  lw a0, 168(gp)
  slt a1, t0, s3
  slt t2, a0, t2
  lh s2, 150(gp)
  ori a0, a4, -354
  slt a1, t1, s4
  sra a2, s2, t2
  srl s4, s3, t1
  sll t1, a2, s2
  srli s4, s2, 8
  j L13
  addi a0, s4, 1
L13:
  slli t2, s3, 24
  sh s4, 224(gp)
  beq s3, a1, L14
  addi a1, a1, -24
L14:
  addi a1, t1, -1425
  xor a1, a5, a4
  sw a1, 204(gp)
  lhu a5, 146(gp)
  div a4, a4, a2
  slt t0, a0, a0
  add t0, s2, s3
  xor s2, a0, a2
  csrr t2, minstret
  j L15
  addi a0, s2, 1
L15:
  sw a2, 156(gp)
  lw a2, 68(gp)
  sw a1, 244(gp)
  lw t2, 56(gp)
  or s3, a0, s4
  divu s3, s3, s2
  slt s4, t0, a2
  sra s4, a5, a5
  sw a5, 136(gp)
  mulhu a0, a1, a4
  sll t1, a5, s2
  bltu a0, t2, L16
L16:
  slti s2, a2, -1444
  slli s4, a0, 21
  sltiu a0, a4, 1955
  slt a4, a2, s4
  add t0, a2, a0
  bltu t0, a3, L17
  addi s4, t0, 60
L17:
  lh a5, 128(gp)
  sw s3, 240(gp)
  lw a4, 88(gp)
  c.ebreak
  sub a5, s4, a5
  beq s2, t0, L18
  addi a0, t1, 37
L18:
  sw s4, 152(gp)
  lw a5, 4(gp)
  or a0, a0, a0
  lbu s2, 52(gp)
  sra t0, t2, t0
  add t2, a5, a5
  sll a4, s3, s4
  ebreak
  sb t2, 255(gp)
  add a2, a1, t2
  addi a1, a5, -252
  j L19
  addi t0, s3, 1
L19:
  xor t2, a0, s2
  sub a2, a5, a3
  ebreak
  slti a2, a2, -642
  xor a5, a1, t0
  or t2, s4, a2
  csrr t1, 0x5c0
  bltu a1, s2, L20
  addi s4, t1, 24
  addi a2, a0, 16
L20:
  mulhu a3, a0, t0
  addi t2, s2, 735
  bge s3, t2, L21
  addi t1, a4, 35
  addi t1, a5, -34
  addi a1, t2, 6
L21:
  sw s2, 72(gp)
  lw a2, 16(gp)
  ecall
  blt a2, s4, L22
L22:
  sw t2, 84(gp)
  lw t1, 164(gp)
  sw s3, 96(gp)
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

