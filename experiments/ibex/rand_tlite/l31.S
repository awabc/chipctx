  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 784960394
  li a1, -638746731
  li a2, 781901042
  li a3, -1945244044
  li a4, -1613806366
  li a5, -1118479153
  li t0, 486636910
  li t1, -1513746844
  li t2, -1950736383
  li s2, -1180614175
  li s3, 714782848
  li s4, -825197412
  li s9, 0x40000000
  li s10, 0x1ffffc
  csrr a4, 0x5c0
  sltu a5, a4, s3
  sra a2, s4, a1
  sw t0, 12(gp)
  lw a3, 132(gp)
  sw a3, 48(gp)
  lw s3, 48(gp)
  srl s2, t0, t0
  ori a1, a5, -1142
  lhu a3, 104(gp)
  .word 0xffffffff
  j L1
  addi s3, a0, 1
L1:
  or a5, s3, s4
  sub s3, s3, s3
  sltu a0, a1, t0
  sw t1, 204(gp)
  lw t0, 96(gp)
  sltu a5, t1, s2
  addi t1, s4, -929
  srl a1, t0, a0
  lhu a5, 80(gp)
  and s3, a3, a2
  blt t2, a0, L2
  addi a0, a5, 8
  addi t0, a2, 42
  addi t1, a4, 39
L2:
  sh a1, 206(gp)
  c.ebreak
  and t2, t2, t0
  sw s4, 224(gp)
  lw a3, 72(gp)
  slt t1, a1, s2
  addi a2, s2, 467
  .2byte 0x0000
  blt t0, s4, L3
  addi t2, t1, 19
  addi s4, a3, -4
  addi t1, s3, 19
L3:
  sltu a0, a2, a3
  sw a2, 152(gp)
  lw t2, 56(gp)
  or t0, a0, a5
  j L4
  addi t2, t2, 1
L4:
  sb a3, 93(gp)
  and s3, a5, a2
  slt s3, a1, a5
  andi a4, t2, -805
  andi a2, s2, -1711
  ecall
  ebreak
  sub a3, a3, a0
  lh t1, 154(gp)
  add a2, a4, a0
  sltu t0, a2, a0
  sb t1, 198(gp)
  mul t0, a5, a0
  srli a2, s4, 27
  add s3, a3, a0
  sll t0, a1, a4
  ori t2, a4, 13
  sra a3, t2, a5
  bltu s3, s2, L5
  addi s2, a0, 21
L5:
  addi s4, s2, 1010
  slti a1, t0, -790
  andi t2, a3, -1806
  or t1, a3, s3
  slli s4, a3, 19
  slti t1, a0, 1106
  sltu a0, a0, s2
  and t2, t0, a3
  slt a2, a1, t1
  bltu a3, t2, L6
L6:
  lh s2, 236(gp)
  sw t0, 232(gp)
  andi a0, t2, -1340
  sll a5, s4, s2
  lh a0, 52(gp)
  add a3, a0, a4
  sll s4, a5, t1
  xori a0, t2, -1554
  and a2, a0, a5
  xor t2, a0, t1
  sltu t1, s4, s4
  beq t1, s2, L7
  addi a1, s2, 46
L7:
  mulhu a5, t2, t0
  slt s4, s4, s2
  addi a2, a3, 1033
  sub a2, s2, a4
  and s3, a3, t2
  sub t0, a1, s2
  or s2, a2, t1
  slli t2, s4, 30
  sub a2, a4, t1
  addi a5, a2, -1286
  blt s3, t2, L8
  addi s4, a0, 39
  addi s4, a1, -8
L8:
  sltu s2, t1, a1
  j L9
  addi t1, a0, 1
L9:
  andi t2, a5, -929
  ori a4, a0, 618
  sw a1, 108(gp)
  lw a4, 4(gp)
  bltu t0, s4, L10
  addi s3, a1, -35
  addi t0, s3, -37
  addi s2, a5, -48
L10:
  sll s3, t2, t0
  mulh a2, s4, a1
  sra t0, a5, a3
  sw t2, 164(gp)
  lw t2, 56(gp)
  sw s4, 16(gp)
  .word 0xffffffff
  sb a1, 216(gp)
  lb a4, 19(gp)
  ori a3, a3, 757
  bgeu s4, t0, L11
  addi t0, s2, -37
