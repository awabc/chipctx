  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1083347697
  li a1, -1975375884
  li a2, 1771256649
  li a3, -1501342555
  li a4, 568172436
  li a5, 692102616
  li t0, -955045749
  li t1, -589627107
  li t2, 31120574
  li s2, 2119792345
  li s3, -180855592
  li s4, 1647346915
  and t0, t1, a3
  srli a1, t1, 15
  and a2, a3, a4
  add a4, s4, a2
  srai a3, a3, 28
  ori s4, t2, -1681
  addi t0, t0, 603
  slti a1, a1, -664
  add a2, t2, a1
  and a2, a2, s4
  sw s2, 148(gp)
  mulh a3, t2, s2
  add s4, a3, s4
  sb a2, 61(gp)
  addi a0, s3, 1978
  sra a5, a3, t1
  xori s4, a4, -19
  sltu a2, t2, a3
  bge t2, s4, L1
  addi a3, a3, 36
  addi t2, a3, 52
L1:
  and a1, a0, a2
  srl a2, t2, s4
  or s4, a4, s4
  or t1, a3, s2
  sw a0, 88(gp)
  lw a2, 208(gp)
  blt a1, s3, L2
  addi t0, t2, -5
L2:
  slt s3, a3, s3
  lb t2, 177(gp)
  j L3
  addi a2, s2, 1
L3:
  or a2, s2, a4
  sw s4, 128(gp)
  lw s2, 160(gp)
  div a5, s4, s2
  sra a5, t0, a0
  srl a2, t2, a3
  beq t1, t2, L4
  addi s2, a0, -39
  addi a5, t0, -32
  addi a3, a0, 28
L4:
  add t0, s3, a0
  j L5
  addi s2, a2, 1
L5:
  xori t1, a3, 1694
  sw a3, 48(gp)
  lw s3, 68(gp)
  ori a5, t1, -1119
  sra t1, s2, s2
  beq a1, t2, L6
L6:
  beq t2, a0, L7
  addi a0, a0, -14
  addi t2, a5, -39
L7:
  bge a3, a4, L8
  addi s2, a5, 44
  addi t2, s2, 48
L8:
  bne t0, a5, L9
  addi t2, s4, -35
L9:
  srl a0, a0, a2
  slli s4, a3, 9
  sh a0, 226(gp)
  srl t0, t0, a3
  and t1, s4, a0
  sub s2, a2, a5
  sltu s3, t1, a2
  sb a0, 33(gp)
  sw a0, 12(gp)
  sub t1, a2, a5
  add a0, s2, a5
  ori a4, t2, 691
  sltu t1, s3, t2
  add a4, t2, a1
  bge a3, a2, L10
L10:
  add s3, t1, a2
  j L11
  addi s3, a2, 1
L11:
  mulh a0, t0, a3
  sll t0, t0, a3
  sub t0, a1, a4
  sub a0, s2, t1
  lhu s4, 224(gp)
  sub t0, a0, s3
  srli t1, t1, 10
  slt t1, a3, a3
  sra t1, s4, t2
  rem s4, a4, a3
  j L12
  addi s2, t0, 1
L12:
  and t1, t2, t0
  bge a3, a4, L13
L13:
  and a0, a5, a3
  ori t0, a3, -499
  or t2, s2, t2
  div a5, s3, s2
  srl a1, t2, s3
  slt t0, t0, a3
  slti t0, s3, -1213
  slt s4, a4, t1
  bltu s2, t2, L14
L14:
  srai t1, s2, 6
  lh s3, 124(gp)
  sra t1, s2, t1
  srli s3, a2, 31
  sub a1, s4, s3
  remu s4, t0, a1
  xori a0, a2, -167
  mulhsu a3, a3, t2
  lbu a2, 251(gp)
  add t1, s3, a2
  sw a2, 204(gp)
  lw t2, 168(gp)
  srai t0, t0, 17
  sub a1, s4, a1
  sw a4, 144(gp)
  j L15
  addi a0, t0, 1
