  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1668165199
  li a1, 2034870074
  li a2, 2128787855
  li a3, -131750882
  li a4, 1021951300
  li a5, -1854368372
  li t0, 198063528
  li t1, 1700838808
  li t2, -264713891
  li s2, 827839308
  li s3, 410263481
  li s4, -908875936
  li s9, 0x40000000
  li s10, 0x1ffffc
  sltu a5, a2, s4
  sll s3, a5, a1
  sll s4, a5, t0
  sw a0, 180(gp)
  lw t2, 76(gp)
  j L1
  addi t0, a0, 1
L1:
  srl s2, a3, a0
  blt s4, a2, L2
L2:
  sra t1, a3, a2
  sw s2, 176(gp)
  lw s4, 164(gp)
  srai a5, a0, 4
  srai s4, s4, 4
  ebreak
  sw a2, 0(s9)
  or a2, a5, a0
  xori a2, s3, -99
  sw t1, 3(s10)
  xor s2, a2, s4
  or s4, t1, t0
  sltiu s2, a4, 1719
  sll a3, s3, a1
  sw a4, 100(gp)
  srl a5, a2, s3
  .2byte 0x0000
  srai t0, a3, 15
  j L3
  addi a1, a5, 1
L3:
  mulh t2, a3, a1
  ecall
  blt a1, a2, L4
  addi a1, s2, -37
  addi t2, a4, 45
L4:
  sra t2, s2, a1
  add a0, a4, a5
  divu a1, a2, s4
  slli s2, s3, 12
  slt a5, a0, t2
  srai a3, a1, 27
  slti s4, s4, -148
  sltiu a4, a1, 1068
  addi a4, a5, -15
  add a5, a0, a4
  sltu a5, a0, t1
  csrr a3, 0x5c0
  lw a1, 2(s10)
  bne t2, t1, L5
L5:
  sll a1, a4, t0
  mulh s2, a2, t1
  sw s2, 3(s10)
  or a4, s4, s3
  slli s3, a5, 31
  andi a3, t0, 1904
  sll a2, t2, a4
  blt a3, a5, L6
  addi a4, t2, -57
  addi t1, s4, 62
  addi a5, t1, 58
L6:
  mulhsu s3, s3, s4
  sh t2, 3(s10)
  lw a0, 0(s9)
  ecall
  slt s3, a2, a4
  slti a4, a1, -342
  srli a5, a5, 1
  mulhu a5, s2, a2
  .word 0xffffffff
  lw s4, 2(s10)
  or s4, s4, s4
  ebreak
  sw a5, 0(s9)
  ori t0, a0, 621
  sra a3, a4, t1
  srl t0, s3, t1
  slt a1, a5, t2
  and a3, a5, t2
  lhu t2, 30(gp)
  bge a0, s3, L7
  addi a2, a1, -40
  addi s2, a2, 54
L7:
  xor s4, t1, t0
  j L8
  addi t1, t2, 1
L8:
  srli s3, s3, 4
  sw t2, 244(gp)
  lw t2, 192(gp)
  sub a2, s3, s4
  bge a3, a3, L9
  addi a4, a2, -43
  addi s3, t2, 16
L9:
  andi t0, a3, 1493
  mul s2, a4, s2
  addi a0, s4, -1392
  sll a3, s3, a4
  lbu s4, 97(gp)
  andi s3, a5, 1210
  sw t1, 240(gp)
  sra a2, a1, a1
  srl a2, t0, a0
  csrrw t0, mscratch, a4
  srl a2, a5, s2
  add a3, s4, a3
  xor a3, s4, a4
  j L10
  addi a2, a4, 1
L10:
  csrrw a1, mscratch, a3
  or t0, a3, t0
  lb s3, 214(gp)
  sll a0, a5, a5
  or t2, s4, t0
  xor s4, t0, a3
  xor a4, a0, a4
  slli s2, s4, 31
  andi a4, s3, 235
  xor s3, a2, t0
  ebreak
  sw a1, 0(s9)
  ebreak
  sw s2, 0(s9)
  and s2, a4, s4
  lh t2, 202(gp)
  j L11
  addi a4, s2, 1
L11:
  add t0, t0, a5
  lbu t1, 56(gp)
  sll s2, s2, a3
  srl s2, t0, a0
  j L12
  addi a2, t1, 1