L11:
  lh t0, 56(gp)
  mulhu s3, t1, a5
  mulh a2, s3, t1
  sub t1, a1, a5
  .word 0xffffffff
  mul s2, a3, t2
  sltiu a0, a3, 1869
  ori a3, t0, 402
  and t0, t0, a0
  j L12
  addi a3, a0, 1
L12:
  and a2, a3, a5
  add a4, a5, t0
  sltu a0, a3, t1
  xori t0, a2, 1586
  sltu s4, s4, t1
  and a0, s2, a1
  xor t2, a3, a3
  srl a3, t2, t0
  .2byte 0x0000
  sltu a3, s2, s3
  slt t2, s3, a0
  lbu a5, 100(gp)
  csrr a4, minstret
  srl a1, s3, a0
  bltu s3, a4, L13
  addi t0, a0, -44
L13:
  bne a2, s2, L14
  addi s3, a3, 3
L14:
  xori t0, s2, 821
  bltu t0, a0, L15
  addi s3, s3, -35
L15:
  slti t0, s4, 1950
  mulhu a1, a3, a5
  sltu t0, a2, a0
  lbu s2, 83(gp)
  j L16
  addi a4, a5, 1
L16:
  bne a2, s4, L17
  addi t2, a5, -23
L17:
  bgeu a2, t0, L18
L18:
  mulhu a1, t0, t1
  bge t0, a1, L19
L19:
  sw a1, 92(gp)
  lw t2, 28(gp)
  mulh a0, a3, a0
  slt s4, s4, t2
  xori a2, a5, 2041
  or a1, a3, t0
  sb a4, 128(gp)
  andi a4, t2, 721
  addi s3, a5, 1627
  sll t0, a0, t2
  addi s2, t0, -413
  slti t2, a1, -170
  mulhu t0, s4, a0
  slli a3, s3, 22
  sw a1, 28(gp)
  lw t1, 252(gp)
  sw t0, 128(gp)
  lw t1, 204(gp)
  mulhsu a1, a2, a2
  sra a5, t1, t2
  or s2, a4, t0
  or s3, t0, a4
  csrr t2, minstret
  sub t1, a3, a1
  slt a2, a0, s2
  divu a5, a1, t2
  bltu a1, a0, L20
  addi t2, t2, 1
  addi a1, s4, 27
  addi a4, a5, -49
L20:
  slti s4, a1, 411
  divu a1, a3, a0
  sltu a3, t0, a1
  slli a3, t2, 8
  slt s2, a4, s2
  srl a2, t0, a0
  j L21
  addi t1, s4, 1
L21:
  sw a3, 180(gp)
  csrr s3, 0x5c0
  sb a2, 182(gp)
  sra t1, a4, s2
  and a4, a0, t2
  add t1, a2, a0
  andi a0, t2, 707
  srl s3, a3, t0
  sub t1, t2, a5
  sub a3, a2, s4
  sltiu t1, a5, 997
  add t0, t2, s3
  sll a1, a4, a0
  sltiu s3, s3, 1113
  andi t0, s4, 1288
  lhu a0, 2(gp)
  sltiu t1, a3, 1938
  sltiu a2, a4, 1769
  j L22
  addi s3, t1, 1
L22:
  sll a4, a2, a2
  srl a2, s4, a2
  sltiu t0, a1, -1222
  lb a3, 50(gp)
  bge t0, a5, L23
  addi a5, s3, 38
  addi a4, t2, -37
L23:
  ecall
  bgeu s4, s4, L24
L24:
  slti a3, a4, -993
  mulhu a5, a0, s2
  sll s4, a4, s4
  slt a3, a0, s4
  sra s3, a4, a1
  csrr a2, minstret
  csrrw s3, mscratch, a5
  sub a1, s3, a5
  csrr a3, 0x5c0
  ori a1, t1, 844
  bge s2, a2, L25
  addi s2, a1, -44
  addi a2, s4, -1
L25:
  and a0, a0, s2
  lh t2, 184(gp)
  slti s3, s4, 1166
  andi t0, s3, -620
  sll s4, a5, a3
  blt a3, a3, L26
  addi a3, a0, -28
L26:
  add t0, t0, a0
  xor s2, t0, a0
  add t2, t2, s2
  sltiu s2, s4, 1434
  ecall
  ebreak
  sw t1, 0(gp)
  lw a3, 228(gp)
  csrr t0, 0x5c0
  .word 0xffffffff
  csrr a4, minstret
  sltu t0, a3, s2
  lh s2, 78(gp)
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

