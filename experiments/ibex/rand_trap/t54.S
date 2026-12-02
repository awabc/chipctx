  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1228871978
  li a1, 586039032
  li a2, -2139576595
  li a3, -1411799491
  li a4, -920178900
  li a5, -86981592
  li t0, 840909986
  li t1, 500562844
  li t2, 968044017
  li s2, -95737248
  li s3, 486460314
  li s4, 725002211
  li s9, 0x40000000
  li s10, 0x1ffffc
  srli s4, t2, 16
  add s4, a1, a1
  c.ebreak
  sub a4, t1, a0
  srai a5, a4, 24
  divu a1, a1, a2
  add t0, s2, t1
  sub t0, t2, a2
  slli a2, s2, 12
  addi t1, a4, -517
  mulhsu a4, s2, a3
  bge a2, a3, L1
  addi a2, t0, -26
  addi a2, s4, 15
L1:
  xori t2, t2, -262
  or a5, a3, a4
  sw a3, 200(gp)
  bltu t0, a5, L2
  addi a5, s3, 35
  addi a4, s3, -38
  addi t1, a1, -40
L2:
  sltu a1, s3, t0
  and a1, a2, a3
  lw a0, 1(s9)
  slti a2, a1, -432
  ori a5, s4, 90
  lhu a5, 46(gp)
  mulh a2, a3, a5
  blt s3, s4, L3
  addi a3, a4, 62
  addi s4, s2, -1
  addi a3, a4, -42
L3:
  mulh a5, a1, a3
  slt t1, s2, a0
  j L4
  addi a0, t0, 1
L4:
  sra a3, a5, a4
  sh a0, 42(gp)
  slt s4, a2, a2
  and a3, t1, a2
  srl t0, a5, s3
  slli a3, a3, 14
  csrr t0, minstret
  xor s4, s3, t1
  blt a1, t1, L5
  addi a0, a4, 25
L5:
  mulhsu a4, a3, a4
  .2byte 0x0000
  bge t0, s4, L6
L6:
  slti t2, a5, 462
  srl a3, a2, s3
  sw s4, 0(gp)
  lw t0, 220(gp)
  or s4, a5, a0
  srai a2, a3, 20
  sub a4, s2, a2
  slt a5, t0, t2
  srai a2, s4, 9
  sub a1, t2, a4
  addi s2, a3, -969
  csrr a3, 0x5c0
  sub s2, a2, a3
  add s4, a4, t1
  sh a3, 3(s10)
  ori a2, s2, -838
  srl s2, s2, t2
  or s2, a1, a5
  beq a3, s3, L7
  addi t1, t0, -20
  addi a0, t1, 4
L7:
  slt s2, a0, a5
  sub a0, a4, a5
  bgeu a4, t1, L8
  addi s3, a0, -26
  addi a5, a5, 49
  addi s4, a1, -10
L8:
  sw a5, 232(gp)
  or s4, a0, a5
  lbu a4, 113(gp)
  add a5, a1, s3
  .word 0xffffffff
  add s2, t2, a3
  xori a3, a4, -468
  sw a3, 108(gp)
  ori s3, t1, 1424
  andi t2, s2, -917
  sra a4, t0, a2
  sw t1, 68(gp)
  beq a1, a2, L9
  addi s2, s2, 40
  addi t2, a0, -4
  addi t1, t0, -1
L9:
  sw a2, 56(gp)
  lw a1, 24(gp)
  j L10
  addi s4, t2, 1
L10:
  divu t1, t2, a5
  sltiu a4, a1, -1636
  .word 0xffffffff
  bgeu a0, t1, L11
  addi a0, s4, 1
  addi s3, a2, 33
L11:
  addi a4, a0, 824
  sltu a5, t2, t2
  sll t0, t2, s3
  bgeu a1, t2, L12
  addi t2, s2, -15
L12:
  sw t2, 176(gp)
  lw a1, 200(gp)
  bgeu a1, a3, L13
  addi a2, a5, -12
  addi s3, t0, -46
L13:
  sll a3, a0, t1
  slti a1, a3, -976
  sra a2, t1, s2
  bltu s4, a5, L14
  addi t2, t1, 40
  addi a0, a0, -33
L14:
  bne s4, a3, L15
  addi a5, s4, 30
  addi s4, s2, 2
  addi t0, a5, 42
L15:
  add a1, a5, s4
  srl a1, a5, t1
  sh t2, 3(s10)
  sra a0, a4, a5
  slt s3, a0, a0
  sw a0, 236(gp)
  mulhu a4, s3, s3
  lhu t2, 136(gp)
  bltu t0, s3, L16
  addi a1, a2, -3
  addi a2, t1, -47
  addi s2, t2, -8
