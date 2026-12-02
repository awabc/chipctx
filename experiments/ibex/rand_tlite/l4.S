  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 304366703
  li a1, 1312661334
  li a2, -1324919881
  li a3, -1493712478
  li a4, 1055541310
  li a5, -858591195
  li t0, 1314420220
  li t1, -399722043
  li t2, -1520925184
  li s2, 1811526921
  li s3, -362793783
  li s4, 975789063
  li s9, 0x40000000
  li s10, 0x1ffffc
  bne s3, s4, L1
L1:
  sra a1, a4, a1
  sra s4, s3, a1
  xor s4, a4, s4
  sw s3, 132(gp)
  sltiu t0, t0, -912
  ecall
  ebreak
  mulhsu t1, a4, t1
  j L2
  addi t0, t1, 1
L2:
  sub s3, t2, s4
  .word 0xffffffff
  ori s2, a3, 1666
  sra s3, s4, a3
  j L3
  addi s4, s2, 1
L3:
  sra a0, s4, s3
  sub a0, t2, s2
  bne t2, a4, L4
  addi s2, s4, 63
  addi a0, a0, 56
  addi t2, a4, 39
L4:
  sw t0, 212(gp)
  or a4, a3, s4
  ori s3, a2, 1874
  sra s2, a2, a1
  andi s2, s2, 1370
  sra t2, t2, s2
  blt a1, s3, L5
  addi a2, s3, -35
  addi a4, t0, 55
  addi a1, a2, 30
L5:
  .2byte 0x0000
  srli a3, t2, 26
  or a2, s2, a4
  andi s2, a0, 889
  sw t2, 212(gp)
  sltiu s2, t1, 335
  srli s2, a5, 21
  sub a4, a1, s4
  sll a1, s3, a5
  ori a4, a5, 1280
  bgeu a2, s3, L6
  addi a5, a0, 27
L6:
  sll a5, a4, t2
  sra a4, t2, s4
  andi s2, t1, -753
  csrr s4, 0x5c0
  xor a3, t2, s3
  lb t2, 15(gp)
  sll s4, a0, t0
  lb a4, 143(gp)
  sll t1, a4, a0
  lb t1, 246(gp)
  srli a0, t2, 31
  srl s4, a0, s2
  sltiu t2, t1, 126
  j L7
  addi t2, a2, 1
L7:
  bge a0, a4, L8
L8:
  slli a2, a0, 27
  mulhu t2, t1, t0
  xor t2, a5, t2
  sub a0, a3, a2
  blt t1, t1, L9
  addi a2, a2, -46
L9:
  add a5, a2, s2
  add a1, s3, s2
  srai a2, a3, 26
  xor a0, a3, a3
  sltu s2, a0, s3
  bgeu a1, s4, L10
  addi a5, t2, 28
  addi t0, t1, 50
  addi s4, a0, 29
L10:
  slti a5, t0, -1715
  sw a2, 0(gp)
  srli t0, a4, 15
  or t0, t1, t2
  and s2, a3, a3
  add a0, a5, a0
  ori s3, t1, -957
  sub s2, s2, s3
  addi a5, t0, -2006
  mulhu a2, t1, t0
  ecall
  ebreak
  j L11
  addi t1, a2, 1
L11:
  slli a2, a2, 3
  slt t0, a1, s4
  xori t1, s4, 471
  sltu a5, s4, t0
  slt t2, s3, s4
  srai a4, s4, 2
  xori s4, s3, 2042
  sb s3, 163(gp)
  j L12
  addi a3, a0, 1
L12:
  bltu a3, s2, L13
L13:
  xor t2, a5, t1
  blt s3, t2, L14
  addi a5, a4, 32
  addi a1, t1, -30
L14:
  sltiu a1, a3, 1357
  j L15
  addi t1, a5, 1
L15:
  sra a0, s2, a0
  and t1, t0, a4
  slt t2, t2, t0
  ori s4, t0, 838
  sw a3, 68(gp)
  sltiu t1, a1, -1426
  sub s4, a5, a5
  .word 0xffffffff
  ori a0, s4, -950
  ori a3, a4, -241
  srli s2, s3, 18
  sub a4, t2, a4
  or t1, s2, s3
  sll s2, t2, a4
  ori t0, a0, -1310
  mulhsu t0, t0, a1
  or a1, t2, a0
  xori a1, s3, -1049
  xor t0, t0, a4
  sub s3, a4, a1
  sh a1, 90(gp)
  ecall
  srai a0, a5, 13
  xor a5, a5, a2
  xor a4, a2, s3
  sll t1, s2, t2
  sw a0, 248(gp)
  lw t1, 92(gp)
  addi a2, a1, -1462
  sra a1, a4, s3
  lb a1, 194(gp)
  sub s3, s4, a4
  blt a1, a2, L16
