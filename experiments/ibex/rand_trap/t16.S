  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1310924929
  li a1, -1178630117
  li a2, -2101367361
  li a3, 129806610
  li a4, 574394320
  li a5, -1156700101
  li t0, 1833083226
  li t1, 171561774
  li t2, -107888768
  li s2, -1973886158
  li s3, -505151008
  li s4, -695073833
  li s9, 0x40000000
  mulh t2, t1, t0
  sra t1, a4, t2
  mul a5, t1, s2
  add a0, t1, a1
  and t0, a2, a0
  xori a4, a4, 1746
  slti a4, t1, 1068
  j L1
  addi a5, s2, 1
L1:
  bge s3, a1, L2
L2:
  lh a0, 158(gp)
  add s2, a5, s4
  bltu a4, a3, L3
  addi a1, a4, 42
  addi t2, a4, -40
L3:
  srli t1, a1, 17
  sltiu s2, s2, 490
  sra t0, a2, s3
  lh a0, 178(gp)
  addi a4, a2, -1825
  add t0, s2, a4
  sll s2, t0, a0
  srl t0, a1, s2
  srl a4, s2, a1
  sub s2, a5, s3
  srl a3, a2, a3
  sub t1, a4, a2
  and a4, a5, a0
  sw a2, 32(gp)
  bne a2, a4, L4
  addi a3, s2, -59
  addi t0, s3, 22
L4:
  xor t2, a2, s2
  bltu a3, a5, L5
  addi a5, a3, -14
  addi a3, t2, 58
  addi a4, t0, -49
L5:
  sw t1, 0(gp)
  ecall
  sw t0, 184(gp)
  sltu a2, s4, a5
  andi s4, s4, 853
  and a2, s2, t1
  sra a5, s3, a0
  or t2, s4, a1
  sra s3, t0, t2
  slt a2, s3, a1
  sw a5, 60(gp)
  lw t2, 44(gp)
  sub a5, a4, t0
  slt t2, t0, a5
  sh a3, 50(gp)
  bne t0, t0, L6
  addi t1, s4, -45
  addi a5, a0, -36
L6:
  sltu a4, t2, t1
  xori s4, a3, 1980
  sltiu a2, a2, 81
  addi a1, a3, 1005
  sub a0, s2, t1
  lbu a4, 238(gp)
  or s3, a1, a5
  xori a1, a5, -1529
  xor s4, a3, a4
  bge a4, s4, L7
L7:
  bge a3, t2, L8
  addi t2, a3, -14
L8:
  mulhsu t1, s4, t1
  sll a0, a0, t1
  andi s4, t1, 626
  csrrw s2, mscratch, a0
  add t0, s4, a1
  add a4, a2, t1
  sll s4, a4, a0
  bne a2, s2, L9
  addi a4, t0, 63
  addi a1, a2, -4
  addi a5, a0, 44
L9:
  lbu t1, 97(gp)
  or a2, a2, a3
  and t0, a5, s2
  sra a0, a0, a5
  bge t2, s4, L10
  addi t1, s2, -36
L10:
  sw s2, 196(gp)
  lw a3, 204(gp)
  sra a5, t0, s4
  lw a3, 36(s9)
  sra s4, s3, a5
  slt a2, a1, a3
  or t1, s3, a4
  sub t1, t0, t1
  c.ebreak
  slli a0, a5, 10
  add s4, a4, a0
  sub t1, t2, s3
  ori a4, s2, 1968
  xor s3, a3, a3
  add a4, s3, s4
  sub t0, a3, a2
  sb s3, 58(gp)
  slti s2, t1, -255
  sh a5, 230(gp)
  slti a5, a0, -1775
  beq s2, a4, L11
L11:
  bne s3, a3, L12
  addi a1, s2, 33
  addi a5, t1, 40
  addi a1, a0, 6
L12:
  csrr a0, minstret
  sub a2, a1, a3
  beq s3, s2, L13
  addi t1, t0, 14
  addi a3, a4, 61
