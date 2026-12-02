  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 325020165
  li a1, -980682647
  li a2, -185185135
  li a3, -1207159217
  li a4, -1155036212
  li a5, 1025671438
  li t0, 1021202400
  li t1, -2009107873
  li t2, -1234872758
  li s2, -984632375
  li s3, -1446592688
  li s4, -274324838
  li s9, 0x40000000
  li s10, 0x1ffffc
  sltu a3, s2, t0
  ebreak
  sw t2, 0(s9)
  sw a1, 252(gp)
  lw a1, 196(gp)
  bltu a0, a2, L1
  addi a4, t2, -1
  addi s4, t0, 12
L1:
  sub a3, t2, t2
  slt a4, a3, t0
  j L2
  addi a0, a1, 1
L2:
  bne t1, s4, L3
  addi a5, a3, -51
L3:
  slti a3, t2, 1533
  rem t0, s3, a2
  slli t0, a2, 16
  srai a1, s2, 28
  csrr a1, 0x5c0
  andi a2, a4, -672
  slti a0, a1, 1110
  beq t1, a5, L4
  addi t0, a2, -6
L4:
  mulh a4, s3, a5
  mul a5, t0, a2
  sra t0, s4, a4
  slt s2, a0, a1
  .2byte 0x0000
  csrr s3, 0x5c0
  and s3, a0, a3
  sub s4, a4, a3
  .2byte 0x0000
  slti a0, t2, 1156
  srli a2, a4, 4
  j L5
  addi a2, s4, 1
L5:
  mulhsu s4, t2, a5
  csrr s4, 0x5c0
  sltiu s2, t0, 726
  xori t0, t0, -165
  srai s4, a1, 14
  lh a1, 208(gp)
  or a1, t1, t2
  sra a0, t1, t2
  slt t0, s3, t0
  sll a4, s4, s2
  srai a4, a0, 15
  lbu s3, 14(gp)
  xori t0, a2, 580
  andi a0, s3, 305
  bgeu a5, s4, L6
  addi a1, t0, 40
  addi a5, t2, 39
  addi a2, t2, 12
L6:
  blt t0, s2, L7
  addi s4, a4, 51
L7:
  sra a5, a4, s4
  lw a0, 0(s9)
  ecall
  csrr a0, 0x5c0
  and a4, a0, t1
  sb t2, 107(gp)
  sw a1, 132(gp)
  or s3, t0, s3
  sra a5, a5, s3
  srai t1, s2, 18
  sub a3, a0, a4
  lhu t2, 188(gp)
  add a4, a0, s3
  bltu a1, a5, L8
  addi t1, a5, -34
  addi s3, t0, 28
L8:
  sltiu s3, a2, -1610
  sub a2, a4, s3
  srl t1, a0, a1
  slli t0, t1, 3
  div t0, s4, t1
  remu s3, t1, t0
  slt a4, s4, a5
  srl s4, a3, a2
  xor a1, s4, s2
  blt a5, t0, L9
  addi a2, s2, 50
  addi a3, t2, 14
L9:
  xori a2, a5, -829
  j L10
  addi s2, a4, 1
L10:
  add a3, a3, a0
  sltu t0, a5, a2
  sw a5, 108(gp)
  lw t0, 136(gp)
  sw t2, 80(gp)
  lw s2, 120(gp)
  bne t1, t1, L11
L11:
  andi a3, a3, 1826
  divu a1, a5, s3
  andi t2, a0, -1116
  slt s3, a3, a4
  sw s4, 104(gp)
  lw a0, 36(gp)
  bge s3, s3, L12
  addi a5, t1, -51
  addi t1, t0, 48
L12:
  lh t0, 120(gp)
  j L13
  addi t0, a4, 1
L13:
  addi t1, s3, 1004
  lb a5, 200(gp)
  sb a4, 244(gp)
  bgeu t2, a0, L14
  addi a5, t0, 3
  addi a1, a0, 36
  addi t1, a1, 39
L14:
  rem t1, t0, a4
  sltu a2, t2, a0
  sub a2, a5, a1
  mul t0, t1, a4
  or a1, a5, a1
  ecall
  bgeu a2, a1, L15
  addi a2, a3, 27