L16:
  srli t1, a5, 9
  sw t1, 3(s10)
  xor s3, t0, s2
  slt s3, s2, t0
  and a3, a2, a0
  srli a2, a0, 21
  sw s4, 28(gp)
  lw a1, 164(gp)
  bgeu s3, t0, L17
  addi a4, t0, -32
L17:
  slti t1, s2, -398
  sub t0, a5, t2
  xor a4, t0, t1
  sra a4, a3, a4
  sltu a0, a3, a3
  sh a5, 48(gp)
  sra s2, t2, s2
  sll s3, t1, a5
  srl a1, a3, a5
  or a0, a4, t1
  sb s4, 5(gp)
  slt a0, s2, a0
  sub a4, s3, s3
  bltu a2, a1, L18
L18:
  addi a3, a4, -1432
  ori a0, s4, 1848
  bne a4, a2, L19
  addi s2, s4, -7
  addi s3, t1, -57
L19:
  lb t1, 166(gp)
  or s3, s2, a2
  j L20
  addi t0, s2, 1
L20:
  srai a5, t0, 27
  and a0, t0, a5
  sh a5, 3(s10)
  blt s2, a1, L21
  addi t0, s2, -16
  addi a1, s2, -11
  addi s2, a2, 59
L21:
  sub t2, s4, s4
  sub s3, t2, s3
  addi a2, a4, 697
  sh a0, 128(gp)
  srai t1, a0, 18
  mulhu t2, a3, s2
  slt a0, a5, s4
  sw t2, 128(gp)
  lw a5, 156(gp)
  sltiu a2, t0, 1329
  remu a4, a2, a4
  sw t2, 16(s9)
  lb t1, 96(gp)
  blt a3, t2, L22
  addi t0, a2, -8
  addi s4, a3, -62
L22:
  andi t1, t0, 1329
  bge s3, a3, L23
  addi a0, s4, -63
  addi a1, a0, -64
L23:
  sh a1, 56(gp)
  lhu a1, 138(gp)
  srli a4, a4, 23
  sra t2, a1, t1
  or s3, t0, t2
  lh t1, 3(s9)
  slli t2, s3, 1
  srl a4, t1, s4
  srl a4, a5, t1
  slli s2, a5, 9
  or a4, s4, t0
  bne a5, a0, L24
L24:
  and s2, a3, t2
  j L25
  addi s3, a1, 1
L25:
  srl a1, t2, s3
  j L26
  addi a3, s4, 1
L26:
  sw a1, 160(gp)
  lw a5, 196(gp)
  slti s4, a2, -1885
  sub t1, s2, t2
  add a1, t2, a5
  j L27
  addi s4, a1, 1
L27:
  sltu t0, a2, s4
  or a3, t2, s2
  lb s2, 224(gp)
  sltiu a3, a2, 1587
  j L28
  addi t2, a4, 1
L28:
  sra a5, t2, t0
  and a3, t1, a3
  lb t2, 168(gp)
  andi s2, t2, 1520
  csrr t1, 0x5c0
  and t1, a5, a4
  sltiu a0, s4, -372
  sw t1, 76(gp)
  andi s3, t1, -1148
  add t0, t0, s4
  sltu a2, t2, a2
  sw t1, 212(gp)
  beq a2, a0, L29
  addi t1, s4, 48
  addi a2, a2, -21
L29:
  rem t0, t1, s2
  sltiu a2, s4, 1657
  slt a3, s3, s2
  sll a3, a0, t1
  divu t2, a0, a3
  sltu s3, a4, a4
  sltu a0, s4, t2
  mul t2, a5, s3
  bltu a0, s2, L30
L30:
  xor s4, s4, s4
  sra a5, a2, s2
  add s3, t0, t0
  sll a0, t0, a5
  sw t0, 252(gp)
  lw t1, 236(gp)
  sltu s2, s2, a2
  .2byte 0x0000
  sb s2, 71(gp)
  bge s2, t0, L31
  addi a0, t1, -51
  addi a0, a1, -22
  addi s4, a0, -51
L31:
  j L32
  addi a2, a3, 1
L32:
  add s2, s4, s3
  slt a2, t0, a4
  slli a5, a1, 30
  srli s4, t2, 20
  sw t0, 44(s9)
  xori s3, s2, -1804
  sll a1, a4, t1
  slli a0, a1, 17
  sub a3, s4, t0
  add s4, s2, t1
  rem a4, a3, s3
  sll a3, s3, s4
  xor t0, s4, a4
  sh s2, 230(gp)
  sra a0, t1, a2
  bge a0, s2, L33
  addi s2, s4, -53
  addi a2, s2, 52
L33:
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

