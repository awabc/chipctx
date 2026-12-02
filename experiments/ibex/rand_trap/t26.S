  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1698905681
  li a1, -820760596
  li a2, 1308160973
  li a3, -405228725
  li a4, -1020115655
  li a5, -1421815186
  li t0, -545655863
  li t1, 1203540659
  li t2, 1192873585
  li s2, -817880130
  li s3, -78191194
  li s4, -442146052
  li s9, 0x40000000
  li s10, 0x1ffffc
  bltu s3, a0, L1
  addi t1, a3, -9
L1:
  divu a2, t2, t1
  xor t1, t1, t0
  sltiu s4, t2, -579
  .word 0xffffffff
  or t1, t0, a4
  slt s4, a0, a2
  sw t2, 144(gp)
  sw a2, 28(gp)
  lw a2, 144(gp)
  srli t2, a0, 7
  ebreak
  sw a4, 0(s9)
  .word 0xffffffff
  ori a3, t0, 876
  lw s2, 52(s9)
  sra t0, t2, a0
  slt t2, t1, t2
  sltu t1, s4, a2
  sll a4, t2, t1
  addi a1, a3, -404
  slti a4, s4, -1881
  bge a5, a4, L2
  addi t1, s3, 12
  addi t0, a0, -39
L2:
  and t1, a4, t1
  sw t0, 100(gp)
  lw s4, 40(gp)
  sltiu a4, a1, 1339
  lw t0, 1(s9)
  sll a0, a3, a4
  srai s4, t0, 24
  lbu a5, 91(gp)
  ori a4, a5, -1472
  lh a4, 166(gp)
  sw t0, 24(s9)
  xori t1, a2, -1853
  srai s3, s3, 18
  andi a5, a2, 1160
  j L3
  addi a5, a4, 1
L3:
  bge a1, s4, L4
L4:
  beq t1, t0, L5
L5:
  sra t2, t0, a0
  srli t0, a5, 13
  add a5, a4, s2
  mulhsu a3, s3, s3
  addi a2, a1, 1531
  sw s2, 252(gp)
  lw s2, 60(gp)
  lh s2, 68(gp)
  lw t1, 1(s9)
  sh t0, 68(gp)
  srl t0, t0, a2
  xori s3, s2, -276
  mulhsu s2, a1, t2
  sltiu a5, t0, -110
  lh a2, 3(s10)
  or a0, t2, s4
  addi s3, a0, -1932
  sw t2, 52(gp)
  lw a5, 232(gp)
  j L6
  addi a4, a4, 1
L6:
  xori t2, s2, 1124
  lh t2, 156(gp)
  sltu t2, t1, s2
  bge a1, a5, L7
L7:
  srli t2, a4, 26
  j L8
  addi a1, s4, 1
L8:
  slti s2, s2, 153
  addi a1, s4, -1611
  slti t2, t1, 1355
  bgeu a1, s4, L9
  addi a0, s3, 45
  addi a4, s4, 63
L9:
  xor t1, a3, a4
  sltu a1, t0, a5
  bge t1, t1, L10
  addi a5, a3, 18
L10:
  mulhu t0, s2, a5
  sw t2, 44(gp)
  lw s4, 32(gp)
  sltu t2, a5, s4
  add s2, a0, t1
  sltiu t0, s4, 28
  mulhu t1, a4, a3
  beq s2, t0, L11
L11:
  slti a2, a4, 1313
  sw t0, 60(gp)
  lw s3, 112(gp)
  sll t2, a1, a1
  bltu a3, s4, L12
L12:
  bge t1, t1, L13
  addi a2, s2, 56
  addi a3, t2, -5
L13:
  sltu a4, a2, a4
  lw a0, 2(s10)
  addi a0, s4, -457
  sw s4, 140(gp)
  xori a4, a5, 1994
  slli a5, a3, 2
  sw a3, 152(gp)
  lw a5, 144(gp)
  lh a2, 236(gp)
  and t0, t2, a4
  or a5, a5, a2
  srl a0, a3, a3
  slti t1, t0, -40
  remu a2, s4, t0
  sb s3, 24(gp)
  slt t2, a2, a3
  xori a2, t0, -1815
  mulhsu s4, a3, s2
  sw s4, 60(gp)
  sra t0, a3, t2
  srli t0, a2, 1
  .word 0xffffffff
  lw a0, 2(s10)
  sub a0, t1, s4
  srli s2, a3, 22
  or a3, s3, a1
  add t0, s3, a4
  bne t1, a0, L14
  addi t1, t2, 40
  addi t2, t0, -19
