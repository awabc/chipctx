  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 341442355
  li a1, -460789589
  li a2, -2146583306
  li a3, -1109140943
  li a4, 464219609
  li a5, 1560834242
  li t0, -505958259
  li t1, 2053500068
  li t2, 200492621
  li s2, 760679422
  li s3, 181776220
  li s4, 333451362
  li s9, 0x40000000
  li s10, 0x1ffffc
  sll t2, s2, s3
  sltiu s3, a0, -1781
  lb s4, 218(gp)
  blt s2, a0, L1
  addi t0, s2, -11
  addi a0, s4, 35
  addi a5, a1, -35
L1:
  sll t0, t0, t1
  srai s2, s2, 22
  div t1, t0, a5
  ori a5, s2, -1905
  bne a1, t0, L2
  addi s3, a2, -15
  addi a5, t2, 0
  addi s2, s4, -19
L2:
  lbu a1, 0(gp)
  andi a3, a2, -1349
  slli s4, a5, 10
  sw s3, 204(gp)
  lw t0, 140(gp)
  add s3, t1, s4
  bne a1, s4, L3
L3:
  sll t2, s2, s4
  sw t1, 52(gp)
  lw a0, 88(gp)
  lh a5, 2(gp)
  lw t2, 0(s9)
  ecall
  bge t2, s2, L4
  addi t1, s2, -30
  addi t0, s2, -55
  addi a4, a3, 0
L4:
  sll t0, a5, a0
  or s2, a3, a3
  srl a2, a2, a1
  sltu s4, a1, s4
  sll a5, t1, s4
  addi t2, a3, -718
  sltu a1, a0, t1
  sltu s2, a4, a3
  sw s3, 32(gp)
  sw s2, 240(gp)
  lw a4, 48(gp)
  sw a1, 52(gp)
  sw a1, 3(s10)
  sw a2, 132(gp)
  lw a5, 0(s9)
  ecall
  slti a4, t1, -152
  sltu s4, a3, a4
  sw t0, 148(gp)
  lw s2, 52(gp)
  div a5, t2, s3
  and a4, a5, t0
  add a3, s2, s4
  sw s2, 160(gp)
  and a0, t1, t1
  ori a1, a4, 1535
  rem t0, s4, a2
  sw a4, 84(gp)
  bltu a3, t2, L5
  addi s3, a4, 8
L5:
  sltu a0, t1, a4
  divu t0, a5, t0
  slt t2, a2, a1
  sltu s3, t0, a3
  addi a1, a5, -1496
  beq t0, a4, L6
  addi a5, s4, 59
  addi a5, a2, 39
  addi a0, t0, 11
L6:
  lh a2, 166(gp)
  remu a5, s3, t2
  sll t2, a3, t2
  sra s3, s3, s4
  and t0, a4, s3
  srli a1, a3, 2
  sw a0, 240(gp)
  lw t0, 200(gp)
  add s2, a5, a0
  sltu t1, s4, s3
  sw t1, 3(s10)
  sll s4, a2, s2
  srl s3, t2, a3
  sub s4, a5, a3
  and s2, s3, s4
  sh t1, 246(gp)
  sw t2, 196(gp)
  sll a3, t1, t0
  sltu a4, t0, a3
  sltu a1, t2, a1
  xori a0, a1, -18
  or t2, a4, a3
  addi t0, a2, -1400
  sw t2, 180(gp)
  lw s3, 88(gp)
  xori s3, s4, -2033
  sw s3, 72(gp)
  lw t0, 156(gp)
  beq s2, a4, L7
  addi t0, t1, 17
  addi t0, a4, 4
  addi t0, t0, 27
L7:
  sltiu s3, s2, -279
  div a5, a2, t1
  sltiu t1, t0, -613
  andi a5, t2, 1015
  sw a4, 32(s9)
  srli s3, t2, 2
  bne a1, t1, L8
  addi t0, a0, 59
  addi s3, a0, -17
L8:
  mulhu a3, a1, s2
  sub s3, t1, a4
  sh s2, 110(gp)
  ori t1, s4, -60
  and a1, a5, s4
  j L9
  addi a2, a2, 1
L9:
  lb t2, 44(gp)
  sltu s2, s2, s2
  xor t1, t1, t0
  ori a4, s4, -71
  j L10
  addi a2, a5, 1
L10:
  lw a4, 1(s9)
  csrrw a4, mscratch, a4
  addi a1, a1, 379
  slt a4, s2, t2
  c.ebreak
  beq a5, a2, L11
  addi a2, t1, -57
