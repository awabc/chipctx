  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1332447146
  li a1, -1251068932
  li a2, 1721072507
  li a3, 674462372
  li a4, 2038310630
  li a5, -366159667
  li t0, 1819891013
  li t1, 436210829
  li t2, -729566142
  li s2, -427932348
  li s3, -1186260484
  li s4, 162491909
  li s9, 0x40000000
  mulhsu a0, t1, a4
  or t2, a0, t0
  srl a2, a4, a4
  sll t0, s3, s4
  mulhsu s3, a1, a0
  sub a3, t1, a3
  lh a3, 26(gp)
  and a4, a5, s3
  beq t2, a2, L1
L1:
  csrr a1, minstret
  sub a5, s2, t2
  divu a5, t1, s2
  sra a5, t1, t0
  .2byte 0x0000
  mulh a1, t1, a1
  sw s2, 40(s9)
  divu a0, a0, t1
  slt t1, s3, a2
  sw t1, 228(gp)
  slt a0, t2, s3
  srli s4, a3, 28
  andi t0, s4, 147
  slti a0, s4, -1574
  slt t0, a1, a5
  beq t1, a3, L2
L2:
  slti a1, t2, 895
  sltu a3, a1, a2
  bne t2, t1, L3
  addi a5, t2, -51
  addi a0, a2, -38
L3:
  sw s4, 120(gp)
  lw t2, 8(gp)
  slti a2, t1, 1975
  add a0, t2, a1
  xori a0, t1, -1806
  slt s3, a0, a4
  and a2, a4, s3
  srli a0, a3, 4
  xor t0, t2, t1
  lh t0, 24(gp)
  sltu s3, a4, a1
  bge s3, s2, L4
  addi a0, s3, -49
  addi s2, a0, -26
L4:
  sll t1, a4, a3
  or t0, a3, a2
  or s3, s2, a5
  andi t2, s2, -184
  sw a4, 228(gp)
  sltu s3, t0, t1
  sw t2, 52(gp)
  lw a0, 20(gp)
  beq s2, s4, L5
  addi a4, a1, 5
  addi t2, a1, -27
L5:
  sltiu a2, a5, -1929
  add t0, a3, a4
  bne a5, t0, L6
  addi t2, s4, 50
L6:
  srl a5, a5, s3
  srli a3, t1, 12
  bne s3, a1, L7
  addi a4, s4, -10
  addi s2, s3, -4
L7:
  xor t2, t0, a5
  sub a3, a2, s3
  sub s2, a4, t0
  bge t2, s2, L8
L8:
  j L9
  addi s2, a1, 1
L9:
  xor s2, a1, a3
  bgeu s4, s2, L10
  addi a5, a0, 4
L10:
  sltu t0, a4, t2
  bne t1, a5, L11
  addi a4, a4, -51
L11:
  sra a4, a5, a5
  sltiu a1, a5, 432
  sltu s3, a5, a4
  c.ebreak
  xori a4, a5, 870
  srl t2, a1, a1
  j L12
  addi a0, a0, 1
L12:
  add a3, s2, a5
  xor t1, a5, a1
  ori t0, a5, 1050
  slt t2, t2, s2
  csrrw s4, mscratch, s3
  bgeu a5, a5, L13
  addi t0, a5, 28
L13:
  srl s3, t1, s4
  j L14
  addi s4, s2, 1
L14:
  lb a3, 134(gp)
  bge t2, a1, L15
  addi s4, a4, 22
L15:
  sltiu s4, s4, -112
  sw a1, 248(gp)
  or a0, a4, a4
  andi a4, a1, -1345
  bne t0, a0, L16
  addi s3, a5, 1
L16:
  div a2, t2, s2
  lbu s4, 31(gp)
  slt t1, a2, a0
  srl a4, s3, t1
  bge t2, t1, L17
  addi a5, a4, -17
  addi a5, a0, -64
  addi a0, t1, -42
