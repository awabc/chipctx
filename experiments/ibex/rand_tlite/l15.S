  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1440211467
  li a1, 1961607607
  li a2, 1794070420
  li a3, 1858577833
  li a4, 1263824830
  li a5, -1428729008
  li t0, -1131767377
  li t1, 765626544
  li t2, 582019068
  li s2, 2086667525
  li s3, -354308396
  li s4, -1160163004
  li s9, 0x40000000
  li s10, 0x1ffffc
  blt s3, s3, L1
  addi a5, s3, -39
  addi a1, t2, -3
L1:
  bne a2, a0, L2
L2:
  lbu t0, 49(gp)
  slti a3, s4, -1507
  srli s4, t0, 14
  and a3, a3, s4
  sra s3, s3, s2
  sw t1, 48(gp)
  ecall
  lh a1, 250(gp)
  rem t0, s4, t0
  ori a1, a4, 1039
  j L3
  addi a1, a0, 1
L3:
  or s3, s3, a1
  j L4
  addi a3, a1, 1
L4:
  slti s3, t0, 1966
  add s2, a1, s2
  slt a0, a5, s3
  addi a2, s3, -1593
  sb s3, 103(gp)
  sw a3, 4(gp)
  lw s3, 184(gp)
  sltu a4, t1, a0
  ori a1, a2, -1456
  sw s2, 136(gp)
  lw a4, 4(gp)
  xori s3, t1, 582
  sll a2, a4, s2
  and s4, a1, a2
  slti t1, a0, 28
  sll a2, t2, s4
  j L5
  addi a4, s4, 1
L5:
  mul t1, a0, s2
  csrrw t0, mscratch, s4
  and a1, t2, a3
  div a2, a0, s3
  csrr a2, minstret
  sw t2, 48(gp)
  lw s4, 44(gp)
  xor a2, t1, a1
  rem a5, s3, s2
  addi s2, a5, 1703
  sra a2, a1, s3
  andi t2, a2, -1798
  or a5, s3, a0
  sw a5, 88(gp)
  lw s3, 164(gp)
  sw a5, 60(gp)
  lw a5, 116(gp)
  slt a5, a4, s4
  andi a1, s2, 1843
  lb t0, 39(gp)
  srl a1, a2, a5
  ebreak
  sltu t2, s2, a5
  remu a5, a2, t2
  sw s4, 192(gp)
  slti s4, a3, -225
  xori s2, t0, 1458
  bltu a0, t0, L6
  addi s3, a4, 63
  addi t0, s4, 44
  addi s2, a3, -46
L6:
  slt s2, s3, s4
  srli a0, t0, 31
  addi a5, a1, 248
  sll s3, a0, a5
  sh s2, 140(gp)
  and t2, a4, t1
  lh a5, 66(gp)
  rem a0, a3, a2
  ebreak
  srl t0, a2, a2
  lb s3, 205(gp)
  j L7
  addi s4, s3, 1
L7:
  sub a0, t1, a0
  or a2, t1, t2
  sw a0, 8(gp)
  and a3, t2, a5
  bge a2, s2, L8
L8:
  xori a5, a2, -1043
  ecall
  xor t2, a5, t0
  bge a0, a3, L9
L9:
  sltu t0, a4, a1
  bge a4, s3, L10
L10:
  mul t1, a1, a5
  xori a1, a2, 1378
  j L11
  addi s2, a5, 1
L11:
  srai a3, s4, 11
  slli a4, s3, 30
  slt a4, a3, a5
  or a1, a4, s4
  bne a2, a2, L12
  addi a3, t1, -8
  addi s4, s3, -38
L12:
  sltu a3, t1, t2
  add t1, a2, s4
  sra a2, s3, t0
  ori a1, a5, 757
  xor a2, s4, a1
  csrr t2, 0x5c0
  lbu a2, 18(gp)
  add a5, a4, a1
  ecall
  sra a4, t2, a1
  srl t2, a2, a3
  sll t2, a5, a4
  sw a2, 216(gp)
  lw t2, 88(gp)
  .word 0xffffffff
  csrr a1, minstret
  xori s3, a2, 1539
  add s4, t1, a4
  sw a5, 128(gp)
  lw t0, 204(gp)
  j L13
  addi s2, s2, 1
L13:
  andi a3, s4, 1756
  add a1, a5, a5
  lbu s2, 231(gp)
  remu s3, s3, a1
  ori a5, a0, -73
  sb a3, 152(gp)
  slt a5, s4, a3
  ori s3, s4, 653
  beq s3, t2, L14
  addi s3, a3, -57
  addi a3, t2, -34
