  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -946683646
  li a1, -174895475
  li a2, 202854522
  li a3, -1711541931
  li a4, 9512616
  li a5, 1960094664
  li t0, 81057881
  li t1, 1245241796
  li t2, -965562047
  li s2, 1671824504
  li s3, 70297511
  li s4, 1170202946
  lh s2, 92(gp)
  j L1
  addi s3, t1, 1
L1:
  srl a0, s4, a0
  xor s3, t1, a1
  lbu t1, 58(gp)
  sltu a4, t1, a5
  bge a0, a0, L2
L2:
  slli a3, a5, 16
  srli s3, t1, 19
  mulh a3, t2, s2
  addi a1, s2, 101
  j L3
  addi a5, s2, 1
L3:
  xor a4, s2, a2
  lh t0, 228(gp)
  srl a1, s4, a4
  j L4
  addi a1, a0, 1
L4:
  sub a2, t1, t1
  sltu a2, s3, a0
  addi a1, a2, -765
  and t0, s3, s2
  bne s3, a4, L5
  addi a0, a1, 17
L5:
  lbu a2, 11(gp)
  lh a3, 136(gp)
  sll s4, a0, s4
  lhu a3, 36(gp)
  blt a2, s2, L6
  addi t0, s3, -34
L6:
  xor a1, t2, s4
  sw s2, 80(gp)
  addi t1, t1, 583
  divu a0, a0, s3
  bltu s3, s2, L7
  addi a0, a4, -64
  addi s3, a0, -22
L7:
  sltu a3, a3, a5
  lhu s4, 54(gp)
  add t1, s4, s4
  xor a0, a3, t2
  j L8
  addi s4, a4, 1
L8:
  lb s4, 176(gp)
  lhu t0, 92(gp)
  srl a1, a4, s2
  xor t2, t2, s3
  srl s2, a5, s2
  sw t0, 152(gp)
  lw a5, 20(gp)
  sw a5, 40(gp)
  beq a1, s2, L9
  addi a0, a0, 5
L9:
  srl s2, t2, s2
  srai s4, s3, 16
  and s4, a4, a5
  slt a5, a1, a1
  slti a1, a4, 207
  sub s2, a3, s3
  add a1, a5, t1
  sw a0, 108(gp)
  rem a5, s3, a1
  slt t0, t1, t2
  sra t0, t1, a3
  andi s2, a2, -1081
  sw s2, 160(gp)
  lw a5, 76(gp)
  sb t0, 193(gp)
  rem a5, s3, a0
  xor s4, s2, t1
  srl a2, a2, s2
  bne a3, a4, L10
  addi a5, a3, -56
L10:
  addi a0, a4, 743
  sub a4, t0, a3
  slt t1, a4, t1
  j L11
  addi a3, s3, 1
L11:
  sll s4, t2, a4
  bge t0, t0, L12
  addi a2, a1, 10
  addi s3, a2, 11
L12:
  sll a4, a5, t1
  rem t1, a4, a0
  sw a5, 196(gp)
  lw a2, 208(gp)
  and s2, a4, a3
  ori a5, a1, -1855
  sll t2, a5, a1
  ori a3, s2, 1834
  add a2, s4, s4
  and s3, t2, t0
  sh a3, 6(gp)
  sw a3, 132(gp)
  lw t2, 224(gp)
  mulhsu t0, a0, a3
  div t1, a2, a2
  sb t2, 209(gp)
  bge s3, s2, L13
  addi s2, a5, 16
  addi t0, a2, -62
L13:
  addi s4, s2, -1245
  beq a0, s3, L14
L14:
  xor s3, s4, s4
  srai a4, a2, 5
  sll t1, a4, a2
  sra a2, a3, a5
  and a0, a3, s3
  mulh a2, a3, a5
  srl a3, a2, a4
  bne s4, a4, L15
  addi a5, s4, -44
  addi a0, t0, 7
  addi s4, s2, 45
L15:
  add t2, a1, t2
  bltu a4, t1, L16
L16:
  slt t1, s3, a2
  add s4, a4, a2
  or t0, a3, a3
  j L17
  addi t2, s3, 1
