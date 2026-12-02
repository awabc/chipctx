  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 23641984
  li a1, 1659478540
  li a2, -1813763931
  li a3, -777241325
  li a4, 1608502312
  li a5, 312614509
  li t0, -1849664780
  li t1, -1401768402
  li t2, 104136094
  li s2, 393246585
  li s3, -1712598452
  li s4, -1083118453
  li s9, 0x40000000
  li s10, 0x1ffffc
  xor a2, a0, a2
  sltu s2, a1, a4
  .2byte 0x0000
  sll a2, s3, a0
  or t0, t1, a1
  sub a1, a5, a0
  add s3, t2, a0
  slti s3, s2, 787
  lh t1, 194(gp)
  sw a0, 172(gp)
  lw s4, 8(gp)
  sltiu a2, s2, -1941
  xori a2, s4, 885
  xor s2, s4, s3
  or a2, a2, a0
  sltu a5, t2, a3
  slt t2, a2, a3
  j L1
  addi a2, a4, 1
L1:
  sltu a3, s2, a3
  lb t0, 54(gp)
  and t0, t1, a3
  xor s4, s4, t1
  or a1, a1, s3
  sh s2, 232(gp)
  and t2, t0, t0
  xori s3, t2, -598
  slt t0, s3, a1
  sra t1, a0, t2
  sll a3, s2, s3
  csrr s3, 0x5c0
  srl t0, a2, s3
  rem s2, t2, a1
  lb s3, 137(gp)
  slt s4, s4, t1
  bge t0, t1, L2
  addi a3, t0, 44
  addi a1, s2, -43
L2:
  slt a4, t1, s4
  sltiu a0, s2, 516
  sll a4, a4, t2
  srl a4, a2, s3
  sra a3, a1, a2
  sw a0, 236(gp)
  lw a4, 164(gp)
  bgeu a0, a5, L3
  addi a4, s3, -40
L3:
  slti a2, s3, 287
  sra t1, s3, a1
  slt s2, t0, t1
  j L4
  addi a5, a0, 1
L4:
  bge a5, a0, L5
  addi s4, a1, -49
  addi a2, a5, 34
  addi s2, a0, -50
L5:
  csrr a3, minstret
  beq t0, a5, L6
L6:
  sw s3, 76(gp)
  and s3, a1, t2
  andi a5, t0, -632
  lbu a4, 164(gp)
  sub a0, a1, t0
  slli t0, a2, 28
  sw t0, 136(gp)
  lw a3, 232(gp)
  sll a5, a2, a3
  add a5, t0, s2
  sltiu s3, a1, 790
  sra s4, t0, a0
  slti s3, a5, 1191
  add a3, a0, s4
  sll a0, s4, t1
  sltu s4, t1, s3
  sw t1, 64(gp)
  xori s4, a5, -839
  sltu a1, t2, a0
  xor a4, s4, a1
  sw s4, 8(gp)
  blt a4, a3, L7
  addi a5, a5, -10
  addi t1, a2, -38
L7:
  sw t2, 76(gp)
  lw a5, 240(gp)
  and a1, a5, a0
  sll s2, a5, t2
  slt a3, s4, s3
  andi a0, t2, 1573
  bge t1, a4, L8
  addi t1, t2, -8
  addi a3, s3, 56
L8:
  ecall
  ebreak
  bge t2, s3, L9
  addi a3, a4, 16
  addi a4, a2, 31
L9:
  mulhsu a4, a0, t1
  slt t1, a3, a5
  srai t1, t0, 4
  xor t0, a0, s2
  lbu s3, 100(gp)
  xori t2, a4, 817
  csrr s2, minstret
  sltiu a0, a1, -435
  sw s3, 188(gp)
  sub a3, t1, t2
  xori t2, t2, -1078
  j L10
  addi t1, t1, 1
L10:
  bge a2, a3, L11
L11:
  sra a3, t1, t1
  or s2, a3, a1
  rem a5, a0, a0
  csrrw s3, mscratch, t2
  sb a3, 52(gp)
  sw a4, 216(gp)
  lw a0, 172(gp)
  xori a5, s4, 1196
  sb a0, 3(gp)
  bne a0, a5, L12
  addi t2, t2, 25
  addi t1, t2, -20
