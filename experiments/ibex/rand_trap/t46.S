  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 257723910
  li a1, 1387198298
  li a2, -216917006
  li a3, -1692422742
  li a4, 1887287639
  li a5, -706144186
  li t0, -1949884082
  li t1, 1357440608
  li t2, 783030513
  li s2, -1717265552
  li s3, 1392731236
  li s4, -527386602
  li s9, 0x40000000
  li s10, 0x1ffffc
  sll t2, s2, s2
  j L1
  addi s4, a0, 1
L1:
  and s2, a2, s2
  slti t2, a0, 901
  slt a5, s2, a2
  or a2, a1, a2
  sra a4, a4, a5
  and t2, t0, t0
  add a5, t2, a3
  sw s4, 184(gp)
  lw s3, 100(gp)
  csrr a5, minstret
  j L2
  addi a2, a0, 1
L2:
  .word 0xffffffff
  lw a0, 2(s10)
  ecall
  bne s2, t0, L3
  addi a0, s3, 29
L3:
  slt a3, a1, a0
  divu t0, t1, a4
  sltu s2, a4, s2
  lw t2, 2(s10)
  lbu a3, 129(gp)
  lh a5, 132(gp)
  lb a4, 29(gp)
  .2byte 0x0000
  xori a5, a1, 351
  sh a3, 106(gp)
  ebreak
  lw a5, 0(s9)
  ecall
  srai a2, a5, 15
  lbu t2, 68(gp)
  add a1, a3, a3
  blt s3, t0, L4
L4:
  or a3, s3, t0
  add t0, a1, t2
  lw s2, 0(s9)
  ecall
  srl a1, a2, t2
  sra a1, t1, t2
  sltiu a0, t0, -186
  bgeu a0, t2, L5
  addi a2, a3, 9
  addi s2, a2, 54
  addi a5, a1, -41
L5:
  lh a3, 38(gp)
  sub s3, t2, a5
  mulh a3, a4, a4
  lb s4, 251(gp)
  sltu t0, t2, a3
  slli s4, a4, 28
  divu a2, t0, a1
  slti s3, s3, -1875
  lw s4, 0(s9)
  ecall
  sw a3, 140(gp)
  lbu a5, 53(gp)
  or t2, a3, a2
  slt a0, t0, t0
  ori a1, s2, 1327
  lbu s2, 205(gp)
  sw s3, 104(gp)
  lw a0, 108(gp)
  j L6
  addi a0, a2, 1
L6:
  bgeu a2, t2, L7
L7:
  bne t0, s2, L8
  addi a3, a3, -44
  addi t1, t1, 56
L8:
  mul s3, a3, s2
  sra a3, t1, a3
  sw a2, 156(gp)
  mulh t2, s3, a5
  sub a4, a2, a2
  sltu a0, a5, a0
  sll a3, a3, a3
  slli s4, s4, 24
  slli s2, t1, 0
  div a4, t0, s4
  sll t0, a5, a4
  lhu a5, 2(gp)
  slt t1, t2, a0
  sub a0, a1, a3
  srli a3, a5, 3
  sra a2, t2, a1
  mulh s4, a2, s4
  c.ebreak
  sub a1, s2, s3
  csrrw a0, mscratch, a2
  sub t1, s2, a1
  sw t0, 96(gp)
  lw a3, 48(gp)
  slti s3, s4, -1536
  and a1, a1, a5
  bge t0, s4, L9
  addi s3, t1, 51
L9:
  ori t1, a1, -1775
  add s4, a1, a5
  and a2, a5, s3
  addi s4, a5, 1429
  ecall
  sltu s2, s3, a2
  sw t1, 176(gp)
  lw a1, 92(gp)
  sh a5, 3(s10)
  sub a3, s3, t2
  srl a2, s4, t0
  sra a2, t0, a4
  mulh t2, a5, t1
  lw s4, 1(s9)
  or s4, t1, s2
  rem t0, a1, t1
  div t1, s3, a3
  lb a4, 253(gp)
  div s3, t1, a0
  sltiu a0, t2, -1473
  sb a1, 250(gp)
  or s3, a3, s3
  sw a3, 20(gp)
  rem t0, s4, a1
  or s2, s3, a4
  bne a3, a0, L10
  addi s4, a3, -26