L14:
  ori s3, a2, 674
  beq a1, s3, L15
L15:
  or t0, a3, t2
  addi a5, s3, 632
  slli t2, a5, 27
  sw t0, 60(gp)
  c.ebreak
  sra a4, t2, t1
  sra s3, a3, a2
  beq a2, a2, L16
  addi a2, a2, -36
  addi s3, s3, -49
L16:
  and t0, t1, a3
  addi a4, a0, 1437
  j L17
  addi a0, s4, 1
L17:
  ori a3, t0, -1803
  ori t1, a1, 706
  bltu s2, a2, L18
L18:
  csrr s3, minstret
  addi a1, a5, -210
  addi a3, a4, 129
  srl a3, s4, a4
  lw t0, 2(s10)
  add a1, s2, a3
  sw a3, 84(gp)
  lw s3, 148(gp)
  sltu t0, a4, t2
  sltu a4, a1, a4
  add s2, a5, t0
  ori t0, a2, -492
  mulhsu s4, a1, s4
  mul s4, s4, t0
  j L19
  addi s2, a0, 1
L19:
  .2byte 0x0000
  blt s4, a3, L20
  addi a1, t2, -20
L20:
  bge a2, a2, L21
  addi t1, a1, -61
  addi a5, t1, -45
  addi a2, a3, -35
L21:
  sw s4, 112(gp)
  sw t0, 3(s10)
  sra a0, t2, s2
  srl t0, s2, a4
  sltiu a5, a3, -185
  mul a2, t1, a1
  beq a1, t0, L22
  addi t0, a4, -37
  addi a1, a3, -20
  addi s3, a5, -43
L22:
  lhu s3, 14(gp)
  sw s4, 196(gp)
  lw a2, 84(gp)
  sub a0, a3, t2
  sltu t2, a3, a5
  sra t1, a2, a3
  slt a0, a5, a2
  sub a0, s3, s4
  ori t0, a4, 1805
  sra s4, s3, s3
  sltiu a5, t2, 480
  slt s2, s3, a1
  srl a0, a1, s4
  sll t2, a5, a2
  sltiu a3, t2, 1379
  lh s2, 114(gp)
  rem s3, a3, a1
  sll a1, a5, a5
  srai s2, t2, 23
  sw t1, 96(gp)
  lw s3, 60(gp)
  mulhsu t0, t1, s3
  slt t2, s4, s3
  andi s3, a4, -19
  sw a5, 212(gp)
  lw a3, 232(gp)
  slli a1, s4, 19
  bge a2, s2, L23
  addi a3, a2, -2
L23:
  sub a4, a5, s2
  slt s3, a2, t0
  sltiu t2, a1, -1432
  srl a1, s2, a0
  or t2, s4, a0
  sll a3, a2, t0
  slti t2, a3, 82
  srl s4, a0, s2
  bltu t2, t2, L24
  addi t1, s4, -59
  addi s4, a0, -29
  addi s2, t1, 59
L24:
  lh s4, 156(gp)
  or s3, a4, a1
  addi s2, a3, -1999
  sll a4, t0, a0
  srli s3, t0, 2
  lh a1, 142(gp)
  xori t0, a2, 882
  xori a4, a2, -1711
  lbu a0, 122(gp)
  sw a3, 160(gp)
  sub a4, a2, t1
  srl s3, s3, s2
  sltiu s4, a4, -2023
  sll a5, s2, a4
  beq t0, a4, L25
  addi s2, s3, -24
  addi a1, s2, -19
  addi a2, a5, 0
L25:
  sltu a5, a0, t0
  ori a3, t0, 1412
  beq t0, a1, L26
  addi a0, t1, 49
  addi a4, s4, -50
  addi a4, s2, 55
L26:
  remu s3, a3, a3
  slti a2, t0, 467
  lbu t1, 89(gp)
  j L27
  addi a5, a2, 1
L27:
  sll s2, s2, t2
  lw s3, 0(s9)
  ecall
  addi s3, a1, 754
  add a1, a2, s4
  ebreak
  sw t0, 0(s9)
  sh t2, 3(s10)
  sltu t0, t1, a0
  sw t0, 176(gp)
  ecall
  slli s4, s2, 29
  xori a4, t2, 494
  ebreak
  srl s4, t2, t1
  csrr s3, minstret
  xor a2, a0, t1
  lh t1, 76(gp)
  andi a4, t0, -1079
  xor t0, a4, s3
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

