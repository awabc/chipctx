  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1355639283
  li a1, -959655686
  li a2, -1799968808
  li a3, -1224802705
  li a4, 1519730375
  li a5, -1328555822
  li t0, -1330997334
  li t1, 1791645420
  li t2, -470146770
  li s2, -223565795
  li s3, 956629177
  li s4, 1900897336
  sub t1, a3, a0
  slli s2, a1, 21
  add t1, s4, s3
  ori a2, a3, -584
  or s2, t1, t1
  sltu s3, a2, a0
  xor s2, a2, a5
  srl s3, a5, a2
  lh t1, 160(gp)
  sh a1, 198(gp)
  andi a2, a2, -789
  ori a0, a5, 1032
  and a1, t2, a3
  slt t2, a0, a1
  sw a1, 188(gp)
  srli t0, t0, 6
  bltu a2, t2, L1
  addi a0, s2, 57
  addi a2, s3, 42
  addi s2, a1, 58
L1:
  sra a1, a1, s3
  lh a3, 210(gp)
  mulh s2, s3, t2
  slti t0, t2, 1655
  sw a1, 36(gp)
  lw s4, 8(gp)
  srl t2, a2, s3
  blt s3, a1, L2
L2:
  j L3
  addi s4, a0, 1
L3:
  bge s2, a3, L4
L4:
  sw s4, 232(gp)
  lw s4, 16(gp)
  sltu a3, t0, a4
  sltiu a4, t2, -592
  sw a5, 0(gp)
  lw a2, 208(gp)
  j L5
  addi t1, t2, 1
L5:
  sub a5, a4, a5
  sll a4, a3, a1
  div t1, a4, s2
  j L6
  addi a1, t0, 1
L6:
  j L7
  addi a5, s3, 1
L7:
  sra a0, t2, a3
  bgeu t1, s4, L8
  addi s4, a1, 63
  addi a4, t1, 7
  addi a0, t0, 17
L8:
  sw s3, 32(gp)
  lw t1, 116(gp)
  sw s4, 44(gp)
  xori a1, a2, 1610
  ori s4, a1, -328
  xor a4, s3, a4
  srai a3, a0, 31
  add t1, a3, a1
  j L9
  addi a4, a1, 1
L9:
  and s2, a1, s3
  srai a3, a2, 27
  sh t0, 162(gp)
  xori t2, a1, -1091
  andi t2, s4, 534
  add t2, t1, a2
  srai s3, t1, 11
  andi t0, a3, 1831
  and a4, a5, t0
  andi t2, a3, -1416
  lh t1, 148(gp)
  add a0, a5, a4
  xor a5, a4, t1
  slt t0, s2, s2
  sw a1, 160(gp)
  lw a5, 224(gp)
  sub a3, s3, a4
  or t2, s4, s4
  sb s2, 219(gp)
  and a5, a4, a3
  sll a2, a2, a4
  sltu a3, a4, a3
  slt a5, s3, s4
  sh s4, 92(gp)
  ori a5, s4, 1505
  divu s3, t2, s4
  srl a2, a2, a4
  ori a3, s2, 1332
  srai s4, s3, 14
  or s2, s3, t2
  sra a0, a4, t0
  bltu t0, a1, L10
L10:
  sltu a1, t1, s3
  sll s4, a4, a2
  and s4, t2, s4
  sll s3, t0, a2
  xori a4, a3, -1239
  bgeu t1, a2, L11
  addi s3, s3, 16
L11:
  sra a1, a5, t2
  slli a4, a4, 1
  sltiu a4, t0, 26
  rem a5, a4, a1
  andi t1, s3, 1489
  sra a1, a5, a2
  bne a5, t2, L12
  addi t2, s4, -14
  addi t2, s2, -20
  addi a2, s3, -53
L12:
  srl t0, s2, s2
  blt a1, a2, L13
L13:
  blt t2, s4, L14
  addi a5, t2, -59
  addi t2, a3, -31
