  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 2071793791
  li a1, 1559793828
  li a2, -1557927447
  li a3, 1109942258
  li a4, 1656990916
  li a5, -1089172090
  li t0, -356164768
  li t1, 440222509
  li t2, -1648120314
  li s2, -1230013778
  li s3, -512524616
  li s4, -1347922737
  li s9, 0x40000000
  li s10, 0x1ffffc
  srli s3, a1, 9
  srl a2, s3, t0
  sb s3, 54(gp)
  andi t0, t1, -1680
  sw a0, 80(gp)
  or t2, s3, a1
  and a3, a2, s2
  andi t0, s2, -952
  remu a5, a2, t1
  sll t0, a4, a0
  rem a4, a3, a4
  or t1, a2, a5
  sra a0, a2, t1
  sltiu a1, a1, 986
  mulh t0, t0, a3
  beq t0, t0, L1
  addi a4, a1, 5
L1:
  sub a0, a5, s4
  bne a5, a4, L2
  addi t0, t1, -22
  addi a4, t1, -36
  addi a5, a1, -47
L2:
  srl s3, s4, a5
  j L3
  addi s2, a0, 1
L3:
  csrr a1, 0x5c0
  sub s2, s2, t0
  or t0, a0, s4
  srai t0, t2, 29
  blt t0, a5, L4
  addi s3, a1, 11
  addi t0, t2, -45
  addi s4, a5, 56
L4:
  bne s3, s3, L5
  addi a2, t0, -23
  addi a3, a4, -25
L5:
  srl s3, t1, s3
  mul a5, t0, t1
  .word 0xffffffff
  csrr t2, minstret
  blt s3, t1, L6
  addi a5, t1, -1
  addi s3, a3, 18
L6:
  xor s2, s3, a5
  ecall
  ebreak
  mulh t0, t2, s3
  sltiu a4, s3, 497
  sltiu s4, a1, -1568
  bge t0, a5, L7
L7:
  lbu a5, 27(gp)
  sra a3, a1, a5
  sll a4, t2, a3
  sra a5, s2, a3
  xori s3, s2, 1934
  sltiu a4, t0, 276
  lhu s3, 172(gp)
  .2byte 0x0000
  slt t1, s3, s2
  bltu a5, a1, L8
  addi t0, t1, -2
L8:
  and a1, a2, s3
  sltu a0, a2, a2
  sw a3, 112(gp)
  mulh a2, s2, t1
  lbu t2, 223(gp)
  andi a2, t2, -1689
  sltu s2, s4, a4
  and s4, a5, a4
  srli t1, s4, 8
  addi a4, a1, 2019
  .2byte 0x0000
  sra a4, a3, a2
  sw s4, 116(gp)
  j L9
  addi a4, s2, 1
L9:
  remu t2, a0, a2
  addi a1, s3, -1905
  addi a4, t1, -1842
  sw s2, 228(gp)
  sub a5, a1, a2
  srl a5, s3, a2
  lh a3, 178(gp)
  bgeu a0, a3, L10
  addi s3, a1, 29
L10:
  bne s4, a0, L11
  addi s3, a3, 28
L11:
  c.ebreak
  bge t0, a1, L12
  addi s3, a1, -10
  addi t0, s4, 62
  addi s3, s3, -3
L12:
  sb s4, 164(gp)
  bltu a0, a2, L13
  addi s4, t2, -48
L13:
  add s4, a4, t2
  sw a4, 208(gp)
  lw a1, 44(gp)
  sra s2, a5, a2
  j L14
  addi s4, a2, 1
L14:
  and a1, s4, s4
  lhu a0, 70(gp)
  sub a5, t0, s3
  xor t0, s4, t1
  and s4, t0, t2
  sltu a2, a2, s2
  div s2, s4, a1
  beq a2, t2, L15
L15:
  sll t0, a1, a3
  xor a1, a2, t1
  c.ebreak
  and s4, a4, s2
  csrr t1, minstret
  j L16
  addi a4, t1, 1
L16:
  sw t0, 236(gp)
  lw a2, 184(gp)
  xori a0, s3, -290
  xori a2, s2, 1805
  or s3, t1, s4
  slt a4, t1, s2
  xori s3, s2, -251
  xor s2, a3, t0
  sltu s4, t1, a0
  sll t2, a0, a3
  slt a3, t1, a4
  lh a5, 64(gp)
  sw a5, 100(gp)
  lw a1, 4(gp)
  sw t2, 64(gp)
  sra t0, s4, a4
  sll t2, t1, a4
  bgeu s4, t0, L17
  addi a3, a0, -59
  addi a3, a4, -48
  addi a0, a1, -45
