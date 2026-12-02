  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1728502550
  li a1, 968785300
  li a2, 403792351
  li a3, 326320931
  li a4, 753414323
  li a5, -1253297273
  li t0, -790828251
  li t1, -871312160
  li t2, -506239470
  li s2, 2142100018
  li s3, -258309834
  li s4, -978631495
  li s9, 0x40000000
  li s10, 0x1ffffc
  sw s3, 184(gp)
  mulhu t2, t1, t1
  sub a5, a0, s2
  sw s3, 120(gp)
  lw t2, 52(gp)
  sll s3, s4, a5
  mulh a2, a5, t2
  sra t2, a4, a1
  sltiu a5, a3, -509
  sw a4, 60(gp)
  lw s4, 56(gp)
  andi a5, s4, -1868
  sltu t1, a3, a5
  ori s2, a2, 689
  slt a2, t1, t1
  srl s4, a5, a1
  or t1, a3, a0
  sltiu t2, t2, 837
  sltu s4, a0, a3
  ori s4, a3, 689
  lw a3, 1(s9)
  srl a4, a4, t2
  sub a1, t0, t0
  sub a0, t0, a2
  sw a5, 216(gp)
  add s2, a5, s3
  or a0, t1, t1
  and t2, s2, a4
  lhu s2, 170(gp)
  bge s2, a3, L1
L1:
  xor t2, a5, a4
  bge t2, t1, L2
L2:
  and a5, a5, a1
  slt s3, a1, t0
  bne a0, a5, L3
  addi t2, a3, -47
  addi t2, a5, -46
L3:
  srli a2, t1, 24
  remu s3, t1, s2
  sra a5, t0, t0
  j L4
  addi a3, a5, 1
L4:
  lhu a2, 94(gp)
  addi a4, a2, -698
  lw s3, 32(s9)
  sw a3, 32(gp)
  lw t1, 56(gp)
  remu a1, a2, a1
  divu s2, s2, s2
  lh a2, 3(s10)
  xor a3, s4, s4
  and a3, a0, a4
  sh s4, 244(gp)
  sw a4, 184(gp)
  lw s4, 48(gp)
  bgeu a5, s4, L5
L5:
  srl s2, s4, s3
  beq s2, s4, L6
  addi a0, t1, -52
L6:
  xori s2, s2, 1962
  bgeu s3, a3, L7
  addi t2, s2, -51
  addi t2, s2, 22
L7:
  ecall
  j L8
  addi s2, s3, 1
L8:
  srl a1, a4, a4
  sub t2, a2, a5
  sub t0, a2, s2
  srl a5, a5, a0
  sll a4, t0, a2
  sh a2, 34(gp)
  or a2, a3, t2
  lbu a4, 229(gp)
  lw a1, 0(s9)
  ecall
  sltu s4, t0, a1
  and a4, a2, t0
  or s3, t1, a3
  add s3, t1, t1
  sw a5, 192(gp)
  lw a0, 160(gp)
  ebreak
  srl t2, s2, s2
  sll s2, s3, a3
  ori a1, a4, -689
  xori a4, a0, 1852
  andi a4, t0, 634
  sll s4, a4, s4
  slli t1, t0, 30
  srl a4, s2, t1
  sw s4, 3(s10)
  mul t2, a5, s2
  mul t1, a3, t2
  sltu a2, a4, a5
  lh s3, 3(s9)
  rem a1, a5, a5
  mulhsu a5, s4, t0
  j L9
  addi s3, s2, 1
L9:
  lh a5, 176(gp)
  sra a0, s4, a5
  .word 0xffffffff
  bltu t0, a1, L10
  addi s2, a0, -58
L10:
  sw t0, 16(gp)
  lw t2, 16(gp)
  sh a4, 20(gp)
  xor a3, t0, a4
  sra a0, t2, s4
  bgeu s4, t2, L11
L11:
  add s3, t2, a0
  .word 0xffffffff
  .2byte 0x0000
  bltu s3, a0, L12
L12:
  beq s2, a1, L13
  addi a2, t2, -33
L13:
  or a5, a0, t2
  csrr s4, minstret
  xor s3, s4, s2
  ori a4, a5, 302
  sltiu a0, s3, 355
  sw t1, 8(gp)
  add a2, t2, t1
  csrrw a1, mscratch, a2
  bne a1, t2, L14
  addi a4, s2, -26
  addi a0, s4, 57
  addi s3, s2, -54