L16:
  srli a4, a5, 27
  j L17
  addi s3, s3, 1
L17:
  sll s3, a3, a0
  and a0, a1, t1
  .word 0xffffffff
  sll a4, t2, t2
  j L18
  addi s2, a3, 1
L18:
  sltu a2, a3, a2
  slt a2, t1, t0
  add a5, t0, s3
  sll s4, a0, t0
  srai a1, t0, 25
  and s2, t2, s4
  xor a5, t2, a0
  sw s4, 4(gp)
  lw t0, 64(gp)
  or a2, s3, a1
  ebreak
  csrrw t2, mscratch, a5
  lb a2, 88(gp)
  sw t0, 92(gp)
  slti a4, a2, 1005
  j L19
  addi a2, t1, 1
L19:
  csrr a2, 0x5c0
  or a5, a4, s3
  or s3, a0, a4
  ecall
  ebreak
  sw s2, 224(gp)
  c.ebreak
  sub t2, s2, s4
  sh t2, 42(gp)
  sw s4, 4(gp)
  sw t2, 228(gp)
  lw a4, 180(gp)
  slti a1, a1, 397
  add t0, a2, t2
  csrr a4, minstret
  srli t1, s3, 5
  add a4, t2, a0
  sub s3, a0, s4
  sra t0, s3, s4
  remu a2, a2, s2
  sw t0, 144(gp)
  lw a4, 152(gp)
  blt t1, t2, L20
  addi s2, a0, -8
  addi a3, s2, 24
L20:
  bne t0, s4, L21
L21:
  or s3, s4, t0
  sra s3, a0, a4
  csrr a1, 0x5c0
  csrr t0, minstret
  rem a2, a3, s4
  lhu a5, 180(gp)
  srl a2, t2, a4
  add a5, a4, t1
  and a5, t2, a1
  sltu t0, a5, s4
  ori a1, a5, -225
  csrr s4, minstret
  or s4, a3, a1
  sw s4, 44(gp)
  lw a4, 132(gp)
  sw a0, 176(gp)
  lw t1, 36(gp)
  add s4, s3, a3
  sw a1, 12(gp)
  sw a4, 152(gp)
  lw t2, 76(gp)
  ebreak
  bgeu t0, t2, L22
  addi t2, a3, 13
  addi a0, a1, 22
  addi a4, a3, -14
L22:
  sw a2, 132(gp)
  lw a0, 104(gp)
  mulh s3, t2, a1
  addi t0, a3, 1085
  sra t0, s4, a2
  addi a0, s2, -1585
  lbu t0, 139(gp)
  bne a1, a0, L23
  addi s3, s4, 3
L23:
  bltu t0, t0, L24
L24:
  andi a4, a2, 99
  sll a2, a1, t1
  csrr s3, minstret
  slt a0, a4, t2
  srai s2, a3, 30
  lh a2, 4(gp)
  sra t0, t2, a1
  j L25
  addi t2, a4, 1
L25:
  bltu a2, s2, L26
L26:
  bne a5, a3, L27
  addi t0, a5, 13
  addi a4, t0, -39
L27:
  beq a4, a1, L28
  addi s3, a3, 13
  addi a2, a5, -6
L28:
  sw a0, 136(gp)
  remu s4, a2, s2
  add a3, t0, s2
  sw s2, 24(gp)
  sra s3, a5, a3
  sh a0, 26(gp)
  srl s4, a0, a3
  slt a5, s2, s2
  blt t2, a0, L29
  addi s2, t2, -38
  addi a1, t1, 13
L29:
  remu t2, t1, t1
  csrr t2, 0x5c0
  sw t2, 64(gp)
  lw s2, 212(gp)
  mulhu s3, a4, a0
  mulh s2, a0, s2
  srli a1, a2, 12
  bgeu a3, a1, L30
L30:
  div t2, a4, a0
  or a0, s2, s4
  srli t1, a1, 3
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