L11:
  add s2, t2, a0
  sh s2, 32(gp)
  sra t2, a3, a1
  sw s2, 224(gp)
  lw t0, 16(gp)
  ori a5, s3, -495
  beq t0, s4, L12
  addi t0, a5, 10
  addi a2, a0, 26
L12:
  slt a3, a3, s3
  sltu a4, a4, a0
  or a1, t0, s2
  andi a3, s2, 1485
  srai a2, s3, 24
  sll s2, t1, a4
  lh t0, 144(gp)
  sw s2, 44(gp)
  lw a1, 252(gp)
  slt a4, t2, a4
  xor s2, s3, t1
  divu t0, a1, a1
  slt a4, a5, s3
  srl a0, a5, a1
  or a4, s2, a4
  c.ebreak
  blt a5, s2, L13
  addi a5, a2, -20
  addi s2, s3, -22
  addi t1, a3, 62
L13:
  sll a4, a0, s3
  bne a2, a5, L14
L14:
  sltu t0, a1, s2
  xor s4, s4, t0
  sh t1, 110(gp)
  mulhu t1, s3, a4
  csrrw t0, mscratch, a2
  remu a0, t2, a0
  lh t2, 250(gp)
  and a5, a5, s2
  or a1, s4, a4
  srai a4, s4, 26
  xori a3, a2, -1296
  sll t2, t2, s4
  sub t1, s3, s3
  sra s3, a0, s3
  csrr a4, minstret
  lhu s2, 194(gp)
  rem a3, a0, t0
  sra a3, a0, a1
  or s4, a3, s3
  ori s4, a3, -1295
  beq a0, s3, L15
  addi a3, a5, -50
  addi s3, a1, 37
  addi a5, a0, -5
L15:
  andi a5, t1, -1388
  or t1, s3, a4
  andi t1, t1, -29
  and s4, a3, a2
  div a4, t1, a1
  slt a4, a5, t1
  sra t0, a0, s4
  slt a0, t2, a5
  sll a2, a1, a3
  bne t1, a0, L16
L16:
  add s3, t2, a2
  srl a5, a5, s4
  xori s4, a2, -1487
  bne a1, a3, L17
  addi t0, s3, 11
  addi a1, a2, -5
  addi s4, t1, -47
L17:
  j L18
  addi t0, t1, 1
L18:
  srli a2, t1, 20
  sll a0, s2, s3
  sb a0, 175(gp)
  addi t0, t0, 1383
  lb t1, 110(gp)
  slt a4, a1, a3
  sll s3, a2, s3
  lhu s2, 144(gp)
  sub s4, t0, a4
  mulhu s3, t2, a2
  sltu a4, s3, a3
  lbu a4, 90(gp)
  slt a5, a1, a1
  slt a2, s2, s2
  sra s3, a0, t0
  sub a3, t2, a2
  slti a5, t2, -497
  bne a5, a0, L19
  addi s2, t0, 63
  addi s3, a1, -39
  addi t2, s2, 27
L19:
  sll a5, t1, t2
  xor t1, t1, a5
  sw a4, 204(gp)
  lw a4, 168(gp)
  sub a5, a0, a3
  sll t0, a0, a4
  lhu t2, 232(gp)
  sll a4, t1, a2
  slt a0, a4, t0
  sb s2, 203(gp)
  ebreak
  addi t0, a2, -146
  mulh a0, a2, s4
  sll a4, s2, a3
  sub a4, a2, a3
  or a1, a3, a3
  lbu a0, 66(gp)
  slli a0, a4, 27
  sw a2, 20(gp)
  j L20
  addi s2, t0, 1
L20:
  and t2, a4, t0
  sltu a2, t1, s4
  srli s2, s4, 2
  xori a1, a3, -859
  slli a4, t2, 16
  add s2, s3, a5
  lhu a1, 62(gp)
  slt a3, a1, t2
  lhu t2, 252(gp)
  sll s2, t0, t1
  slti a2, a0, -560
  sll a2, a3, t1
  sw a5, 148(gp)
  lw a4, 88(gp)
  sltu s4, s2, t0
  sltu a5, a0, s4
  sub a4, a1, t0
  or a2, t0, s2
  sw s2, 32(gp)
  lw s3, 116(gp)
  slli t2, a5, 22
  j L21
  addi s4, t1, 1
L21:
  blt s4, t2, L22
  addi a0, t0, -43
L22:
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