L15:
  ori t2, a4, -595
  srli t0, a5, 14
  ori t0, s2, 931
  mulhsu t2, a0, a2
  sw a4, 64(gp)
  xor s3, s4, a4
  xor s4, s3, s2
  .word 0xffffffff
  lw s3, 2(s10)
  csrr a2, minstret
  sll s3, s2, a1
  srl a4, t2, t2
  sub a4, a0, a0
  ori a0, s3, 602
  xori a3, a0, -742
  lh t1, 88(gp)
  lh a2, 62(gp)
  srli a0, a3, 10
  xor a4, s4, t1
  remu s2, a4, t2
  slt t2, a4, a4
  j L16
  addi t2, a3, 1
L16:
  blt t0, a2, L17
  addi t1, a5, 8
L17:
  mulh s3, t2, a5
  slt t0, a2, a3
  j L18
  addi t1, t2, 1
L18:
  divu s2, t1, a0
  csrr s4, 0x5c0
  sub a4, a4, a0
  bge a0, t0, L19
  addi a5, a1, 27
  addi s3, a1, -17
  addi s2, t1, -27
L19:
  sra s2, a4, a0
  ori a4, a2, -1373
  addi a3, a1, -1569
  xor a4, a3, a5
  sltiu s2, t2, -1301
  sltu s3, a2, a1
  andi a3, a0, -1732
  andi s3, s3, -867
  divu a4, t0, s2
  slli a2, a0, 4
  csrr t2, minstret
  srl a0, t0, t1
  xor a1, t2, s4
  srl a0, t1, t0
  andi s4, s4, -974
  slti s2, a5, -1869
  srli s4, a5, 9
  div s3, s4, s4
  sw s4, 72(gp)
  lw s2, 176(gp)
  sw s3, 60(gp)
  sw s4, 228(gp)
  bltu a0, a2, L20
  addi a5, s3, -21
  addi t2, s2, -32
L20:
  sw s4, 100(gp)
  xor s3, s4, a0
  sw a3, 180(gp)
  lw s2, 252(gp)
  and t1, a3, a4
  j L21
  addi s4, a1, 1
L21:
  remu s2, t1, t2
  div a0, t1, s3
  .word 0xffffffff
  lw a0, 2(s10)
  div t1, t1, s3
  divu a5, s3, a4
  sw a1, 8(s9)
  bltu a0, s3, L22
L22:
  bgeu t0, a5, L23
L23:
  sltiu a4, s2, -1658
  sw a2, 24(s9)
  sub s3, a2, s3
  sw s3, 152(gp)
  mulh s2, a4, s4
  ebreak
  sll a0, a2, t0
  slt s2, a4, s2
  sll t1, a4, a4
  xor s2, s3, t2
  slti a5, s2, 1367
  .word 0xffffffff
  lw a1, 2(s10)
  xor a3, a0, a0
  xor t1, s4, s3
  sltu a0, a3, a3
  xor a2, t2, a0
  lbu a0, 141(gp)
  bne t2, t2, L24
  addi a1, a5, 28
L24:
  slt a5, a4, t2
  sltu a2, a1, s4
  and t2, t0, a5
  lh a1, 248(gp)
  sub s2, a4, t0
  lbu a3, 87(gp)
  csrrw a2, mscratch, t0
  or a3, s4, a2
  slli t2, t1, 10
  slti a3, a3, -382
  sh a2, 3(s10)
  addi s4, a3, -1270
  ori a4, a5, 269
  csrr t1, 0x5c0
  sw t0, 176(gp)
  and t2, t0, a4
  blt t0, a2, L25
  addi a1, a1, -64
  addi s4, a4, 0
L25:
  or t2, t2, t2
  lb a4, 125(gp)
  lhu t0, 206(gp)
  addi s3, t2, -580
  j L26
  addi t0, s2, 1
L26:
  addi a0, a0, -169
  sh a0, 14(gp)
  lw a3, 60(s9)
  beq s3, a4, L27
  addi a0, a0, -1
  addi s2, a5, 11
L27:
  sra t0, a5, s4
  bgeu a0, a4, L28
  addi s2, a4, 30
  addi s2, t2, -45
  addi a5, a3, 27
L28:
  sh s3, 34(gp)
  sra a5, a3, t2
  .word 0xffffffff
  lw s2, 2(s10)
  and s2, s2, a4
  .word 0xffffffff
  remu s3, a3, t1
  sltu t0, a5, a2
  add t1, s2, a1
  bgeu t0, s3, L29
  addi a3, a3, -12
L29:
  sw a2, 52(s9)
  xor a3, t2, a5
  lhu s3, 134(gp)
  j L30
  addi a2, a2, 1
L30:
  mulhsu t0, a4, t1
  sll s2, s2, t0
  mulhu s3, a2, t0
  srl a0, t0, s2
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