L14:
  slli a4, t2, 22
  srl a3, s4, a5
  srl a0, s2, a5
  mulhsu a3, a2, t1
  sh t1, 112(gp)
  lw t1, 0(s9)
  ecall
  slt s3, t2, a1
  xori a4, a5, -724
  .2byte 0x0000
  sltiu s3, s3, -976
  srai a1, s3, 15
  .2byte 0x0000
  divu s3, a3, a5
  ebreak
  sw s4, 0(s9)
  slt a5, a4, s3
  sltu t1, a0, s3
  sub s2, a4, s3
  srai s4, a4, 30
  lw t0, 0(s9)
  ecall
  lb a0, 53(gp)
  addi a0, a4, 611
  slt a4, a2, s3
  slt t1, t0, a1
  blt t0, a2, L15
L15:
  slt a2, a3, a2
  slli a4, a2, 0
  sub a5, t0, t1
  or a2, s4, a0
  sub a3, a1, a0
  c.ebreak
  beq a3, a2, L16
  addi a5, a4, -55
  addi a2, a4, -22
  addi t1, a5, 18
L16:
  slt t0, a5, a1
  ecall
  sra t1, a0, t1
  and t1, s2, t0
  slti a2, a0, 367
  slt a2, a4, s4
  sw s4, 220(gp)
  lw s4, 24(gp)
  sh t1, 56(gp)
  sw s2, 4(s9)
  srl a5, a3, t2
  xori s4, a4, 126
  add t1, a2, s4
  j L17
  addi t0, a2, 1
L17:
  bne a1, s2, L18
  addi a1, t0, 43
  addi a0, s4, 57
  addi a5, s3, -41
L18:
  lh a4, 3(s10)
  sub s4, s4, a4
  mul a5, a2, t1
  sw s4, 36(gp)
  lw t1, 12(gp)
  bgeu a2, s2, L19
  addi t1, s3, -18
L19:
  sltiu s2, t1, 1336
  add t0, t2, t1
  csrr a1, 0x5c0
  sltu a5, s2, a1
  slli s3, s4, 27
  xori a1, a2, -1930
  xor s2, a5, a4
  sb s4, 41(gp)
  j L20
  addi a2, s2, 1
L20:
  .2byte 0x0000
  sltiu a0, a4, -1196
  or t2, a5, a0
  sra a2, a3, t0
  slt s3, s3, a3
  and a0, a3, s4
  blt s2, t1, L21
  addi t2, s3, 10
L21:
  sub a0, a0, a0
  sra t2, t2, a4
  andi a5, a0, -1951
  j L22
  addi t0, a1, 1
L22:
  srl s2, t1, a2
  srl s3, s4, a4
  div t1, t2, a5
  addi t0, s4, -222
  and a5, a4, a5
  j L23
  addi s2, a2, 1
L23:
  add a1, a2, s2
  sh s2, 144(gp)
  sltiu a5, a2, -1633
  sw s4, 32(s9)
  slli t0, a3, 5
  mul a3, t1, a2
  srli a1, a1, 30
  lbu t0, 250(gp)
  lw a1, 1(s9)
  .2byte 0x0000
  bgeu t0, t2, L24
  addi a5, a0, -8
  addi s4, s2, 11
L24:
  slli s2, a1, 20
  sub s4, a4, a5
  div s2, s2, a2
  or s2, s4, a1
  sh t1, 212(gp)
  xor t0, t0, t0
  beq s4, s2, L25
L25:
  slt a2, a0, s3
  .word 0xffffffff
  lw a0, 2(s10)
  mulhsu a0, t0, a4
  sw s2, 84(gp)
  j L26
  addi t2, a3, 1
L26:
  bne a1, s2, L27
  addi a5, t0, 9
L27:
  sh s4, 3(s10)
  j L28
  addi a5, t2, 1
L28:
  mulh s4, s4, a3
  slti s4, a1, -1876
  slti a4, a0, -948
  andi s3, t0, -288
  add s2, t1, s3
  blt a3, a3, L29
  addi a2, a2, 52
L29:
  sltu t2, a4, a1
  lhu s2, 80(gp)
  lw s3, 20(s9)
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

