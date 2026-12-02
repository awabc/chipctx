  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1700387762
  li a1, -1665413665
  li a2, 2110739718
  li a3, 601320682
  li a4, 804521503
  li a5, -73746376
  li t0, -1530924319
  li t1, -1968108698
  li t2, 1295862805
  li s2, 1996426755
  li s3, 374798877
  li s4, -1438324022
  j L1
  addi t2, a3, 1
L1:
  sw t0, 100(gp)
  lw s4, 124(gp)
  sltu s3, s4, a4
  slt a4, t0, a5
  j L2
  addi t1, s3, 1
L2:
  j L3
  addi s2, s2, 1
L3:
  div s4, s4, t1
  sltu t2, s3, a2
  sltiu a4, t2, -633
  xor a1, t0, s2
  xor a2, a0, t2
  ori s4, t0, 1017
  slt a2, s3, a0
  add s2, a1, a5
  bltu s3, a5, L4
  addi a4, t0, 63
L4:
  lh s3, 170(gp)
  mul a1, a2, s3
  sra a1, t2, a3
  rem a2, a1, s2
  srli s4, a3, 5
  sltu t1, s2, a1
  sw a3, 156(gp)
  j L5
  addi s4, s2, 1
L5:
  andi t0, s4, -1089
  xor a5, a5, a3
  blt s2, a1, L6
  addi t1, a5, 46
  addi a0, a0, -19
L6:
  sw s3, 236(gp)
  sra t0, a5, a3
  ori t2, s2, 1157
  xori a1, a4, -904
  xori s2, t0, -136
  ori s2, s3, 361
  bltu t1, t0, L7
  addi s3, a0, -29
  addi s3, a1, 51
  addi a4, s4, -33
L7:
  bltu s4, a3, L8
  addi a0, s2, 2
  addi s2, a4, 14
L8:
  remu s3, s3, a0
  slt a5, a5, s3
  sll s2, s2, a4
  srai a4, a1, 14
  sw t2, 84(gp)
  remu s2, a5, s2
  rem a3, a0, t1
  bltu t1, a4, L9
  addi s3, s2, -30
L9:
  srl a4, a1, s2
  srai a0, a5, 2
  sltu a3, a1, a3
  sltu a2, s3, s2
  or a5, a0, s3
  sw a1, 204(gp)
  lw a0, 136(gp)
  lhu a0, 150(gp)
  lbu a4, 155(gp)
  sltu a2, s3, a5
  j L10
  addi a0, a2, 1
L10:
  and a2, s2, t1
  xor a2, a0, a0
  sltu t2, a5, a0
  sltu s2, a2, s4
  bgeu a1, s4, L11
  addi s4, t0, -41
  addi s3, t1, -51
L11:
  slt a0, t1, a4
  mul a1, s2, s4
  sub s4, a0, s4
  j L12
  addi t1, a2, 1
L12:
  ori s3, s4, 1478
  sltu a5, a1, t1
  divu a0, a1, a2
  sll t0, s3, a5
  or t2, a0, a4
  j L13
  addi a0, a4, 1
L13:
  sub a4, a3, t0
  sw a1, 168(gp)
  slti t2, s2, -1570
  lhu a5, 222(gp)
  ori s2, s3, -809
  add s4, a4, a1
  sw s2, 100(gp)
  lw a3, 4(gp)
  srl a3, t1, t2
  and t1, a5, t2
  xori s4, s3, 346
  srai a1, a2, 5
  andi a1, a5, -635
  bltu s4, a0, L14
L14:
  slt a4, s2, a1
  sltu a5, t2, a1
  xor a4, a4, t1
  xori a3, s3, -1492
  bltu t1, s2, L15
L15:
  sra s3, t0, a4
  sltiu a2, s2, -630
  and s4, a5, a4
  slti t1, s2, 677
  slt t1, s2, a2
  j L16
  addi a4, t0, 1
L16:
  blt a2, a4, L17
  addi t0, a4, 2
L17:
  sw t0, 236(gp)
  j L18
  addi a5, s4, 1
L18:
  beq t2, s4, L19
  addi s4, a2, -31
  addi a2, a5, -58
