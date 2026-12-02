  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 106309677
  li a1, -1471910374
  li a2, -2108529328
  li a3, 1726990585
  li a4, 1166912986
  li a5, -586946579
  li t0, -1273204149
  li t1, -1028685483
  li t2, -1456739125
  li s2, -870046948
  li s3, -1236877549
  li s4, -1088081005
  li s9, 0x40000000
  li s10, 0x1ffffc
  .word 0xffffffff
  csrr s4, minstret
  bgeu a0, a0, L1
  addi a5, a2, 33
  addi a4, s4, 8
L1:
  sh t1, 168(gp)
  sll a5, t2, a4
  .2byte 0x0000
  srli a4, t1, 29
  sw a2, 112(gp)
  sltu t2, a1, a0
  lh a5, 126(gp)
  sll a0, a2, s2
  sltiu a2, a1, 515
  add t1, s3, s4
  and a2, a5, s3
  xori a3, t2, 1253
  andi a5, t2, 1684
  j L2
  addi s3, a5, 1
L2:
  slt a1, t2, t1
  .word 0xffffffff
  csrr t1, minstret
  sw a4, 72(gp)
  lw s4, 220(gp)
  csrr t0, minstret
  sw s2, 204(gp)
  sub a0, s2, a2
  j L3
  addi t0, s3, 1
L3:
  slli a3, a0, 24
  and a0, a1, a5
  sub s3, t0, s4
  mulh a0, a2, t0
  bgeu a1, s3, L4
  addi a2, t2, -29
  addi a3, a1, 9
L4:
  bne t1, a0, L5
  addi t0, a1, -7
  addi t0, t1, -17
L5:
  ori t1, t0, -164
  and a4, a4, s3
  sra t0, a5, a5
  sw s2, 44(gp)
  .word 0xffffffff
  csrr s3, minstret
  sub a2, a2, t2
  sltu a1, a0, s3
  slli a3, s3, 7
  sll s4, t1, a5
  sw t1, 84(gp)
  lw t2, 56(gp)
  sw s3, 88(gp)
  lw t2, 68(gp)
  sub s4, a5, a1
  ori a3, a4, 952
  beq s2, t2, L6
  addi s4, a2, 59
  addi t0, s2, 49
L6:
  add a4, a1, s3
  andi a1, t1, 577
  slti s2, a2, -2027
  srl s3, s4, s3
  srl t1, s4, a0
  ecall
  ebreak
  lh s3, 216(gp)
  and t0, t2, a2
  and a4, t2, a4
  blt t0, a0, L7
  addi s3, s3, -14
  addi t0, s4, 54
  addi a3, a5, -1
L7:
  lhu s4, 148(gp)
  slli a2, s3, 0
  and a3, t2, s3
  sw a2, 244(gp)
  rem s3, a4, a1
  sltu a0, s3, t1
  sll a2, a3, a3
  mulhu a1, t2, a0
  csrr a5, minstret
  slt t0, t1, a3
  sw s4, 224(gp)
  andi a0, a4, -990
  bge a5, a5, L8
  addi s4, s2, -12
L8:
  srl s4, s4, a1
  xori s2, t1, -85
  sb t1, 190(gp)
  or t0, s4, t0
  srl s4, t0, s3
  xor t0, t2, a1
  srai a2, t1, 4
  .2byte 0x0000
  xor t0, a1, a5
  mulhsu a3, a0, a5
  mulhsu a4, t1, a5
  remu s4, s4, s3
  ori a1, a5, -1273
  srl s3, a2, s3
  j L9
  addi s3, a5, 1
L9:
  bne a1, a3, L10
  addi a5, t0, 38
  addi a1, s2, -31
L10:
  slt a2, a5, t1
  sw t2, 0(gp)
  lw s2, 244(gp)
  slli a4, s3, 14
  ori a4, a4, 2023
  add s4, t1, a3
  lhu a4, 64(gp)
  sw t1, 240(gp)
  lw t0, 200(gp)
  slt a4, s3, t2
  lhu a1, 224(gp)
  lb a2, 105(gp)
  sra a1, t0, t1
  andi a1, a0, -1128
  lh a5, 40(gp)
  mul a5, s4, a3
  j L11
  addi a2, a2, 1