L10:
  sw a3, 124(gp)
  sll a2, a2, t1
  sltiu t2, a1, -1956
  sll a4, a3, a1
  lbu a0, 204(gp)
  add s3, a4, a1
  sra s4, a0, a5
  sra a3, a1, t1
  lbu a1, 209(gp)
  sra t1, s2, s2
  sub t1, t2, s2
  lb s4, 186(gp)
  sub s4, a2, a3
  rem s3, a2, a3
  slt t2, s3, s3
  slti a0, a2, 509
  sra a0, s3, a5
  slt t1, a0, a2
  sltu a5, a1, a5
  div s3, a4, a3
  srl a4, a4, s2
  sra t0, a3, a1
  beq t1, a3, L11
  addi a2, a1, -59
L11:
  sltiu s4, a3, -58
  slt a2, s2, t1
  mulhsu s3, a3, t2
  blt a0, a3, L12
  addi a0, s3, -44
L12:
  or a1, a5, a2
  csrrw s4, mscratch, a1
  ori a2, t0, 1238
  sra s2, t0, a0
  slt s3, a0, t2
  sh a3, 82(gp)
  slli t2, a0, 31
  srai a1, a1, 22
  remu a4, s2, s3
  sltu s3, a4, a4
  slt t1, a0, a3
  slt s2, s2, t2
  srli t2, t0, 2
  srl s4, a3, t2
  ori a0, s4, -1184
  sw a2, 208(gp)
  bgeu a2, a0, L13
L13:
  sll a0, t0, s4
  lb a1, 93(gp)
  bgeu t0, s3, L14
L14:
  srli a3, t1, 14
  sw a1, 180(gp)
  lw a3, 144(gp)
  sw t0, 108(gp)
  bne a2, a2, L15
  addi t0, s4, 19
L15:
  csrr s3, minstret
  bgeu a2, t1, L16
L16:
  add a2, a0, t2
  sw s4, 28(gp)
  lw a2, 176(gp)
  sra a4, a5, a4
  add a2, a0, a4
  sb a0, 62(gp)
  addi s2, s4, -56
  slli a2, t1, 11
  xori a5, a0, 1546
  xori a4, t0, -945
  sw a2, 96(gp)
  lw a4, 2(s10)
  sw a0, 64(gp)
  lw t2, 204(gp)
  ori a0, s4, -1519
  bgeu s4, a5, L17
  addi a0, a3, -53
  addi s4, s2, 46
L17:
  srli s3, a0, 28
  mul t0, s2, a4
  sra a5, a1, a3
  sw a4, 76(gp)
  lw t1, 156(gp)
  andi a0, s2, 327
  lh t0, 0(gp)
  or s3, a0, a2
  sw t0, 180(gp)
  lw a0, 96(gp)
  beq a0, t2, L18
  addi a2, a0, 13
L18:
  mulhu a0, a1, a2
  bne t2, s3, L19
  addi a5, t2, 2
  addi a1, a0, -37
L19:
  or t0, s2, t2
  remu a2, a1, a3
  mulhu s2, t0, s2
  slt t2, a1, a1
  sw a4, 204(gp)
  csrr t2, minstret
  or t0, a0, a1
  sub s2, s2, s2
  ebreak
  sw a1, 0(s9)
  lh t2, 216(gp)
  sltu t2, a1, a4
  ebreak
  sw t1, 0(s9)
  slt a4, s4, t0
  srl a2, t2, t0
  sltu a4, s3, s4
  addi a0, t0, -1774
  lb t1, 129(gp)
  slt a0, s4, s2
  andi s4, t2, 1692
  remu a4, a3, a3
  slt a4, a5, a4
  lw a2, 2(s10)
  sub a0, t2, a0
  srl t2, a1, s3
  remu t1, a3, a0
  xor a0, t2, a4
  sltu t0, s2, a1
  sub t2, a1, s3
  sltu a0, a5, t1
  lh a2, 3(s10)
  ecall
  srl a4, a0, a5
  slti s2, t2, -537
  j L20
  addi s3, t2, 1
L20:
  and a1, a4, t0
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

