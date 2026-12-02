  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1975517179
  li a1, 1597142368
  li a2, -1169852857
  li a3, -727385644
  li a4, 918309634
  li a5, -1431539478
  li t0, 1698251360
  li t1, -1640177056
  li t2, -731414005
  li s2, 624926924
  li s3, 1555955985
  li s4, 350127326
  sltiu a5, s2, 402
  andi t1, t1, 68
  add s2, a0, a1
  sw a2, 212(gp)
  lw a1, 36(gp)
  addi t2, a3, 1728
  bne t1, s3, L1
  addi a2, a2, -18
L1:
  sra t0, a0, a2
  add s2, t1, a1
  or a0, a2, s4
  srl t1, s2, t2
  sw t1, 96(gp)
  xori s4, a0, -1895
  mulhsu a0, a4, a0
  bne a1, a1, L2
  addi s2, a1, 14
L2:
  add a2, s3, a1
  ori a3, a2, -592
  or a2, a3, a3
  sw a1, 100(gp)
  slti s4, a3, -101
  slli s4, t1, 18
  mulh t0, a3, t2
  or t1, a0, t0
  xor s2, s2, t1
  sll t2, a2, t2
  add s2, a2, t1
  xor a4, t0, a0
  andi t1, a0, -704
  add a1, a4, s4
  sb a1, 170(gp)
  sll t2, t1, a1
  sub s4, a1, a4
  bge t1, t1, L3
  addi s2, s4, -5
L3:
  sltu a5, a2, a1
  slti s3, t0, -245
  bgeu a1, t2, L4
  addi s2, a2, -28
  addi a3, s4, -56
L4:
  bgeu a2, a3, L5
L5:
  j L6
  addi s3, s2, 1
L6:
  xor a4, a2, a0
  and t2, s2, a0
  addi s2, t2, 1368
  andi a3, s3, -402
  sll a1, t2, s3
  sll t1, a4, t0
  srli a0, s3, 3
  andi s3, t2, 1139
  slt a5, a4, s3
  add s4, a2, s2
  slti t1, a0, -456
  xor s2, a1, a0
  sltu a1, a1, a5
  ori a2, a3, -1813
  j L7
  addi a5, a5, 1
L7:
  bge a1, a1, L8
  addi a1, t0, -54
L8:
  sub a2, s2, s2
  or a5, s4, a1
  and a0, a3, a0
  sltiu s3, t2, -132
  bne a1, a5, L9
L9:
  sra s2, s3, a2
  j L10
  addi a1, a0, 1
L10:
  remu t2, s2, a2
  mul a2, s4, s4
  mulhu a3, s4, t2
  or a3, a4, a5
  and s4, a1, s2
  j L11
  addi a3, s4, 1
L11:
  beq s2, t0, L12
  addi s2, s4, 49
L12:
  sra a3, a1, a4
  lh a4, 94(gp)
  mulh a4, s4, a5
  sll t2, a2, t0
  sub s3, a5, a0
  sltu a4, a5, a5
  sra a1, t2, t0
  sra s2, a4, a5
  add a2, a1, a2
  bltu t2, a3, L13
L13:
  andi t0, a5, -49
  sra s4, s3, a3
  sw t1, 16(gp)
  lw a4, 96(gp)
  beq s4, s2, L14
  addi s2, t1, -48
  addi a3, a0, 37
L14:
  divu a1, t2, t2
  sub s3, s3, s3
  sra s4, s4, t1
  bgeu s3, a0, L15
  addi a2, s2, 33
  addi s2, t0, 3
L15:
  sra a1, a0, t2
  lb a1, 182(gp)
  sltiu s3, t1, 1817
  and a5, a2, t1
  bltu t1, a5, L16
  addi s3, s3, -33
  addi a4, t1, 29
  addi a1, a1, -2
L16:
  sltu s3, a3, t1
  srl a5, a1, s2
  andi a5, a4, 871
  andi a2, a2, -933
  j L17
  addi t0, t2, 1
L17:
  slti a4, s3, -764
  slti t2, s3, 225
  divu a2, s3, s4
  j L18
  addi s4, a3, 1
