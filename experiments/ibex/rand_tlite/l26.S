  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 2139802115
  li a1, -1230054500
  li a2, -1906685690
  li a3, -434593608
  li a4, 616218017
  li a5, 961919989
  li t0, -1023064488
  li t1, 1594309054
  li t2, 896475963
  li s2, -364087024
  li s3, -881521968
  li s4, 61402312
  li s9, 0x40000000
  li s10, 0x1ffffc
  slli a3, a1, 6
  addi t0, s4, -1401
  beq s4, a0, L1
  addi t1, a4, -59
  addi t1, t2, -63
  addi s4, s3, 63
L1:
  mulhu s3, a0, a2
  slt t2, t1, a1
  add t0, a0, a4
  srli s4, a0, 31
  sltu t0, a5, a5
  ecall
  ebreak
  slti t2, t2, 751
  addi a0, a0, -1278
  mulhsu a1, a4, t2
  ebreak
  ori s3, a1, 1099
  xori s2, t1, -334
  sll a0, a0, s3
  and s4, a1, s3
  srl a2, a4, a0
  addi a4, t0, -543
  andi t0, a0, 490
  sw s2, 116(gp)
  lw s3, 108(gp)
  srl a4, t0, s4
  slt a5, t1, a3
  sll s2, s2, t1
  blt s2, a3, L2
  addi a4, s4, 35
L2:
  remu t0, a5, a4
  add a5, a0, t0
  lh t2, 68(gp)
  lh s3, 134(gp)
  sll a3, s4, a2
  .word 0xffffffff
  csrr t2, minstret
  sub t2, a2, a2
  srl t2, a0, t0
  srl a1, a4, s2
  lhu s3, 18(gp)
  .word 0xffffffff
  sub a1, a0, s2
  and s4, a2, a4
  sub s4, t2, a2
  j L3
  addi a4, a1, 1
L3:
  bgeu t2, s3, L4
  addi a1, a1, 59
L4:
  mul s2, a0, a1
  srl a5, s2, a3
  sll t2, a0, s2
  srl a3, a3, a0
  and t0, s3, a3
  sll a3, a4, s3
  ecall
  ebreak
  mulhsu s4, t1, t0
  xori a5, s2, -494
  slt s3, a2, a1
  sw s3, 180(gp)
  lh a3, 130(gp)
  ecall
  ebreak
  slt t1, t1, a0
  srl t2, s4, s2
  ori t1, s4, -418
  lhu t1, 158(gp)
  addi t2, a2, -1435
  srai t2, t0, 8
  sw s2, 212(gp)
  j L5
  addi a1, t0, 1
L5:
  sw a2, 128(gp)
  lw a5, 52(gp)
  slt a1, a0, t0
  srl a4, t2, t0
  add t0, s4, a1
  xori s4, a1, -1336
  sw t0, 64(gp)
  xor t1, t1, s4
  sw t0, 88(gp)
  lw t1, 100(gp)
  srl a0, a2, s3
  bltu s3, a5, L6
  addi a0, a5, -60
  addi t0, s4, 46
  addi s2, t0, 11
L6:
  mulhu a4, t1, a3
  srl s4, a2, t0
  slt a5, a1, t2
  rem t0, s3, a3
  mul a4, s3, a5
  lbu t0, 67(gp)
  sra s2, a4, t2
  mulhu a1, t2, t0
  bltu a4, t2, L7
  addi t1, t2, -28
  addi t0, s2, -20
L7:
  .word 0xffffffff
  add a0, t2, t1
  mulh s3, a2, t2
  bgeu a3, a4, L8
L8:
  sub s4, t0, a4
  and a3, a5, a3
  blt t2, a0, L9
L9:
  add a4, a4, t1
  j L10
  addi s2, a5, 1
L10:
  sw t2, 204(gp)
  lw t2, 224(gp)
  slt a2, s4, a3
  sw a3, 156(gp)
  lw t2, 252(gp)
  xor s2, t0, a2
  bne t1, a5, L11
  addi t0, s4, -64
  addi s2, a1, 4
  addi t2, t0, -42
L11:
  sub t0, a0, t1
  sw t2, 132(gp)
  lw a0, 244(gp)
  or t2, s2, t0
  sltiu t2, a5, -1686
  sh a0, 102(gp)
  bgeu t2, a1, L12
  addi t2, a5, 63
  addi a3, a3, 57
L12:
  sll a1, t0, s2
  bne s4, t0, L13
  addi a0, a2, 37