L14:
  sub a0, a4, a0
  sub s3, a0, s2
  mulhu t1, a0, a4
  sltiu a4, a0, -1850
  sb s4, 13(gp)
  ori s4, a5, 1832
  xor a5, a2, a1
  sll t1, a0, s2
  mul s4, s4, a4
  and s2, a5, a2
  sw t0, 16(gp)
  lw a1, 96(gp)
  sw a3, 172(gp)
  xor t2, s4, s4
  bne s4, t1, L15
L15:
  sltu a0, s2, s4
  bgeu t0, s3, L16
  addi a2, a0, 51
  addi a5, a3, -43
  addi a2, a5, 12
L16:
  and t0, a5, t0
  sw t1, 168(gp)
  lw s2, 192(gp)
  or t0, s2, s2
  slli t1, s2, 29
  lh t0, 244(gp)
  sw s3, 12(gp)
  lw a0, 44(gp)
  or s2, a0, t2
  mulh a2, t2, a1
  xor t1, a3, a2
  sub s3, s2, t2
  bge a0, t0, L17
L17:
  sltu t2, a2, t1
  j L18
  addi t0, t0, 1
L18:
  xori a5, s4, 1099
  sub a4, a2, t0
  mul a0, a2, a2
  srai a3, a2, 8
  sub a0, t1, a2
  j L19
  addi a3, s4, 1
L19:
  sw s2, 76(gp)
  lh a2, 110(gp)
  j L20
  addi t0, a5, 1
L20:
  sub a2, a1, a5
  srl t2, t0, a0
  srai s3, s4, 16
  div s3, s3, s2
  sra a0, s3, s3
  add a0, s4, a4
  blt s2, t2, L21
  addi t0, t0, 32
L21:
  j L22
  addi a5, t1, 1
L22:
  srai s4, a4, 9
  sra a1, s2, a5
  j L23
  addi a2, s3, 1
L23:
  xori t0, t2, 1949
  rem t1, a5, a1
  ori a1, a1, 1817
  lh a3, 222(gp)
  xor a2, a4, a1
  sw s4, 200(gp)
  lw t2, 224(gp)
  sw s3, 60(gp)
  lw a1, 252(gp)
  or a0, a3, s2
  sll s4, s3, s4
  xori a2, s3, 1484
  srai a5, a2, 25
  lh s2, 170(gp)
  sb t1, 41(gp)
  sub s3, a4, s4
  xor a5, t1, a3
  slt t2, a2, s4
  sra s2, t0, s2
  mulhu t2, s2, a4
  and t2, a1, s3
  slti s3, a1, -1892
  sltu a2, a3, s4
  mulhu s2, s2, s4
  sb a0, 217(gp)
  lbu a5, 26(gp)
  or s4, t1, s4
  sll a5, t2, a3
  mulhu t2, t2, s3
  sltu s2, s3, t0
  andi s2, a2, -1751
  sh s3, 102(gp)
  slt s4, a3, t2
  sltu a0, t0, a1
  or t1, a2, a2
  sb t2, 105(gp)
  sw s4, 48(gp)
  lw a5, 164(gp)
  sll t1, t2, t2
  sll s2, t0, t1
  add s4, a2, s3
  bge t1, t1, L24
  addi t2, a3, 37
  addi s2, a1, -23
  addi a2, t1, 2
L24:
  add a1, t1, t2
  addi s4, t1, 162
  sra a1, t1, t0
  srl t2, t1, a1
  sltiu a2, t1, -1806
  ori s2, a1, 372
  slt a1, t2, a3
  or t0, t0, a0
  j L25
  addi a4, a0, 1
L25:
  or t1, t2, a4
  bne a2, a5, L26
L26:
  sltu t2, a5, t1
  sw a2, 216(gp)
  blt a3, s2, L27
  addi a1, a3, 45
L27:
  or s3, s3, a0
  xori a2, t1, -417
  or s4, t2, a0
  sra a2, a5, a1
  slti a3, a3, -599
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