L14:
  sltu a1, a2, a1
  sub t0, s4, t1
  andi t1, t1, -537
  slt s4, a1, t0
  add t1, t1, s4
  srai s2, a0, 9
  and t1, a5, a5
  blt a4, t0, L15
  addi s4, t2, -1
  addi a4, t0, -57
L15:
  remu t2, s3, a2
  bgeu s3, s3, L16
  addi a4, a3, 21
  addi s4, s4, -13
  addi s2, a0, 33
L16:
  bltu s4, t0, L17
  addi a1, a1, -32
  addi t1, s4, -47
  addi a2, a5, 21
L17:
  sw a5, 104(gp)
  xor a1, t2, s2
  bltu a3, t2, L18
  addi s3, s3, -18
  addi a1, s4, -34
  addi t0, t0, 25
L18:
  slli a0, t2, 14
  .word 0xffffffff
  bltu a4, a4, L19
  addi a1, s3, -32
  addi a1, s3, 57
  addi a2, a3, -19
L19:
  xor s3, t1, t2
  bge a1, a5, L20
L20:
  bne a5, a0, L21
  addi t2, a5, 37
  addi t0, a5, 42
L21:
  ori a5, a4, 1614
  bgeu s3, a5, L22
L22:
  slti t1, s3, -1431
  slti a4, t0, -1070
  beq t1, s2, L23
  addi a2, s3, -56
  addi s3, t0, 1
L23:
  add t1, a2, s2
  ebreak
  lbu a2, 193(gp)
  add a2, t2, t2
  mulh a3, s2, a4
  srai a5, a3, 18
  and s2, t2, a3
  slt t2, a3, t2
  and t1, s2, a4
  mulhu a4, a3, a3
  sh a3, 122(gp)
  or a5, a0, t2
  sll a4, a1, t0
  sll s2, a0, a1
  mulhu a5, a5, t2
  or a1, s2, a5
  lb a2, 117(gp)
  sb t2, 28(gp)
  and a4, t2, t2
  blt s3, a4, L24
  addi a3, a1, -8
L24:
  j L25
  addi a1, a3, 1
L25:
  slli a2, a3, 21
  sw a2, 28(gp)
  lw t1, 164(gp)
  csrr s2, 0x5c0
  j L26
  addi t0, s2, 1
L26:
  srl a5, a4, s3
  csrr s4, minstret
  slt s2, a5, s3
  sw t0, 132(gp)
  j L27
  addi a1, a2, 1
L27:
  bltu a5, a4, L28
  addi s2, s2, -47
  addi t0, a2, -45
  addi t2, a3, -49
L28:
  blt a4, a4, L29
L29:
  bne t1, a3, L30
  addi t0, a2, 31
L30:
  or s3, a2, t2
  sll a5, a3, a0
  ori s2, a0, -1029
  slti t2, s2, -1961
  srl t0, s3, a0
  sltu a0, s3, a3
  j L31
  addi s4, a5, 1
L31:
  sra a0, a2, a0
  sra a1, s3, a1
  sltu a2, t2, s2
  .word 0xffffffff
  csrr t0, minstret
  sub a1, t0, a5
  csrr s2, minstret
  xor t1, t1, t2
  xori t1, a4, -1351
  and s3, a0, a4
  or t2, t1, t2
  bge t0, s4, L32
  addi s3, t1, -56
  addi a0, t0, -16
L32:
  slt a0, t2, a2
  add a5, t0, a4
  add a3, a4, a1
  sltu a2, s3, a3
  sltu a1, a3, a0
  j L33
  addi a4, t0, 1
L33:
  .word 0xffffffff
  csrr a2, minstret
  j L34
  addi s2, s3, 1
L34:
  srli s2, a1, 17
  remu s3, a5, s2
  andi t2, s4, -841
  ebreak
  sltiu a2, a5, -1081
  add t0, s2, s2
  or a4, a5, a2
  sll a1, t2, t0
  srli a4, a3, 23
  xor s4, a3, t0
  andi a3, a3, 999
  add s3, s3, t2
  addi a1, a4, 476
  andi s4, t0, -135
  ebreak
  lhu s2, 2(gp)
  sub a4, a2, a3
  mulh s4, a4, t1
  or a4, s4, s4
  j L35
  addi s3, t0, 1
L35:
  andi a5, t2, 1846
  c.ebreak
  and a1, t2, a4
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

