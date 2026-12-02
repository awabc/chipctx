  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 555640807
  li a1, -763601457
  li a2, -349080321
  li a3, 531241894
  li a4, -1410280723
  li a5, -83439169
  li t0, -11719937
  li t1, -2045914920
  li t2, 1019050611
  li s2, 548659395
  li s3, 1529152776
  li s4, 1429726696
  li s9, 0x40000000
  li s10, 0x1ffffc
  sra t0, a1, s2
  sltu t2, t1, s3
  andi a2, t0, 1538
  addi a1, a5, 1455
  slli s4, t1, 16
  mulhsu t0, a5, s4
  or s2, s3, a4
  div a1, s2, t2
  lh t0, 88(gp)
  add t0, a3, s3
  bne s4, s3, L1
  addi a0, a3, -48
  addi a4, a1, 18
  addi t0, s2, 18
L1:
  or s2, a3, a5
  xori s3, t1, 1639
  slt a0, t2, a0
  sltu t2, a0, s3
  sll a5, s2, a4
  bge t0, s2, L2
L2:
  beq s2, a0, L3
  addi a2, a5, -34
L3:
  xor s4, a0, a1
  bge s4, a0, L4
  addi t1, a0, 38
L4:
  bge t1, s2, L5
  addi s4, t2, 43
L5:
  j L6
  addi a4, a4, 1
L6:
  sw a5, 208(gp)
  lw s3, 172(gp)
  slt s4, t1, a3
  remu a2, t2, a0
  sub s3, s2, s2
  sltu s3, t1, a3
  bge s4, t1, L7
  addi s3, a4, -9
L7:
  sll t1, t0, t0
  or t0, t2, a5
  sltu a4, a1, a5
  xori a0, a5, 1979
  rem a1, a1, s3
  addi a0, t2, -1640
  sub a5, s4, a0
  srl t1, t0, a3
  lb t2, 177(gp)
  addi s3, t1, 174
  rem a5, a5, a2
  slti t2, s2, -1672
  sb a2, 194(gp)
  csrrw a0, mscratch, a1
  srl a0, t1, a5
  and t0, a3, a4
  .2byte 0x0000
  lb a1, 1(gp)
  or a3, t1, a0
  sh a5, 52(gp)
  sltiu s4, s3, 1704
  and s3, t1, s3
  addi t2, s3, 841
  beq a3, t1, L8
  addi a0, s2, 18
L8:
  sub a3, t0, s4
  j L9
  addi a3, a1, 1
L9:
  slli a1, a2, 26
  xori t2, a3, -64
  div a5, a3, a2
  bge a0, t1, L10
  addi a2, a3, -45
  addi a4, s4, 54
  addi t2, a1, 8
L10:
  sltu t0, a4, s3
  add s4, t0, t0
  sltu s4, a2, s4
  sltiu s4, a1, -1843
  lh t0, 124(gp)
  mulh s4, s3, a4
  andi s3, s3, -690
  sltu a0, a2, s4
  xor a1, a5, a1
  add t0, a1, t1
  div s3, a1, a0
  lh s3, 3(s10)
  ebreak
  sw t2, 0(s9)
  sll t2, a5, t1
  slti s3, s3, -616
  sub a0, a2, a4
  sub s3, a3, t2
  lhu s2, 170(gp)
  and a4, t0, t2
  sll s4, t1, a4
  j L11
  addi s2, s4, 1
L11:
  addi a2, t1, 256
  sub a5, a5, a4
  sltu a4, a4, s4
  ori a2, s3, -194
  j L12
  addi a0, t2, 1
L12:
  mulhsu a4, t0, s4
  slli a5, s4, 30
  lw a2, 1(s9)
  sw t0, 128(gp)
  lw t0, 184(gp)
  xori t0, a3, -1767
  mul a5, s2, t2
  sltu s3, t1, a2
  srl t1, t1, s2
  xor a5, a3, a1
  slt a0, t0, a4
  sb s2, 251(gp)
  add t0, s2, a4
  xor t0, s4, t1
  bne t0, t0, L13
  addi s4, a4, 60
  addi t0, a1, 33
L13:
  mulhu a3, t2, t0
  sw a0, 108(gp)
  ori t2, s3, 1944
  sb a0, 13(gp)
  slt a3, a3, a4
  csrrw t1, mscratch, a2
  sltu t1, a2, t1
  lhu a2, 182(gp)
  lh s3, 42(gp)
  andi a5, s3, -1349
  add a2, a4, a3
  ebreak
  bne a0, a3, L14
  addi t1, t1, -35
  addi t2, a1, 21
  addi s3, a5, -23