L11:
  addi s4, a3, -455
  srl a0, a1, s3
  and t2, t0, t0
  slti a1, t2, -245
  slt t0, a1, a0
  sw s3, 8(gp)
  lw t0, 184(gp)
  sll a4, s2, a2
  and a5, a3, a2
  andi t0, a3, 1104
  lb s3, 23(gp)
  lh s4, 248(gp)
  xor a4, s4, s4
  beq a3, t1, L12
  addi t2, a1, -54
  addi a1, t2, -21
  addi a4, a1, 55
L12:
  bge s3, s4, L13
  addi a0, t1, 15
  addi a3, s3, 14
L13:
  sw a0, 204(gp)
  slt a5, t2, s2
  xori s3, a2, 1154
  add s3, t1, s4
  sh a1, 24(gp)
  divu t2, s2, a4
  lb s4, 64(gp)
  or a5, s3, a3
  sub a3, t0, s3
  sra t2, t1, a0
  sw a5, 128(gp)
  lw s4, 196(gp)
  sra t0, s4, a4
  and a2, a5, t1
  sw s2, 136(gp)
  and a2, a2, a0
  sw s4, 164(gp)
  lw t2, 232(gp)
  csrr a5, minstret
  sw t2, 0(gp)
  srli a3, t2, 16
  bge t1, s3, L14
  addi a5, a3, -41
  addi a5, t2, 3
L14:
  sw s4, 104(gp)
  lw a3, 80(gp)
  mulh s4, a4, a5
  div a4, s3, a1
  slti a1, a3, -1250
  sltu a4, a0, s4
  beq s3, a0, L15
  addi t0, a3, 2
L15:
  or t2, a3, a3
  sltu a5, a2, s4
  sw a5, 208(gp)
  lw s2, 0(gp)
  mulhsu s4, a5, a0
  lh s4, 74(gp)
  slt a1, a2, a3
  sb a1, 234(gp)
  sltu s3, a3, a4
  srli a4, a3, 5
  xor s2, a1, a2
  blt t1, s4, L16
L16:
  add a3, t1, a5
  beq s3, a0, L17
L17:
  andi t0, a3, -660
  sltu a1, t2, t2
  srli t2, t2, 5
  j L18
  addi t0, a4, 1
L18:
  xor a0, t2, a5
  bltu a1, a0, L19
  addi a2, t0, -6
  addi a4, a2, 8
  addi s4, t1, 6
L19:
  ebreak
  remu s4, s3, a0
  xor t0, a5, a0
  sltu t0, a1, a0
  ori a3, a3, 201
  xor s2, a0, s2
  sub a3, a1, a5
  lh s3, 242(gp)
  slti t2, a5, -1261
  slti t0, s4, -1458
  slli a5, a5, 3
  sltu a4, s2, a3
  add t0, a2, t1
  ori t1, a0, 931
  add t2, s4, t0
  xor s2, t1, a5
  sltu a0, t0, a4
  ori t2, a3, 2030
  xor t2, a0, t2
  or a2, s3, s4
  or t0, s4, a2
  j L20
  addi s4, s3, 1
L20:
  and a4, a2, a4
  slt a2, a0, s2
  xori s3, t2, 526
  beq a2, s3, L21
L21:
  sltu s4, s2, s2
  slt s2, a0, a3
  j L22
  addi s3, t1, 1
L22:
  sra a4, a4, a5
  sll a2, a1, s4
  sll s4, t2, t0
  xor a0, s3, t0
  slt a2, s3, a4
  .word 0xffffffff
  csrr s2, minstret
  srli s2, s2, 27
  sltu a1, t2, a1
  srli a3, s4, 30
  sra a2, a5, t2
  sra s4, a1, a1
  xori t0, t1, -825
  .2byte 0x0000
  slt t1, a4, t0
  bge a5, s3, L23
L23:
  divu a1, s2, s3
  ebreak
  lhu t1, 246(gp)
  j L24
  addi a0, t0, 1
L24:
  add a1, a0, s4
  blt s4, s3, L25
  addi a1, s2, -26
L25:
  xor a2, a0, s4
  bge a4, a2, L26
L26:
  ebreak
  csrr a0, minstret
  sra t2, a1, s3
  sub a1, s4, t1
  bne s3, s3, L27
  addi a2, a0, 6
  addi a3, a4, 54
L27:
  mulhsu s2, s3, s4
  lb t1, 9(gp)
  blt s3, t0, L28
  addi s4, a2, 53
L28:
  sub a0, a2, s3
  slti t1, s3, -124
  j L29
  addi t0, t1, 1
L29:
  or s2, a0, a5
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