L17:
  add a0, t2, a0
  sll s2, s3, t1
  lhu a5, 108(gp)
  srli s2, a0, 7
  sll a1, t0, s3
  j L18
  addi a3, a2, 1
L18:
  sra a0, a3, a2
  .word 0xffffffff
  sw a4, 224(gp)
  sll a4, a0, a3
  div s2, a1, a2
  sub a2, a1, s3
  sll s3, t2, t0
  slli s2, a4, 28
  xori a0, t0, -1025
  or a5, t0, s2
  sltiu a3, a5, 1247
  lh s4, 182(gp)
  sll t2, s3, a3
  sub t1, t2, s2
  ori a4, s2, 1402
  xor s3, t2, t0
  mulhsu t1, a1, t2
  j L19
  addi a2, s3, 1
L19:
  .word 0xffffffff
  sw s3, 176(gp)
  lw a0, 200(gp)
  andi s3, a3, 997
  slti a2, a3, -1771
  ori a4, a0, -1477
  csrr t2, minstret
  addi t0, a0, 1728
  mul a5, a1, a3
  sh a1, 28(gp)
  csrrw a0, mscratch, s2
  srl t2, s3, t2
  sltiu a1, a2, -1522
  mulh a2, t0, s3
  or a0, a1, a4
  xor t0, a0, t1
  sw a3, 160(gp)
  sub a5, s3, a3
  srai s2, s2, 13
  sw a3, 36(gp)
  lw a0, 156(gp)
  and a0, s4, a4
  mul a0, s2, a1
  or a0, t1, s2
  srl a4, a0, a3
  slli a0, a5, 4
  div a1, a0, s4
  mul s2, t2, a3
  sltiu s4, a0, -1665
  divu t0, a3, a3
  and a1, a1, a3
  sra a1, t0, s4
  .2byte 0x0000
  sub a0, a0, a2
  xor s2, a5, a2
  .word 0xffffffff
  csrr a3, 0x5c0
  xori a2, a0, -1512
  add a1, a1, a4
  srai a0, a0, 1
  xori t1, t1, 394
  mulh a5, a4, s2
  ebreak
  srl a1, s4, a5
  or t1, a0, a0
  sll a5, a4, s2
  slli s4, a2, 30
  sll t0, t2, t1
  j L20
  addi t0, a3, 1
L20:
  add a5, a2, s2
  srai t2, t0, 9
  sub a1, a5, t0
  rem a1, a4, a2
  sll a2, t0, s4
  j L21
  addi s2, s4, 1
L21:
  sltu t0, s2, a5
  sll a1, t0, a2
  sub a4, a3, t1
  sb s4, 236(gp)
  j L22
  addi a5, t2, 1
L22:
  and s3, t1, t0
  lbu t1, 55(gp)
  sw a0, 20(gp)
  xor a5, a2, t1
  sw a0, 84(gp)
  lw a2, 248(gp)
  sltu a1, t0, a1
  or s4, t1, s2
  j L23
  addi t0, t1, 1
L23:
  sw a0, 216(gp)
  sw a0, 136(gp)
  lw a3, 224(gp)
  srai s3, a1, 12
  blt a1, t2, L24
  addi a3, s2, 13
  addi a3, s2, -27
  addi a5, a0, -36
L24:
  lhu a3, 208(gp)
  j L25
  addi t2, a5, 1
L25:
  bne a0, t2, L26
L26:
  bge a0, a4, L27
  addi a1, a3, -2
  addi s4, a0, -58
L27:
  slt a0, a3, s4
  sra a0, s4, a1
  slt t1, a5, a5
  csrr a5, minstret
  ebreak
  sub t0, a2, t1
  rem s4, s4, s2
  lhu s4, 222(gp)
  csrrw t2, mscratch, t0
  sh s2, 226(gp)
  beq a2, a3, L28
  addi t1, s2, -8
L28:
  and a2, a4, t1
  sw a2, 108(gp)
  lw a5, 32(gp)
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