L14:
  ori a5, a5, 317
  ori a4, s4, -1002
  andi a5, s4, -307
  sll t0, a3, a0
  addi t1, s3, -561
  rem a5, s4, a0
  mulh t2, s4, a0
  sra t2, t2, s4
  ecall
  xor t2, s4, s4
  sub s2, a4, a4
  and t1, s2, t2
  andi t2, a3, 1338
  sh a5, 8(gp)
  and s3, s2, t0
  rem s2, a2, t2
  addi a0, a2, -1128
  srl s4, t2, t1
  slti a3, s4, -2011
  div s2, a3, s2
  beq s2, s4, L15
L15:
  divu s2, t0, s3
  srai a1, t1, 10
  beq t1, a4, L16
  addi t0, t0, 3
L16:
  beq a5, a4, L17
L17:
  xor a3, a5, t2
  sra t2, t2, a5
  bgeu a3, s2, L18
L18:
  xor a1, a0, a5
  sll t2, a5, a4
  lh s3, 30(gp)
  xori s3, a1, -1482
  bne a0, t0, L19
  addi t2, a4, -37
  addi s2, a5, -8
L19:
  blt t1, a4, L20
  addi a5, t1, 14
  addi a4, s2, 2
L20:
  slt a1, a4, s2
  sw a3, 68(gp)
  bltu t0, t2, L21
  addi a2, s3, -28
  addi s4, s3, -47
L21:
  sw t2, 236(gp)
  lw a2, 132(gp)
  sub a3, s2, s2
  j L22
  addi a2, t0, 1
L22:
  sra t0, a3, t0
  and t2, s3, a4
  lw t1, 2(s10)
  lh s4, 3(s9)
  addi s4, a2, 1278
  divu a2, a3, a2
  bgeu t0, a2, L23
L23:
  sll s2, a5, s2
  sra a2, a4, a4
  j L24
  addi a5, a0, 1
L24:
  bltu s4, a5, L25
L25:
  slt a0, a3, a5
  sltu a1, a5, a4
  add t1, a3, s4
  ori a5, t1, -1730
  sltu a4, t2, a2
  sw s3, 104(gp)
  sw a4, 3(s10)
  xor t1, t0, t2
  sub t2, s4, a0
  and a5, a1, a2
  and a1, a1, a4
  sub s2, t2, t1
  beq s4, a1, L26
L26:
  srai s4, a4, 9
  sw a0, 4(gp)
  lw t1, 248(gp)
  slt t0, s3, s2
  andi s2, a2, 388
  ebreak
  sw s2, 0(s9)
  mul a5, a3, t0
  mulhsu a0, s2, t1
  srli t1, s3, 26
  sw s4, 232(gp)
  lw a2, 180(gp)
  sw t0, 172(gp)
  lw s3, 132(gp)
  addi a0, t2, -1529
  ori a0, t1, 616
  sra a4, a0, s3
  c.ebreak
  lhu t1, 254(gp)
  sltu s4, t0, t0
  slt a1, t2, a2
  add t1, a4, a2
  mul a5, a3, s3
  beq a1, a0, L27
  addi a1, a3, -40
  addi s2, t1, -40
L27:
  lw a4, 48(s9)
  sw a3, 192(gp)
  lw t0, 176(gp)
  and a2, s3, a4
  slt a5, t1, s4
  sltu a4, a2, t0
  or s2, a3, a4
  sltu s4, a2, t1
  sra a2, a0, a0
  sw a5, 88(gp)
  lw a4, 60(gp)
  blt s2, a2, L28
  addi s3, a0, 8
  addi a3, a4, -8
  addi a2, t0, 8
L28:
  bne a2, s2, L29
  addi s2, s4, -45
L29:
  sub t1, s3, a3
  bgeu t0, s2, L30
  addi a3, t2, -32
  addi t1, a1, -40
  addi t2, a3, 20
L30:
  lw t2, 0(s9)
  ecall
  andi t2, a3, 1641
  sb a5, 250(gp)
  or a1, a4, a3
  lh a2, 48(gp)
  sra a2, t0, t0
  andi a4, a4, -29
  sll s3, s2, a0
  lh t1, 130(gp)
  j L31
  addi t2, a3, 1
L31:
  j L32
  addi s2, a5, 1
L32:
  srl a3, t0, a0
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

