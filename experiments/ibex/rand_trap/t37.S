  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1280505427
  li a1, 125335796
  li a2, -264588333
  li a3, 1534776386
  li a4, 880539098
  li a5, -1122871758
  li t0, 1735718273
  li t1, -1479349993
  li t2, 352371724
  li s2, 1049032364
  li s3, 398695873
  li s4, 479733114
  li s9, 0x40000000
  li s10, 0x1ffffc
  slt t1, a3, t1
  div t1, t1, t2
  slli s2, a1, 12
  div t1, s3, a4
  slt s2, a4, a0
  srl a1, a3, t2
  lh s4, 160(gp)
  beq a3, s4, L1
  addi s4, a0, 26
  addi t0, a2, -47
L1:
  lbu t1, 95(gp)
  j L2
  addi a1, a4, 1
L2:
  sra a3, s2, a4
  bge a1, a3, L3
  addi a2, s4, -34
  addi a3, t0, 15
  addi s4, t2, 53
L3:
  lhu s2, 190(gp)
  .2byte 0x0000
  ori t1, a4, 548
  slti s2, t2, -1627
  sub s4, a5, t2
  slt t2, a0, a4
  sw s3, 32(s9)
  srl a3, a2, a5
  blt t2, t0, L4
  addi a5, a0, 40
  addi t1, a2, -14
L4:
  sll t0, a5, a2
  xor s2, t2, a4
  bltu a0, a3, L5
  addi a4, a5, 54
L5:
  bge a0, s2, L6
  addi t0, a3, -52
  addi t2, a5, -35
L6:
  sw t1, 184(gp)
  slt t1, t2, s2
  bge t0, a1, L7
  addi s4, a2, -35
L7:
  srai t2, t2, 8
  add a5, a3, t0
  csrr a2, minstret
  sw a4, 220(gp)
  lw t2, 216(gp)
  div t1, t2, a5
  rem a0, a5, a5
  sw a5, 208(gp)
  lw s4, 116(gp)
  andi a2, t0, -295
  lh s3, 3(s9)
  ecall
  add a0, a2, a3
  sh s2, 3(s10)
  j L8
  addi a0, s2, 1
L8:
  sw s4, 220(gp)
  lw a2, 144(gp)
  sw a3, 28(gp)
  add s4, s2, t2
  sb a0, 181(gp)
  or a1, a0, s4
  lw a4, 2(s10)
  xor a3, t2, a3
  srai t1, a1, 4
  sw a1, 20(s9)
  j L9
  addi t2, t2, 1
L9:
  lb t0, 228(gp)
  lw t1, 20(s9)
  slt t0, a5, t0
  addi s2, a0, 1427
  srl t1, a5, s3
  .word 0xffffffff
  lw s4, 2(s10)
  srli a0, s4, 15
  j L10
  addi t2, a2, 1
L10:
  or a5, a3, s2
  and a3, t2, a1
  srai s2, a5, 15
  or s3, a4, a0
  slt t1, a0, a4
  div a3, t2, a3
  divu s3, a2, a4
  slt t0, a4, t1
  add s3, s2, a3
  mul a4, s3, a5
  .word 0xffffffff
  slt s2, a2, a3
  xori a3, a3, -641
  j L11
  addi t0, a1, 1
L11:
  sra a0, a1, a4
  xor s4, t2, a4
  sra a5, s3, s3
  slt a5, a3, a3
  and a5, s3, a4
  sh a1, 3(s10)
  xor a1, a4, a4
  sub a3, a0, a5
  srli t0, s3, 10
  lh a5, 3(s10)
  sltiu s3, s3, 534
  sw a3, 3(s10)
  ori a1, t1, 66
  sw s3, 184(gp)
  lw a3, 148(gp)
  blt t0, t2, L12
L12:
  blt t0, s3, L13
  addi s2, a4, 54
  addi t0, a2, 43
  addi a4, a3, -60
L13:
  sw a3, 148(gp)
  or s2, s3, a2
  j L14
  addi a5, a0, 1
L14:
  sub a3, t2, a0
  xori a5, t1, -782
  slli s2, a4, 10
  xor a1, a0, t1
  mulh t1, a3, t1
  bgeu a4, s3, L15
  addi a2, a2, 60
  addi t1, a3, 54
  addi a2, t2, 40
L15:
  srli s2, a4, 23
  slt s2, t2, s2
  div a5, a0, t1
  xor a3, a5, a3
  mulhu s3, t1, t0
  bge a0, a5, L16