L17:
  sll a5, a4, s2
  mul a5, a2, s3
  andi t1, a2, -410
  lbu s4, 130(gp)
  sra a0, a0, a5
  sltu t1, a0, a4
  sra t2, s3, s2
  sw s3, 48(gp)
  sw a4, 124(gp)
  bne s2, a3, L18
  addi t2, s2, 32
  addi a2, a5, -59
  addi a0, a1, 48
L18:
  remu s2, t0, t2
  sll s2, s4, a0
  and a4, a0, a4
  srai t1, a1, 14
  sb s4, 108(gp)
  xori a0, s4, -929
  sub t0, a5, a5
  bne a2, a0, L19
  addi a0, a2, 57
  addi t0, a4, 9
  addi a4, a0, 34
L19:
  add a1, t2, a2
  sltiu t1, a0, 1164
  ori t1, a0, -722
  slli t1, t0, 9
  and t1, s2, a2
  div t2, a5, a2
  sltu a1, a0, t1
  bgeu a0, a2, L20
  addi s4, s2, -51
  addi s4, a0, 51
L20:
  slti a0, t0, 1081
  and t1, s2, a3
  sra a4, a3, a5
  and a2, a3, s4
  sltu a1, t0, a3
  sw a2, 84(gp)
  lw t1, 156(gp)
  ori t1, s3, 898
  slt t2, s2, a2
  sw t0, 164(gp)
  slli t1, a4, 9
  bge a1, a5, L21
  addi a2, a0, -33
L21:
  sra s3, t0, t1
  sw a2, 108(gp)
  mulhsu a0, s4, a3
  slli a4, s2, 28
  and s3, a4, s3
  slt a1, s4, s2
  sltu a2, a2, s2
  xor a0, s2, s4
  sub a0, a5, s2
  and s3, s2, s2
  and s4, t1, a2
  sltu a4, a0, t2
  blt s2, t2, L22
  addi t0, a1, 8
  addi s2, s2, -56
L22:
  lh t1, 158(gp)
  bltu t2, a5, L23
L23:
  bgeu a3, s2, L24
  addi a0, a2, 43
L24:
  j L25
  addi a2, a3, 1
L25:
  bge t2, a2, L26
  addi s2, t0, 46
  addi a5, a3, 32
L26:
  sll s2, a2, a5
  bge t0, a4, L27
  addi a2, t0, -18
  addi a0, a2, -27
L27:
  or s3, s2, a4
  addi s2, s3, -189
  slli a2, t1, 27
  or a2, a3, a2
  ori t2, t1, 1007
  sb s2, 115(gp)
  sub a5, a3, s4
  sw t1, 228(gp)
  lw a5, 20(gp)
  blt a0, s2, L28
  addi a3, a2, -19
  addi s3, a4, -4
  addi a3, a3, 25
L28:
  blt t2, t2, L29
  addi t2, t2, -52
  addi a2, a0, 11
L29:
  sltu t1, a4, t2
  beq t0, a1, L30
  addi a5, t0, -48
  addi s3, a0, 26
  addi t1, a3, -38
L30:
  slli a3, t0, 4
  ori s3, t1, -329
  slt a4, s2, t1
  sll a2, a3, s3
  div s3, t0, s4
  bltu a4, a0, L31
  addi s3, a5, -11
L31:
  or t1, t2, s2
  sub a4, t1, a1
  sltu a2, s3, a3
  sltiu t1, s4, 592
  srl a1, a0, s2
  and a3, a0, a0
  mulh a0, t1, t0
  or a4, t1, a3
  sw a5, 24(gp)
  lw s4, 8(gp)
  j L32
  addi a3, a3, 1
L32:
  srli s3, a5, 18
  mulh a2, s4, a0
  andi s4, t0, 556
  add s3, t0, a0
  divu a0, a3, a4
  sb s3, 142(gp)
  srl a5, s4, t1
  addi a4, a0, 1517
  sll a2, a4, t0
  sw s3, 28(gp)
  sltu a4, t0, a2
  and a0, a2, a4
  sw s4, 172(gp)
  lw t0, 144(gp)
  blt t2, s3, L33
  addi t1, s2, 49
  addi t2, s4, -62
L33:
  or s2, s3, s4
  beq s4, a2, L34
L34:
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