L19:
  andi t2, a0, -64
  andi a5, s2, -1464
  ori a5, a2, 1045
  blt a0, a5, L20
  addi t2, a5, -45
  addi t2, s4, 62
  addi s3, s3, 26
L20:
  sw a3, 240(gp)
  lw s2, 56(gp)
  sw a2, 152(gp)
  lw a2, 184(gp)
  sltu a5, s2, t2
  sub a3, a1, s3
  and a2, a2, a5
  sw t2, 204(gp)
  beq s3, t2, L21
L21:
  slt a4, t2, a4
  xori t1, t2, -1160
  andi t0, a5, -524
  sub a0, a1, s2
  sw a5, 200(gp)
  lw a4, 8(gp)
  sra a4, a5, t1
  xor a4, a1, a0
  add a0, a2, s3
  sw t0, 116(gp)
  lw a3, 100(gp)
  or a3, a3, t2
  slt a2, a3, a0
  sra a0, a5, t1
  addi s2, s3, 1229
  srli a3, s2, 31
  and a1, a4, a2
  or t1, a5, a4
  srai s3, t0, 5
  sltiu a0, a1, -1750
  lh a3, 242(gp)
  sub a0, t0, a4
  j L22
  addi a5, s3, 1
L22:
  sra t0, a1, a1
  sltiu s2, a4, -1213
  lbu a2, 174(gp)
  add s3, s2, a1
  mulh t0, a2, a1
  sltiu a4, s2, 135
  sw a5, 92(gp)
  slli a4, a2, 0
  sub a0, a3, s3
  slt a3, a2, t0
  xor a0, a4, a5
  div a3, s3, a0
  sw a1, 36(gp)
  srli a4, t0, 2
  slti t0, s3, -105
  remu a3, s2, a4
  sw s4, 8(gp)
  sltu a2, a0, a3
  slt s4, a5, a1
  lbu a4, 102(gp)
  sll a4, a2, t2
  srli s3, a0, 3
  slti s2, s3, 1686
  and t2, s4, s2
  sltiu a4, t1, 141
  or a0, t2, t1
  bne a5, a3, L23
  addi a4, s3, -45
  addi a0, a0, 17
  addi a0, t1, -60
L23:
  blt a1, a2, L24
  addi a5, t2, -55
  addi a4, a0, 0
L24:
  srai a1, t1, 22
  bgeu a0, a2, L25
  addi a3, t1, -33
  addi a4, t2, 36
  addi t1, s3, 34
L25:
  slt s3, a4, a5
  add s2, a1, t2
  sw a4, 220(gp)
  lw a0, 236(gp)
  bltu a1, s2, L26
  addi s4, t0, 42
  addi a1, s4, -41
  addi s2, a0, 1
L26:
  sub a1, t0, a1
  xor a5, a2, a3
  slt s3, s4, s3
  slt s2, a5, a5
  sw t0, 68(gp)
  blt t2, t0, L27
  addi a3, s3, -2
L27:
  sltiu s3, s2, 1021
  sw a5, 160(gp)
  addi a4, s3, 1229
  ori a4, a4, -1943
  xori a2, s2, -623
  rem a4, a0, a3
  sll a5, a0, s4
  xor s2, a3, a0
  and s2, s4, a0
  slli s2, a5, 14
  sub a3, s4, a2
  blt a0, a3, L28
  addi a3, t1, 34
  addi t0, s2, -34
L28:
  bge a3, t1, L29
  addi a1, a3, -29
  addi t1, a1, -17
L29:
  mul t0, a3, a0
  mulh a0, t1, a2
  srli a4, t0, 18
  sw a3, 8(gp)
  lw a0, 216(gp)
  sltu t0, s4, t1
  j L30
  addi a1, a0, 1
L30:
  sub a5, s4, s3
  slti a4, a4, 1244
  xor a0, s3, s3
  sltu s2, a4, a2
  j L31
  addi a0, s2, 1
L31:
  slli s4, a1, 15
  rem a5, a3, s4
  j L32
  addi a4, a5, 1
L32:
  mulhsu s3, a4, s2
  ori a2, s2, 1263
  srai s4, a2, 14
  sltiu t2, t2, 1856
  srai t1, a2, 3
  sll a3, a1, a0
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