L18:
  sw t2, 248(gp)
  lw a2, 76(gp)
  sra a5, a4, a5
  sw a4, 52(gp)
  sw s2, 188(gp)
  lw s3, 108(gp)
  sw t0, 232(gp)
  sh t1, 212(gp)
  lbu t0, 16(gp)
  sw a4, 72(gp)
  lw a2, 28(gp)
  lbu a1, 228(gp)
  ori a2, s3, 1596
  sw s4, 92(gp)
  slt t1, a1, a2
  or s3, s4, a3
  slt t0, t1, a5
  lbu s2, 129(gp)
  blt a1, a0, L19
  addi a0, a1, 42
  addi a5, a4, 24
  addi s2, a4, 3
L19:
  addi s2, a2, 1490
  srl t2, s3, a2
  sltiu t1, t0, 913
  slti a2, s3, 1870
  mulh s4, a4, a2
  sw t1, 64(gp)
  lw a1, 96(gp)
  sub t2, a2, a0
  sb t1, 236(gp)
  sltu t0, a1, s3
  xori s4, a5, 896
  ori t0, a2, -1614
  remu a4, t2, a2
  div t2, a4, a4
  sltu t0, a0, a1
  sltiu s4, t1, 444
  slt a1, a2, t0
  srl a4, a1, a0
  ori s4, t2, -1193
  slti t1, t0, -135
  sltiu s3, s2, -311
  sw t1, 172(gp)
  lw a5, 32(gp)
  sra a4, a1, a2
  lh a5, 102(gp)
  blt s4, t2, L20
  addi s3, s2, 10
L20:
  lh s4, 128(gp)
  slti t1, a4, 1720
  blt a4, s3, L21
  addi s3, a4, 3
  addi a3, t2, -47
L21:
  bgeu t0, s3, L22
  addi s3, a5, -49
  addi t1, t0, -56
  addi a4, a2, 25
L22:
  lh t0, 96(gp)
  srai s3, a1, 9
  lbu s2, 9(gp)
  mulhsu a5, a5, a2
  bge a5, t2, L23
  addi s2, a0, 29
  addi s4, a5, 57
L23:
  addi s2, t1, -1419
  or a0, a2, t0
  j L24
  addi s3, t1, 1
L24:
  sub a0, a4, a5
  bgeu t1, t1, L25
  addi t2, a1, -25
  addi a5, a2, 31
  addi t0, s3, -9
L25:
  xori t2, s4, -859
  beq s3, a1, L26
  addi a4, a0, -3
  addi a0, t0, 12
L26:
  add s3, t2, a1
  xor t2, a5, a5
  sra a5, a1, s2
  add t2, s3, a5
  sw t0, 236(gp)
  lw a3, 20(gp)
  slti a4, a5, -1177
  j L27
  addi a4, a1, 1
L27:
  or a1, a5, t0
  add t1, a3, a3
  slti a1, s2, 73
  srl s3, t2, s2
  srl a0, a2, a3
  slti t1, a3, 849
  divu a2, a2, a3
  sltu a4, a5, a3
  xor s4, a5, a1
  srl t1, t1, a1
  mulh a4, s2, a3
  or a5, t0, a0
  slt a4, a4, t2
  sra t0, a0, s4
  sw t0, 192(gp)
  bltu a0, s3, L28
L28:
  srai a3, s2, 10
  srai s3, a5, 22
  slti s2, a0, 1693
  sll a3, a5, a4
  sw t0, 72(gp)
  lw a4, 212(gp)
  lhu s2, 140(gp)
  sra s2, s2, a3
  addi t0, t2, 917
  slli a3, s2, 14
  or t1, s2, a2
  ori a1, s4, 1153
  slt t1, s3, t0
  sltu s2, a4, a5
  sltu t1, a1, a4
  j L29
  addi a2, a3, 1
L29:
  bltu a0, s3, L30
L30:
  sltu t1, a5, a5
  and a4, a2, t1
  and s3, s3, t0
  lhu a0, 46(gp)
  slli s3, s2, 17
  and a4, t2, a1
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