L13:
  sltiu t1, t0, -314
  mulh s2, a4, s3
  sw t1, 240(gp)
  lhu a1, 64(gp)
  lw s4, 16(s9)
  beq a0, a5, L14
  addi s3, a0, -52
  addi t1, t0, 51
  addi a0, s3, 54
L14:
  xori t1, t0, 160
  sw a1, 160(gp)
  remu t2, s4, a0
  sltiu t2, t0, -1386
  ecall
  srli a2, a4, 31
  slt a4, a3, a0
  sw t1, 76(gp)
  lw a4, 40(gp)
  lhu s3, 114(gp)
  sra a2, a4, s4
  sll s4, a2, a3
  slti s4, t1, 417
  xor a1, a2, s3
  andi s2, a4, 310
  xor s2, s2, t1
  xor s2, a4, a5
  sltu a5, s3, a1
  slt t0, t2, a1
  and a3, a4, t2
  sltu a0, s3, a1
  lhu a0, 216(gp)
  bgeu a4, a5, L15
  addi a5, a1, 27
  addi a4, a2, 9
L15:
  xor a4, a2, s3
  slt a5, a0, t2
  or t2, a2, s3
  j L16
  addi t2, s3, 1
L16:
  sw a1, 148(gp)
  lw a5, 232(gp)
  sra a5, s3, a1
  sra t2, t0, a4
  add a4, a5, s3
  xor a0, a1, a2
  slti s2, s3, -369
  and s4, t1, s3
  sll a2, a0, t0
  addi t2, t2, 1722
  sltu a2, t1, a4
  lw a0, 40(s9)
  .2byte 0x0000
  mul t2, s2, a1
  j L17
  addi s4, a2, 1
L17:
  andi a1, a5, -90
  srl s2, s4, a2
  and a1, a4, t2
  j L18
  addi a4, s2, 1
L18:
  sw s2, 60(gp)
  lw t2, 120(gp)
  lh s3, 12(gp)
  rem t2, t2, a2
  xori a4, a1, -1496
  rem s2, a4, t2
  lh a4, 66(gp)
  bne a0, s2, L19
  addi a1, s2, -24
  addi s3, s2, -10
  addi a3, s3, 58
L19:
  .2byte 0x0000
  sb s2, 228(gp)
  add a2, t2, t1
  sw a4, 172(gp)
  lw a3, 188(gp)
  srli a1, a2, 28
  sw a5, 96(gp)
  ecall
  lw a3, 60(s9)
  sub a5, a2, s3
  remu s3, t0, a5
  ecall
  xori t0, a3, 173
  srl t2, a1, a4
  bgeu a0, s2, L20
L20:
  bltu t1, t1, L21
  addi a3, s4, -42
  addi a5, a1, -33
L21:
  sub t2, t1, a2
  xori s4, t0, 41
  ecall
  remu a1, s3, a4
  divu a0, a5, a0
  add t1, t2, t1
  slti t1, a2, 1932
  csrrw a1, mscratch, a0
  srl a1, s4, a0
  or a1, s4, a5
  bge a2, a0, L22
L22:
  sw a2, 4(s9)
  mul a0, t0, t0
  sra t2, a3, s3
  divu t1, t0, t1
  sw t1, 192(gp)
  lw a0, 96(gp)
  bge t0, s2, L23
L23:
  sw a0, 112(gp)
  add a0, t0, a0
  beq a3, a5, L24
  addi s4, a3, 40
  addi a2, a5, 24
  addi a3, a4, 50
L24:
  beq a4, a3, L25
  addi a0, s2, -48
  addi a1, t1, -54
L25:
  slt s3, s3, s3
  srl a1, s3, t1
  add a4, a4, s4
  xori a4, a2, -1169
  c.ebreak
  and s3, s4, a2
  sltu a5, a1, s2
  addi a1, t1, -1495
  bgeu a2, a3, L26
  addi s3, a0, -38
L26:
  sb t2, 23(gp)
  lh s4, 116(gp)
  sub t1, s2, s4
  sh a3, 104(gp)
  srli a1, t0, 5
  add a3, t2, a2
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