L16:
  sra s2, a5, a4
  slt a4, a0, t2
  sub a5, s3, s2
  ori a3, s2, -325
  slt t1, t1, a0
  sw t1, 16(gp)
  sh a5, 3(s10)
  sra s4, a2, a4
  xori t0, t2, -136
  bge a1, t2, L17
  addi a2, s4, 9
L17:
  xori s4, a2, 377
  rem a2, a3, a0
  or a0, a3, t0
  or a4, a0, a0
  lw a1, 0(s9)
  ecall
  sw t1, 128(gp)
  lw a4, 88(gp)
  .2byte 0x0000
  sw s4, 228(gp)
  xori a1, a4, -1044
  sra s4, t0, a0
  srl s4, a3, a0
  lbu a0, 202(gp)
  and s2, s3, s2
  sw a4, 28(gp)
  lw a5, 68(gp)
  srl a2, a0, s3
  slt a1, a2, s2
  remu a4, t1, a3
  sw a5, 164(gp)
  blt a0, a1, L18
  addi a5, a3, 34
  addi a4, t2, -29
L18:
  ori s4, a2, 532
  slti a2, s2, 409
  div s2, s4, a4
  sw s2, 116(gp)
  lw t1, 12(gp)
  lhu s4, 118(gp)
  xori a3, t2, -875
  add a1, a4, s4
  lb a1, 117(gp)
  rem t1, a4, s3
  sw s3, 48(gp)
  lw s3, 76(gp)
  j L19
  addi s2, a0, 1
L19:
  sw a2, 108(gp)
  lw a3, 148(gp)
  lh a2, 50(gp)
  blt s2, t0, L20
  addi s3, a0, 60
  addi a1, a0, 47
L20:
  rem a3, t2, t1
  sltu t0, a0, a5
  and a0, s4, a3
  sub a5, a5, t1
  bgeu a0, a3, L21
  addi t1, t0, 5
  addi a3, t0, 45
L21:
  srl s4, a1, s2
  slt a5, a0, a1
  or t2, t1, a4
  slt t2, s2, s4
  j L22
  addi a2, s3, 1
L22:
  and a2, s3, a4
  sub a3, s2, s3
  j L23
  addi s4, s4, 1
L23:
  mulh a2, a0, s3
  blt a2, s2, L24
  addi t1, s2, 17
  addi t0, t1, -59
  addi a5, t0, -39
L24:
  slt t0, t0, a3
  sltu a5, t0, s4
  srl a0, a1, t1
  add s3, s3, t0
  addi s4, a5, -1027
  sw t2, 28(gp)
  lw t0, 172(gp)
  and a0, s2, t2
  lw a0, 0(s9)
  ecall
  ori a2, a4, 1879
  xori a2, s4, -856
  mulhu a5, a0, a4
  csrr a1, 0x5c0
  .word 0xffffffff
  and a2, a5, s2
  c.ebreak
  ori a0, a2, 186
  addi s4, s3, 1857
  sw s3, 84(gp)
  lw a1, 208(gp)
  srli a1, a0, 8
  lbu t1, 119(gp)
  sw a2, 184(gp)
  lw a1, 200(gp)
  sw a5, 16(s9)
  sw t2, 64(gp)
  lw s2, 248(gp)
  ori a4, a4, -1624
  or a5, s2, a4
  xor a2, t2, a0
  and t1, a3, t2
  xor s2, t2, t1
  sw t2, 200(gp)
  lw t2, 112(gp)
  slli a1, s2, 26
  sh s4, 28(gp)
  lhu a0, 62(gp)
  slt s4, t1, t2
  ori t0, t1, 572
  add t0, a2, t0
  sra s4, t1, t0
  srl a5, t0, s3
  sh t1, 126(gp)
  sw s2, 144(gp)
  lw t0, 168(gp)
  srli s2, s3, 26
  add a3, a5, t0
  xor s4, s3, a2
  sub t1, a1, t0
  lh a3, 38(gp)
  sh a0, 68(gp)
  csrr t0, 0x5c0
  lb a1, 207(gp)
  sll s2, a0, a4
  lw a2, 2(s10)
  or t1, a5, s3
  bltu a4, a5, L25
  addi t2, t2, 62
  addi a1, a5, -21
  addi t2, a3, 36
L25:
  sub a0, a2, a3
  bgeu t1, t1, L26
  addi t1, s3, 63
  addi s2, a5, -10
L26:
  sra t2, a4, s4
  lh a5, 3(s9)
  j L27
  addi a0, a1, 1
L27:
  srl a1, t1, a4
  sll t1, t0, a4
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