L15:
  add a2, a3, s4
  sra a1, a1, a2
  sll s3, s4, a3
  sw a4, 68(gp)
  lw t2, 212(gp)
  add s4, t1, a2
  addi a3, a3, -534
  bge t0, s2, L16
  addi s3, a2, -12
  addi a1, a0, 12
  addi a0, a3, 41
L16:
  andi s2, t1, -1596
  j L17
  addi s4, a0, 1
L17:
  srl t2, a3, a5
  beq s3, a2, L18
  addi s2, a3, -17
L18:
  slti s3, a2, -1365
  sw s4, 220(gp)
  lb s4, 184(gp)
  or a3, s3, t1
  sw s2, 156(gp)
  lw a1, 112(gp)
  srai a5, s2, 23
  srai a0, a3, 7
  xor a2, a2, t0
  sw a2, 124(gp)
  lw a0, 28(gp)
  slt s4, t1, s4
  j L19
  addi s4, a3, 1
L19:
  j L20
  addi s2, t1, 1
L20:
  xor a5, a3, a2
  divu a3, a0, a3
  sltiu a4, s3, 1815
  sw a0, 188(gp)
  or a3, t2, a3
  srl a3, t1, t0
  sll a1, t1, t2
  ori a4, t2, -1108
  mulhu a3, a4, t2
  slt s2, s3, t0
  sra a0, t2, a2
  sh s3, 234(gp)
  sra a3, s2, s2
  sltiu a5, a1, 359
  sra t1, s4, s3
  sra a2, a1, s2
  xor a5, t1, s3
  and t0, t1, t0
  sll a1, t0, t1
  divu t2, s3, a2
  srl s4, a3, s4
  sub a2, a2, t0
  srli a3, t0, 13
  ori s3, t1, 1046
  addi s2, s3, 498
  sra s3, t1, a1
  or t2, a2, s4
  rem t1, s2, t0
  sltu a2, t2, t1
  sb a0, 219(gp)
  srl s3, s3, s2
  add a2, a0, s4
  beq a3, s4, L21
L21:
  bltu s2, s4, L22
  addi a3, a1, 46
L22:
  mulh t2, a4, s4
  blt a1, t2, L23
  addi a5, t2, -24
L23:
  srai a4, a0, 26
  lhu s3, 228(gp)
  or a1, a2, a3
  j L24
  addi a3, a1, 1
L24:
  sw t2, 4(gp)
  slti a3, a5, 1315
  sll t1, s4, a3
  slt t0, a0, a3
  slt a4, t0, a4
  sra a4, s3, t0
  xor a4, s3, t1
  bgeu s2, s3, L25
  addi t2, a3, -36
  addi a3, s2, 22
  addi t1, s2, 37
L25:
  srl a5, a2, t0
  sw s4, 148(gp)
  lw a5, 48(gp)
  lh a3, 168(gp)
  addi a0, a0, 465
  divu a0, a3, a4
  add s3, a5, s2
  slt a3, s4, s2
  sh a2, 88(gp)
  lb t1, 209(gp)
  xor a0, a3, a2
  or a5, s4, s3
  blt a4, a1, L26
L26:
  sll a3, s4, a1
  andi s3, s4, -36
  sw a3, 196(gp)
  sw t0, 96(gp)
  lw s3, 228(gp)
  srl s2, s4, a4
  add t0, s2, a5
  xori a3, t0, -1057
  sw a3, 252(gp)
  lw a0, 24(gp)
  slti s4, t1, 1577
  sll s2, t1, a3
  slt a0, t0, a5
  bltu a4, t2, L27
  addi s3, a5, 25
L27:
  slt a5, a0, a4
  add s3, s3, a0
  sw a4, 64(gp)
  srl s4, t2, a0
  xor a1, a5, t2
  j L28
  addi a2, t2, 1
L28:
  andi a3, t0, -1172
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

