  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 954058456
  li a1, 628208300
  li a2, 1020588778
  li a3, -1091139004
  li a4, 358824797
  li a5, 313032677
  li t0, -206364419
  li t1, -764964408
  li t2, 77743662
  li s2, 1410743733
  li s3, -261368789
  li s4, -584060390
  srai a1, t2, 13
  divu t2, a4, s4
  j L1
  addi a0, t0, 1
L1:
  lbu s3, 173(gp)
  rem s3, a1, a0
  xori a3, a5, -579
  add s4, a4, s4
  lb t0, 19(gp)
  sra a5, a4, a0
  sra a2, a4, t2
  or s2, a2, t1
  remu t1, t0, s4
  lbu t2, 198(gp)
  xor s4, a1, a3
  xori a5, a1, 138
  and s2, a4, a3
  beq a4, a1, L2
L2:
  or a5, a0, t2
  sll a4, a2, s4
  sw t0, 0(gp)
  lw a4, 88(gp)
  divu s4, t0, t1
  sub t0, a0, a4
  j L3
  addi s4, t1, 1
L3:
  bgeu t1, s2, L4
  addi t0, t1, -58
  addi t0, t0, -10
  addi t0, a2, -33
L4:
  lhu s2, 94(gp)
  div a3, a3, a5
  sra a1, s2, a4
  xor t1, s3, t2
  srl a0, a1, t1
  sub s4, a5, s4
  j L5
  addi a4, a5, 1
L5:
  or t1, a2, a2
  j L6
  addi s4, a0, 1
L6:
  sra s2, s4, t2
  sra s3, s4, s3
  xor a1, a2, a2
  j L7
  addi a4, a4, 1
L7:
  mulhsu t1, a5, a3
  blt a4, a3, L8
  addi a0, a2, -63
L8:
  sra s2, t0, a4
  mulh a4, t0, s3
  and s3, t2, s3
  srli a1, a0, 3
  xor s2, a2, s3
  sll a3, a2, a5
  ori a0, a0, 732
  sll a4, t0, a3
  sub t1, s3, a4
  sw t0, 12(gp)
  sll t1, a0, t2
  and t2, a3, s2
  mulh s3, t0, s4
  or a5, a2, a4
  beq s2, s3, L9
L9:
  ori a3, a3, -1737
  sll a1, a4, a0
  sub s4, a0, t0
  bne a1, s3, L10
  addi a2, s4, 30
  addi t1, s3, 39
L10:
  and t2, a0, a4
  srl a0, a1, a2
  srli a5, t0, 3
  lh s2, 102(gp)
  mulhu t0, t2, a1
  sw a0, 52(gp)
  andi a4, a5, 175
  sw s3, 128(gp)
  lb s2, 211(gp)
  slt t2, a1, a1
  and s3, t2, a3
  srai a1, s4, 25
  add a0, a5, t0
  or a4, t0, t1
  beq a5, t0, L11
  addi a0, a4, 50
  addi s3, s3, -7
  addi t1, t1, -46
L11:
  add a4, s2, a2
  sub s3, t1, t1
  bne t0, t2, L12
L12:
  mulhsu s4, a0, s3
  lb a2, 114(gp)
  slti a2, t1, -2004
  sra a4, s4, a3
  remu s4, a3, a1
  lh t0, 152(gp)
  slli a2, a4, 18
  ori a5, a0, 744
  sra s2, s2, t0
  srai s2, s4, 19
  xor a1, a1, t0
  xor a2, a2, a1
  bgeu t1, a0, L13
  addi s4, s4, 8
L13:
  j L14
  addi a0, s3, 1
L14:
  andi t2, t0, -1760
  and t1, t1, a2
  slt a2, s4, s2
  mulhu a4, a0, t1
  rem a1, s2, a1
  sw a5, 156(gp)
  lw s2, 200(gp)
  sub a0, t1, a1
  sll s3, a5, a5
  sltu a3, s2, a4
  bltu a4, s2, L15
  addi a2, s2, -51
