  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -964394241
  li a1, -1608237151
  li a2, -248989631
  li a3, 2061286905
  li a4, -193534058
  li a5, -332882346
  li t0, -1182973647
  li t1, 1739265139
  li t2, 2006009812
  li s2, -2008933749
  li s3, -44659636
  li s4, 2011567232
  li s9, 0x40000000
  li s10, 0x1ffffc
  slt a5, s4, t0
  sltiu a4, t1, -511
  sh t0, 190(gp)
  srai t2, s2, 22
  sh a1, 3(s10)
  sw a4, 12(gp)
  lh a4, 240(gp)
  ori s3, s2, 1568
  sub s2, a2, a4
  sltu s3, a3, s2
  sltu s2, a5, a0
  xor s2, a4, a3
  lb a5, 106(gp)
  add a5, s4, a5
  sw a2, 56(gp)
  lw s3, 184(gp)
  sw s4, 216(gp)
  lw s4, 204(gp)
  sub s4, s4, a3
  .2byte 0x0000
  or s2, a2, t1
  sltu a4, s2, a3
  rem a5, a4, s4
  and t2, a4, a0
  sw s4, 0(gp)
  lw a3, 236(gp)
  and a3, a5, s4
  j L1
  addi a3, a1, 1
L1:
  sw a5, 252(gp)
  lw a5, 172(gp)
  and a0, t0, a0
  blt t1, a1, L2
  addi a1, s2, 43
  addi t2, s4, -18
  addi a0, a4, 62
L2:
  slt a4, s2, a3
  blt a5, a0, L3
  addi t1, a0, -6
  addi a3, a3, 49
L3:
  srai a2, a2, 29
  sll a0, a2, s2
  slti a5, a3, -184
  xor a1, s3, s3
  or a1, a2, t0
  slt t0, a2, a4
  sub a3, s3, a0
  lhu s2, 176(gp)
  sh s4, 36(gp)
  lh s2, 3(s10)
  sw t2, 92(gp)
  or a2, a4, s2
  slti s2, s4, -1988
  csrr t0, 0x5c0
  ebreak
  sw a5, 0(s9)
  bltu a5, a2, L4
  addi a5, a5, 11
L4:
  srli t1, a0, 11
  sra a0, a1, a5
  beq t2, a0, L5
L5:
  j L6
  addi a3, a1, 1
L6:
  andi a3, t2, -952
  slt s3, s2, t1
  sub a2, s3, a3
  rem t1, t1, t0
  .word 0xffffffff
  sltiu s3, s2, -932
  xor a2, t1, s4
  add t2, a2, s2
  lh s4, 116(gp)
  or a5, s2, a1
  sw a2, 168(gp)
  sll s2, s4, a0
  bne t1, s3, L7
  addi a3, a2, 20
  addi t0, t0, -27
L7:
  sw t2, 124(gp)
  lw s4, 16(gp)
  xor s4, t0, s4
  beq s2, a2, L8
  addi a4, a1, 31
L8:
  andi t2, a3, -618
  mul a0, a5, s3
  lbu a1, 227(gp)
  sll s2, a2, s4
  sw a2, 92(gp)
  lw a4, 44(gp)
  and a5, a5, s3
  and t2, t1, s3
  sw a2, 172(gp)
  lw a5, 244(gp)
  bgeu a5, t1, L9
L9:
  xor a2, t1, s2
  lw a1, 44(s9)
  and a2, a4, a2
  xori s3, t2, 571
  csrr a4, minstret
  srli a4, a3, 24
  divu t0, s2, a5
  sb t0, 12(gp)
  slti a2, a2, -1329
  srl a5, s4, a3
  slti a3, s2, -535
  sub t0, s2, a0
  sw t0, 32(gp)
  lw a4, 48(gp)
  srai s3, t1, 8
  srli t0, a0, 27
  addi s2, s2, -1197
  lhu a4, 90(gp)
  or s3, s4, a5
  ori a2, a2, -1142
  slt a5, a5, a4
  slt t0, t1, a3
  divu a0, s3, a0
  add a4, t2, a0
  andi a5, a3, 107
  xori s3, a5, 378
  sub t2, s3, s4
  ecall
  sll a0, s2, s2
  sw a5, 204(gp)
  addi a5, a3, -390
  srl a2, t0, t2
  mulh s4, a3, a2
  xori s3, a5, 1703
  or a1, s3, t0
  rem a1, t0, a5
  slti a2, a0, -1567
  sltu t2, t0, a5
  lw a3, 32(s9)
  andi a5, s3, 1068
  ori a0, s4, -495
  and s2, t1, a1
  sll a2, a0, a3
  srl a2, a0, t0
  and a3, a5, s4
  sra a1, a4, s2
  slt a5, a1, a5
  mul a5, a2, a0
  sub s2, t0, a4
  blt a0, t1, L10