L12:
  xori s2, t2, 1914
  xori a5, a1, 605
  slt a1, a2, a5
  and s2, a2, s2
  sub t2, a5, a2
  lh s4, 150(gp)
  sra a1, a2, t2
  and s3, s4, a3
  or s3, a1, t2
  ori a3, s3, -995
  sltu a4, s2, s3
  bne a4, a4, L13
L13:
  bge s4, t1, L14
L14:
  csrrw t2, mscratch, t2
  sb a1, 93(gp)
  sw t0, 216(gp)
  lw a4, 76(gp)
  c.ebreak
  ebreak
  mul a5, t1, a0
  mul a1, s3, a3
  or a0, a3, t0
  srli a5, a5, 10
  sltu a2, s4, a2
  slt s4, t0, a2
  lb t2, 195(gp)
  xori a2, t1, 2040
  ecall
  sll a0, a1, s3
  bge a2, a1, L15
  addi a2, s4, -42
  addi a2, a1, 54
L15:
  beq a2, t1, L16
L16:
  sra s4, a2, s4
  and a4, a2, s3
  sltiu a0, s2, 731
  srai t1, t1, 22
  slti a0, a0, -585
  mulh s2, s3, a3
  sub t2, s4, s3
  mulh t0, s4, t2
  lh s3, 204(gp)
  addi a5, a2, 714
  lb s2, 113(gp)
  div s2, s3, a3
  slt t1, a2, a5
  lh a4, 134(gp)
  beq a4, a1, L17
L17:
  or a5, a4, a2
  div a4, t2, s2
  ecall
  ebreak
  csrr a4, minstret
  sw a2, 248(gp)
  lw a1, 160(gp)
  sltiu a5, s2, -1700
  .word 0xffffffff
  csrr a2, minstret
  andi s2, a1, -1723
  and a2, s4, a0
  div a3, a5, a4
  sw t2, 144(gp)
  bltu s2, a0, L18
  addi a3, t2, -4
  addi s2, a5, -29
  addi s2, s2, 38
L18:
  sw a3, 44(gp)
  lw t2, 92(gp)
  xor t0, s4, a5
  sw a0, 92(gp)
  bne a4, s2, L19
  addi s2, a2, 61
  addi t1, t1, -59
  addi t0, a5, -43
L19:
  add a0, t2, a2
  xor t0, t0, s4
  xor t0, a2, a1
  j L20
  addi t2, t0, 1
L20:
  ecall
  ebreak
  slt a4, a3, a4
  bge a2, t0, L21
  addi a2, s4, 46
  addi t2, a2, 55
L21:
  lh a0, 214(gp)
  sw a3, 184(gp)
  lw s4, 156(gp)
  sll t0, a4, a4
  sw a3, 156(gp)
  lw t2, 44(gp)
  sw a1, 92(gp)
  lw t0, 124(gp)
  andi s2, s3, 1336
  and s2, a2, a1
  lh t2, 232(gp)
  c.ebreak
  xor t2, t1, a2
  and s3, t1, s3
  lh a4, 60(gp)
  slt t2, s3, s2
  slli s4, a1, 19
  sltu a0, t1, a5
  ebreak
  srl s2, a5, a1
  sra a0, t2, a4
  .word 0xffffffff
  csrr a3, minstret
  srl t2, s2, t0
  srai t1, a0, 1
  c.ebreak
  xor s4, t0, a1
  sw a5, 232(gp)
  lw t2, 148(gp)
  slti a4, a5, 709
  or a3, a2, a1
  sub s3, s4, a1
  slti s4, t2, -667
  bge a0, a2, L22
  addi t1, a5, -10
L22:
  mul t1, a0, s3
  xori a2, a0, -1617
  sll a1, t2, s4
  sw a4, 148(gp)
  lw a2, 224(gp)
  and s4, a5, t1
  .word 0xffffffff
  sra t1, t0, s2
  .2byte 0x0000
  lb s4, 170(gp)
  ori a4, a3, -448
  srl t1, a0, s3
  and a4, t1, s2
  divu a4, a5, t0
  xor s2, t0, a3
  xori s3, a0, 1382
  xor t0, t1, a2
  xor a4, a1, s3
  or s2, s2, s4
  bne t1, a0, L23
  addi a0, a4, -58
L23:
  sw t1, 212(gp)
  lw a3, 52(gp)
  sltu a3, a0, a5
  sltu a1, a3, a4
  srli a4, s4, 16
  slli t0, s4, 25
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

