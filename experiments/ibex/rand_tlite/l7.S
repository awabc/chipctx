  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1915784895
  li a1, -1107251907
  li a2, 1670170958
  li a3, 852313208
  li a4, -1621494655
  li a5, 1334711729
  li t0, 1995316300
  li t1, -938855034
  li t2, 669837388
  li s2, -1229778985
  li s3, 1437630040
  li s4, -1579164834
  li s9, 0x40000000
  li s10, 0x1ffffc
  csrr a0, minstret
  c.ebreak
  ecall
  add a0, a2, a4
  and a2, s2, a0
  slti a2, t1, 1399
  xor a0, t2, s4
  c.ebreak
  bgeu t1, t2, L1
L1:
  and t2, s3, a2
  j L2
  addi a2, s3, 1
L2:
  slt s4, a2, a0
  csrrw a4, mscratch, a3
  divu a3, t0, s3
  addi s3, t0, 1188
  sltu a0, t2, a4
  sub a5, s4, t2
  rem t0, s4, t0
  sltiu a1, a0, 1179
  sra s4, t2, a4
  bltu a5, t0, L3
  addi a1, s4, -7
  addi t0, a1, -53
  addi t0, a5, 18
L3:
  sw a4, 32(gp)
  lw t2, 72(gp)
  add t2, a4, t0
  csrr a5, minstret
  sll a2, t0, s2
  sw a4, 232(gp)
  lw a4, 248(gp)
  sltiu s4, t0, 1460
  lh t1, 20(gp)
  andi a3, s2, 1703
  and a5, a0, t2
  sw s4, 192(gp)
  lw t2, 140(gp)
  blt s3, a5, L4
  addi t0, t0, 47
  addi a3, a3, -5
L4:
  ebreak
  ecall
  ebreak
  bge t2, a5, L5
  addi s4, a0, 24
  addi t1, s3, -9
  addi s4, a0, -12
L5:
  add a5, a0, a4
  xori a0, a4, -1778
  srl a0, a1, t2
  sw t1, 180(gp)
  sra t1, t1, a2
  and a5, t0, a5
  .2byte 0x0000
  xor a2, a0, s3
  lh s2, 208(gp)
  ori a4, a4, -720
  srli a2, t1, 12
  sltu t0, t1, a4
  remu s4, t1, t1
  xor s2, s3, t0
  sw t0, 228(gp)
  lw a1, 240(gp)
  add a2, a3, a5
  lb t2, 242(gp)
  sub s2, a5, a2
  ori a4, a5, 994
  slli s4, a5, 24
  slt a1, t0, s4
  lb t0, 189(gp)
  xor a5, s3, t1
  bne s3, t2, L6
  addi a4, s3, -10
L6:
  beq t1, t2, L7
L7:
  and a5, a3, a5
  add s3, a1, a0
  remu a0, s2, a4
  slt a3, a0, a4
  sll s3, t1, a3
  sh t0, 30(gp)
  sw a2, 180(gp)
  .word 0xffffffff
  csrr a1, minstret
  ebreak
  divu s3, a0, t0
  add a2, a2, s4
  sub a2, a2, t0
  sw s3, 156(gp)
  andi s2, t2, 1432
  addi a2, s3, 762
  bne t0, s4, L8
L8:
  bgeu s4, t2, L9
  addi s4, a4, -37
  addi t2, a1, -52
L9:
  xor t0, a2, t1
  ori s3, a3, 1390
  bgeu t0, a1, L10
L10:
  csrrw t2, mscratch, a5
  ecall
  ebreak
  sra a1, a5, a5
  sw a2, 156(gp)
  lw a2, 132(gp)
  xori a3, a1, 183
  sb s4, 71(gp)
  xor a3, t0, t1
  csrr s2, 0x5c0
  xori t0, s4, 48
  c.ebreak
  sw s4, 44(gp)
  lw s4, 108(gp)
  lhu a4, 154(gp)
  xor a0, a0, s3
  j L11
  addi s3, t1, 1