L10:
  sll a1, a5, a4
  xor t0, s3, a0
  sw s4, 3(s10)
  j L11
  addi t0, t2, 1
L11:
  srl a4, t2, a2
  and a1, t1, t2
  lb t0, 151(gp)
  .word 0xffffffff
  sw s3, 16(gp)
  lw t1, 224(gp)
  sw a5, 176(gp)
  sw a2, 40(gp)
  lw a5, 208(gp)
  add t2, s3, a4
  xori t0, a1, -1865
  and s3, t2, t1
  xor a2, a0, a2
  sub s4, a2, a2
  ori a0, a2, -403
  beq a1, a0, L12
  addi s3, t1, -44
  addi a2, t1, -53
L12:
  .2byte 0x0000
  slli s3, a5, 21
  bltu t1, t2, L13
  addi a1, t0, -36
L13:
  divu a1, s4, s2
  xor t0, t0, a3
  ebreak
  sw a4, 0(s9)
  or a4, a2, a0
  srl s3, a1, a4
  sra s3, a0, t0
  mul s2, s3, a2
  sll t2, a4, t1
  sll t2, a2, a2
  lh s4, 3(s9)
  and t1, a1, s3
  xor a5, s2, a2
  slt t2, a3, t0
  sra a0, a0, t1
  j L14
  addi t1, a1, 1
L14:
  addi a1, a2, -1425
  add a4, s4, t2
  srl s4, s4, a0
  srl t1, s2, t2
  xori s2, a5, -1383
  sw s4, 32(gp)
  slli a1, a3, 25
  add s3, a2, t2
  bge s2, a5, L15
L15:
  or a0, a0, s3
  ori s2, a5, 1672
  xor t1, a5, a2
  addi s4, a0, 1993
  srli a5, t2, 25
  or a1, t0, a5
  slli s4, a1, 31
  sub s4, s3, a5
  andi s4, t1, 1975
  j L16
  addi s2, a4, 1
L16:
  mulhu s2, a4, t0
  ebreak
  sw a3, 0(s9)
  slti s3, a1, -1878
  srl s2, a5, t1
  csrrw t0, mscratch, t1
  xori a2, a1, 1600
  ori a1, s4, -1966
  remu a5, a2, t1
  j L17
  addi s3, a1, 1
L17:
  sw a4, 92(gp)
  lw a1, 180(gp)
  sw s3, 168(gp)
  mulhu t2, a4, a5
  sw a4, 120(gp)
  lw t2, 172(gp)
  sh a5, 168(gp)
  sw t1, 3(s10)
  sltiu s3, t1, -1109
  or t1, a4, t0
  beq s2, a4, L18
  addi a1, a1, -5
  addi s2, t1, -52
  addi a1, a3, 32
L18:
  add t1, a0, a5
  sltu a3, a1, s3
  xor a0, t2, s3
  bne a4, s4, L19
L19:
  bge a1, s2, L20
  addi a2, s4, 31
  addi t1, s4, 13
  addi a1, s3, 63
L20:
  and s4, t2, a1
  ori a1, s3, -143
  slt a0, a4, a2
  and t2, s3, a4
  lh a3, 238(gp)
  sra t1, a4, s2
  ebreak
  sh s3, 8(gp)
  srl a0, a3, a3
  ebreak
  sw a0, 0(s9)
  divu a0, t2, a0
  andi a0, t1, 1623
  sll s3, t2, t1
  bgeu a0, s4, L21
L21:
  sra t1, a5, t0
  slti s3, a3, 186
  ori t2, a1, 1011
  lb t1, 10(gp)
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