L13:
  slti s2, a5, -1031
  or t0, a2, t0
  srai s4, a2, 23
  j L14
  addi s2, s2, 1
L14:
  sra t2, a1, a2
  rem a1, t2, a3
  blt t2, s2, L15
L15:
  sltiu a2, a0, -545
  rem s3, s3, t1
  slli s3, t1, 7
  lbu a5, 49(gp)
  addi a1, a1, 1690
  sll a3, t2, a4
  slt t0, a3, s2
  sw s4, 28(gp)
  ori t0, s3, -934
  sw a3, 0(gp)
  lw a0, 224(gp)
  bgeu t1, a4, L16
  addi t2, s4, -35
  addi t0, a2, 17
  addi a5, a5, -60
L16:
  sw t2, 124(gp)
  lw a0, 0(gp)
  sw a2, 252(gp)
  ori a5, t2, 2009
  sw a0, 140(gp)
  and s2, a4, a2
  sra a0, a0, a2
  j L17
  addi s3, t2, 1
L17:
  ecall
  sw s2, 32(gp)
  lw s2, 232(gp)
  sll a1, t0, s2
  ecall
  ebreak
  sw a1, 216(gp)
  lw a1, 208(gp)
  div a2, a2, a3
  xor t2, a3, t1
  andi a3, t0, -832
  slti a0, t0, -2017
  bne t1, a2, L18
L18:
  sub a4, a4, a4
  sll a0, a3, t1
  xori a4, s3, 475
  sra t1, a5, a1
  blt a2, a2, L19
  addi a2, a2, 47
L19:
  add a3, a1, a1
  csrr t0, minstret
  add s4, s4, t1
  .word 0xffffffff
  csrr t1, minstret
  or s3, a1, s2
  or t1, t0, t0
  andi s3, t1, -1236
  srli a1, a1, 25
  xor a5, s3, t2
  csrr t2, 0x5c0
  sw a2, 168(gp)
  lw t0, 156(gp)
  sb a3, 236(gp)
  srl t0, s2, s4
  blt t0, t2, L20
  addi s2, t2, 5
  addi a2, s2, -10
  addi a2, t1, 56
L20:
  j L21
  addi a4, t2, 1
L21:
  srl a4, t0, s2
  rem t2, s2, s2
  slt a5, t2, s3
  sltu t0, t0, a0
  sb s2, 127(gp)
  sltu s3, a1, a0
  bgeu s4, a2, L22
  addi s4, a5, -3
  addi t2, s4, -10
L22:
  sra a2, t2, a3
  .word 0xffffffff
  csrr a2, minstret
  sltiu t2, a5, -695
  srai a1, t0, 27
  slli t1, a1, 29
  sw s2, 232(gp)
  csrrw s3, mscratch, s4
  sub t2, t0, a3
  mulh a0, a1, a5
  sub a4, a5, a1
  or a1, a0, a1
  ecall
  csrr t2, minstret
  c.ebreak
  lh a3, 122(gp)
  add s2, t2, a1
  div a5, s2, s4
  bgeu a1, a1, L23
  addi a3, a5, -13
  addi a2, t2, -49
L23:
  mulhu s2, a3, a5
  or a5, s2, a1
  rem t2, s3, t0
  sll t2, t2, a1
  srl t2, s2, s4
  add a1, t2, s3
  lbu t0, 84(gp)
  xori t2, a1, 2036
  csrrw s4, mscratch, a3
  slt a4, a1, a0
  .word 0xffffffff
  csrr a5, minstret
  addi a0, s3, -358
  ori t2, s2, 435
  rem t0, s4, t2
  sw s2, 40(gp)
  lw t0, 216(gp)
  ori s4, t2, -184
  sra a1, a1, t2
  slti s4, a1, -538
  slt a0, a4, t0
  sw t2, 100(gp)
  sltu s4, s4, s3
  srli s4, s3, 22
  bge a2, a3, L24
  addi a0, t1, 17
L24:
  sw s4, 248(gp)
  srai a3, s4, 4
  mulh s3, t2, a1
  srli a2, a0, 6
  slt a3, a0, s4
  ecall
  ebreak
  ori a5, t2, 314
  slt s4, t1, s2
  rem s4, a2, a5
  slli a5, a2, 31
  sw s2, 248(gp)
  xor a2, a2, a3
  sw s4, 172(gp)
  lw a2, 44(gp)
  sub t2, a3, a1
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