L11:
  slt s4, a3, s3
  slli a5, a3, 25
  or a2, s2, s4
  xori a2, s2, 375
  csrrw a0, mscratch, s2
  mulhu a3, t0, t2
  sra t0, t2, s4
  slti a2, a0, -1278
  sw s4, 32(gp)
  add a5, a5, a1
  lh s4, 88(gp)
  sh a2, 158(gp)
  sra t2, a2, s3
  srl t2, s2, t2
  slti a4, t2, 305
  mulh s3, t2, s4
  beq a1, a3, L12
  addi a0, t2, 5
L12:
  srl a2, a4, s4
  sltu s3, a2, a5
  mul a4, s3, s3
  ori a3, a3, 322
  srl a4, t1, s4
  slt s3, t1, a3
  bltu s4, a0, L13
L13:
  slt a0, s2, a4
  or t0, t0, t0
  slt t2, a1, a5
  add a0, t2, s3
  bltu t2, t0, L14
  addi t1, t2, 34
  addi t0, s4, -40
L14:
  andi a2, a4, -253
  xor t2, t0, s4
  srl a0, a4, s3
  ecall
  ebreak
  mulh t2, s3, a2
  ecall
  c.ebreak
  slt t1, s3, s4
  blt t2, a1, L15
  addi a4, s3, -27
L15:
  srl a2, a1, t1
  and a3, a1, a3
  bge a2, s2, L16
L16:
  andi s3, a2, 1142
  .word 0xffffffff
  sra a0, t1, s4
  srai a3, a5, 3
  sw a3, 228(gp)
  lw a3, 60(gp)
  mul a0, a3, s3
  sll t0, a3, t0
  slt s4, t2, t2
  sll a1, a0, a5
  srl s3, a2, a3
  ebreak
  xori t2, a5, -194
  srai a3, a5, 20
  remu s2, a4, s4
  xori a2, s2, 415
  beq t0, a1, L17
L17:
  mul t1, a3, a4
  add a0, s2, a5
  sw a0, 212(gp)
  c.ebreak
  or s4, t1, a0
  ori s4, t1, 267
  add a2, s2, a5
  bge t2, a2, L18
L18:
  and a3, a3, a2
  xor a5, a1, a1
  or a4, a0, t0
  sll a4, s4, a2
  j L19
  addi a2, s3, 1
L19:
  .word 0xffffffff
  csrr s4, minstret
  sw t0, 72(gp)
  slli a5, a0, 5
  add s2, a4, a4
  andi a2, s2, 1437
  sh s3, 124(gp)
  remu s3, a1, a1
  andi a3, s3, -270
  sub s4, a0, a4
  slt a0, t1, a1
  or s4, t1, a5
  slli a4, t0, 28
  xori a2, s3, -256
  mulhu t1, a1, s4
  div s3, a4, a1
  or a3, s4, a3
  lh s2, 210(gp)
  sll a3, s2, t0
  sll a0, s3, a2
  lbu a3, 71(gp)
  srl t2, t2, t2
  j L20
  addi a2, a4, 1
L20:
  and t2, t1, t0
  srl t1, a5, a5
  sw t2, 36(gp)
  xori a0, a5, -1588
  ori t2, t0, 1586
  sw t0, 180(gp)
  lw s3, 68(gp)
  sltu a4, a3, t1
  lh a4, 10(gp)
  xor t1, s4, a4
  sw s2, 12(gp)
  xor a2, a3, a5
  ecall
  ebreak
  andi s3, a4, -1987
  sub a3, s2, t2
  or s3, t2, s4
  bge a0, s4, L21
L21:
  addi t2, a5, -1590
  and a1, a5, a2
  ebreak
  or s3, s4, t2
  sw a1, 80(gp)
  add a4, t1, a0
  .word 0xffffffff
  csrr t1, minstret
  or s3, s4, t2
  sw a4, 136(gp)
  lw t1, 48(gp)
  bltu a4, a2, L22
L22:
  sub t0, t0, a0
  xor t1, s3, a3
  and t0, s2, t2
  sw s2, 104(gp)
  lw s4, 248(gp)
  mul a1, a1, t2
  ori s3, t0, -1841
  bne a5, a2, L23
  addi a4, t1, 44
  addi s2, a3, -59
L23:
  bne t1, a5, L24
  addi a1, a5, -28
  addi s3, s2, 63
  addi t0, t0, 11
L24:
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