L12:
  sll t2, t2, a0
  add a5, a3, a4
  srl s2, s2, t1
  sub a0, a3, a2
  sra s4, a2, a2
  sw a4, 3(s10)
  ori s2, a4, -1341
  srli a4, t1, 1
  sb a3, 172(gp)
  slt a2, s4, s2
  add a0, a3, a3
  j L13
  addi a5, t1, 1
L13:
  sra a3, s4, t1
  divu a4, t2, s4
  c.ebreak
  bltu a4, s4, L14
  addi a5, t2, -28
L14:
  j L15
  addi s4, s2, 1
L15:
  .2byte 0x0000
  ori a1, a1, 1469
  and a0, t2, a2
  ecall
  j L16
  addi t2, s2, 1
L16:
  or a3, a0, a2
  j L17
  addi a3, s2, 1
L17:
  j L18
  addi a4, s4, 1
L18:
  csrr s4, minstret
  lbu a4, 198(gp)
  srl t1, t0, s3
  bltu t2, a2, L19
  addi t2, a1, -14
L19:
  or a1, s4, a1
  lw t0, 0(s9)
  ecall
  sra a4, s2, a2
  remu t1, s2, s3
  sltu a1, t0, a4
  ebreak
  c.ebreak
  xori a0, a2, 1398
  sw a1, 3(s10)
  ori s2, a3, 41
  lb a0, 191(gp)
  bge t0, a3, L20
  addi t2, t1, -11
  addi t1, a2, -61
  addi t1, a3, -39
L20:
  csrrw s2, mscratch, t0
  srl s3, s4, t0
  slt a2, a3, t1
  sb a3, 250(gp)
  rem a1, a5, a2
  sw s2, 92(gp)
  lw a0, 244(gp)
  andi t1, a4, -1170
  sra a3, a4, s4
  andi t1, t0, 1994
  or s2, t2, a5
  addi a4, a4, -232
  xor a2, a4, a1
  slt a0, a5, a4
  xor t2, t0, t1
  sw a0, 16(gp)
  and a3, t0, t1
  slti t2, t1, 245
  sra s3, a1, a1
  mulh a3, t2, a3
  remu t1, t0, s4
  mulh a5, t0, a5
  slt a1, a0, a3
  andi a5, s3, -1834
  sh s4, 3(s10)
  srli s4, a5, 10
  ori t1, a0, -766
  sub a4, s4, a2
  and s4, a4, a2
  sra a3, s2, a2
  sw t0, 12(gp)
  .word 0xffffffff
  srl t0, s4, t2
  sltu s4, t0, a4
  bge s4, t0, L21
  addi s2, a5, -21
L21:
  srl s4, t1, s4
  mulh t2, t1, a4
  sw a0, 16(s9)
  lh t2, 3(s9)
  slt a0, a5, a3
  add t0, s2, a3
  sw t0, 40(gp)
  lw t2, 192(gp)
  j L22
  addi a1, t0, 1
L22:
  lw s3, 44(s9)
  sw s2, 184(gp)
  remu t0, a1, a1
  blt t1, s4, L23
  addi t0, t1, 46
  addi a2, s2, -62
  addi a4, t0, 30
L23:
  blt t1, a4, L24
  addi a0, a2, -12
  addi a4, a4, -62
  addi t0, s4, 3
L24:
  sltiu t0, a2, -1677
  sltiu a2, a5, -1372
  bltu s2, a4, L25
  addi t2, s3, -8
L25:
  addi a1, a5, 308
  bgeu a1, a3, L26
  addi s4, s3, -26
  addi s3, t0, 44
L26:
  andi t0, a3, -1389
  mulhu a5, a0, a2
  divu s3, a3, a0
  sltu a4, a4, s4
  andi s4, s3, -2015
  sltu s2, s3, s4
  srli a4, s4, 26
  xor t1, s2, s4
  and t0, s2, t2
  sw a3, 208(gp)
  lw s4, 12(gp)
  mulhsu a5, a0, t2
  or s3, a3, a1
  sltiu t1, a5, 749
  sll a3, a5, a1
  xori a5, s3, 1653
  slt s4, a0, a1
  bgeu s3, s3, L27
  addi a2, a0, 58
  addi t0, a4, 2
L27:
  or t1, a4, a5
  sub s4, a0, t2
  j L28
  addi s3, s4, 1
L28:
  remu a1, t1, a2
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