L17:
  srai t2, a2, 1
  or a3, t0, s3
  lb t2, 152(gp)
  div t1, a5, a4
  sltu s2, a3, t0
  sra t0, a0, a1
  bgeu a3, s4, L18
  addi a1, t0, 24
  addi a0, s3, 34
  addi t0, s2, -41
L18:
  rem s3, a4, a1
  slt a2, a1, t2
  srai a2, t0, 20
  csrrw t2, mscratch, s2
  addi s3, a2, -723
  srl a0, t2, s2
  bgeu a3, t2, L19
  addi s3, a5, -29
L19:
  slt a3, t0, a0
  csrrw a3, mscratch, t0
  and t1, a2, s2
  sra a1, t2, a5
  sw a1, 188(gp)
  lw s3, 240(gp)
  sltu a2, t0, a1
  j L20
  addi t2, a4, 1
L20:
  bne a0, a2, L21
  addi a5, s3, -51
L21:
  and s3, a5, a3
  xori s4, a3, 1930
  bge a4, a1, L22
  addi s4, a5, 6
L22:
  sub t2, a4, t2
  sb s4, 10(gp)
  ori a0, s3, 147
  add t0, a0, t0
  srl t0, t2, a1
  sb s4, 108(gp)
  bgeu t2, t0, L23
L23:
  or s3, t2, t0
  slt a2, a4, a5
  sra a2, a2, a4
  sw t0, 108(gp)
  lw a3, 116(gp)
  beq s2, s3, L24
  addi a2, s4, -3
  addi a0, t2, 33
  addi t1, a1, 60
L24:
  sh s3, 110(gp)
  and s2, a3, a0
  srli t1, a0, 20
  xor s2, s3, a2
  bge a1, a2, L25
  addi a4, s2, -28
  addi t0, t1, 8
  addi s4, a2, 11
L25:
  srai s4, t2, 29
  srai s2, s4, 15
  mulhu s4, a4, s4
  srli t2, a5, 27
  xor s4, s2, t0
  slli a5, t1, 12
  srai a3, a5, 7
  sw t2, 160(gp)
  ebreak
  .word 0xffffffff
  csrr a1, minstret
  .2byte 0x0000
  sw t1, 32(gp)
  lw t2, 92(gp)
  lh a3, 210(gp)
  addi a5, s2, 1557
  sub a1, a4, s3
  addi a1, a4, 536
  sw s4, 248(gp)
  lw t0, 28(gp)
  sw a2, 36(gp)
  lw s4, 36(gp)
  lb s3, 223(gp)
  srl s4, t1, a4
  bgeu t1, a0, L26
  addi a2, a3, 27
L26:
  slt a1, a4, s4
  sltiu t0, t0, -651
  addi a0, a2, -1251
  blt s3, a4, L27
  addi a4, s4, -50
L27:
  sub t1, s2, t2
  sb t2, 169(gp)
  slti s4, a4, -1916
  xor s3, t0, a4
  sb t0, 35(gp)
  ebreak
  add a2, s4, t0
  blt s4, a2, L28
L28:
  srai s4, a5, 22
  bne a0, a2, L29
  addi t1, a0, -33
  addi a2, t2, 33
  addi a4, t2, 2
L29:
  sh a4, 36(gp)
  lbu a0, 8(gp)
  sw s3, 236(gp)
  sltiu a4, s4, 1437
  sltiu a4, a4, -1201
  bgeu t0, s2, L30
  addi s2, a5, 4
L30:
  bne a3, t1, L31
  addi s2, a1, 29
  addi a3, a5, 8
L31:
  mul s2, s4, s2
  mul t1, a0, a2
  xor a1, t2, t0
  sra a0, a4, s3
  slli a1, s2, 24
  srl t2, a5, t2
  j L32
  addi a2, t2, 1
L32:
  sh a3, 248(gp)
  slt a5, t0, a0
  .word 0xffffffff
  csrr t1, minstret
  sw a0, 64(gp)
  bge s3, a2, L33
  addi a4, s3, -40
  addi a1, a5, -18
  addi s2, a3, 0
L33:
  sll t1, a4, t2
  j L34
  addi a3, s4, 1
L34:
  lb a4, 45(gp)
  divu t0, s3, a2
  lhu a0, 14(gp)
  ori s3, t2, -10
  div s3, t1, s2
  add a5, a4, a4
  sh t0, 28(gp)
  lbu a2, 244(gp)
  sll a1, s4, a4
  or t0, s4, s4
  ecall
  sw a2, 20(gp)
  lw s4, 8(gp)
  and t1, s2, a4
  sltu t0, a1, a5
  rem t1, a2, a2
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