L15:
  sltu s4, a4, a5
  sltu a0, a4, a0
  j L16
  addi t0, a0, 1
L16:
  or a1, t0, s3
  bgeu s2, a4, L17
  addi s3, a0, -16
  addi a5, s4, 42
  addi a3, s3, 38
L17:
  sw a4, 164(gp)
  lw s4, 192(gp)
  bge a3, a1, L18
  addi s3, a5, -24
  addi a1, t1, 8
  addi t2, s2, 9
L18:
  add t2, a3, s3
  mulhsu s2, s2, a0
  srli a4, s4, 11
  lh a4, 96(gp)
  rem s4, t2, a0
  srl s3, a4, a4
  xor s4, s3, t1
  sw a5, 128(gp)
  sra a1, a4, t1
  sub s2, s3, s2
  j L19
  addi t0, t0, 1
L19:
  sw a5, 148(gp)
  lw a2, 188(gp)
  sb t2, 10(gp)
  sw a5, 164(gp)
  or s4, t0, a0
  lh a5, 94(gp)
  lbu t2, 43(gp)
  and t1, a2, a0
  sll s3, s3, t2
  bge t1, t2, L20
  addi s4, t1, 37
L20:
  or t1, a2, t1
  sltiu a0, a2, 597
  mulh t0, a1, a2
  sw a3, 216(gp)
  lw s4, 196(gp)
  xor a3, a1, s2
  j L21
  addi s3, a3, 1
L21:
  sub s2, a5, t0
  andi s4, a2, -1828
  sll t2, a2, a3
  j L22
  addi s4, a0, 1
L22:
  xor s2, a2, a0
  div a2, a5, a1
  xor a2, a4, a3
  slli s3, t2, 9
  sltiu a4, a1, 1900
  bge a4, a2, L23
L23:
  sub s3, t0, a3
  srai s2, t1, 22
  bne a0, a0, L24
L24:
  sb s3, 103(gp)
  xor a4, a5, a3
  add t0, a5, a1
  sub a1, a1, a4
  beq a2, s3, L25
  addi t1, s3, 42
  addi s4, s4, 41
L25:
  slt a2, t1, s4
  sra s3, a4, t2
  sub t0, a2, a3
  sltu a0, t2, s2
  remu t1, t2, a4
  and t0, t1, s3
  xor a2, a1, t2
  sw a4, 32(gp)
  lw t1, 160(gp)
  and t0, t0, a5
  slli a1, t1, 27
  lbu t1, 226(gp)
  slti t0, a0, -209
  andi a5, t2, -1552
  blt a3, a0, L26
  addi a3, a0, -31
  addi t0, s4, 36
  addi a0, a1, 16
L26:
  add a4, t2, t1
  mulh a5, s3, a5
  xor s3, a4, a3
  sltu a5, a1, a2
  slt a4, a2, t2
  sub a5, a4, s4
  lh a1, 90(gp)
  or a4, a4, a1
  or t2, a2, a2
  sll a0, a3, t1
  j L27
  addi s2, s4, 1
L27:
  andi t2, s2, 1299
  sw t0, 100(gp)
  lw a4, 116(gp)
  slt t0, t0, a2
  remu a2, t2, t2
  andi a4, a3, -23
  mulhu a0, t0, t2
  and s3, a5, a3
  xor a0, a4, a4
  or s2, t1, t0
  sltu t1, t0, a0
  add s2, a0, a5
  sll s4, t1, s3
  sub a3, s3, a0
  add s4, t2, a4
  srli s2, t1, 7
  ori t2, a2, 1504
  srl a2, s3, s2
  srai s2, s3, 15
  sw t2, 12(gp)
  lw t1, 148(gp)
  mul s4, a1, t2
  beq a3, s4, L28
  addi a4, a2, -12
  addi s4, a5, 6
  addi t1, a5, 15
L28:
  bltu a0, t1, L29
  addi a5, t1, 4
L29:
  rem t2, s4, a3
  bge t1, a4, L30
L30:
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

