  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1340640786
  li a1, 1459791599
  li a2, -1503743512
  li a3, 1663524410
  li a4, 1751166233
  li a5, -797372150
  li t0, 639664400
  li t1, 579134683
  li t2, 851446900
  li s2, -2069698609
  li s3, -334709796
  li s4, -296583152
  li s9, 0x40000000
  li s10, 0x1ffffc
  sw t1, 32(gp)
  lw s2, 60(gp)
  j L1
  addi a3, a2, 1
L1:
  sltiu s4, t2, 1441
  sltu a2, s4, a2
  sw a0, 24(gp)
  lw s3, 28(gp)
  beq s3, t2, L2
  addi s4, a4, -59
  addi a1, a5, 35
  addi s4, t2, 14
L2:
  slt t1, t2, t0
  rem s4, a5, t2
  sltu s3, a0, a0
  ecall
  and a1, t0, s2
  sh a4, 96(gp)
  slt s2, t1, a5
  bge s3, s3, L3
  addi a0, a1, 46
  addi a4, s4, 55
  addi s3, a0, 43
L3:
  slt a4, a2, s3
  ecall
  sltu a0, s2, a0
  sltu s2, a4, s3
  bltu t0, s3, L4
  addi t2, s2, 3
  addi a2, s4, 49
  addi a2, t0, 36
L4:
  slt a5, t0, a0
  mulhu a1, a4, s4
  sw a2, 44(gp)
  lw s2, 196(gp)
  sltiu s3, s3, 1253
  srl s4, t1, a5
  mulh a4, t1, a2
  j L5
  addi a2, a5, 1
L5:
  sra a4, a3, t2
  sll t0, a0, s2
  .word 0xffffffff
  sw a2, 24(gp)
  .word 0xffffffff
  xor s2, a1, a3
  ebreak
  addi s4, a0, -974
  add t0, a1, a4
  addi a1, a1, -1929
  sltiu t0, a3, -534
  addi t0, a3, 744
  and t2, a2, s2
  csrr a2, 0x5c0
  sw t1, 216(gp)
  lw a5, 148(gp)
  srli s4, a5, 24
  and a4, s2, a1
  sltu t0, t2, a3
  sw a0, 148(gp)
  lw s3, 228(gp)
  bne t1, t2, L6
L6:
  sub s4, a2, a3
  add t2, s4, a3
  sra s4, a2, s2
  add t2, a5, a4
  slti t2, s3, 1833
  j L7
  addi a1, a4, 1
L7:
  andi a2, t0, 1519
  sub s2, a3, a4
  add a2, t1, a1
  and a0, s4, a3
  addi a1, t2, 753
  ori s3, s2, 1133
  ebreak
  beq t0, t1, L8
  addi s3, t0, 41
  addi a3, t0, 44
  addi s2, a0, -2
L8:
  srl t1, a2, a5
  xor a3, t0, t1
  addi t1, t0, -1636
  srl a3, a5, s3
  or a0, t1, s2
  bge t1, t2, L9
L9:
  slti a3, t0, 1137
  sw a0, 220(gp)
  sb s3, 177(gp)
  sh a1, 104(gp)
  or t0, s3, a1
  sll t0, a2, a5
  ebreak
  slli t0, a0, 18
  mulh t2, s4, t0
  sltu a5, a4, t0
  sw a2, 60(gp)
  lw a2, 144(gp)
  csrr s4, 0x5c0
  sltu a3, t0, a1
  ori a1, s3, 969
  sll s2, s3, t2
  ori t0, s3, -1548
  srai s4, a1, 10
  csrr s3, minstret
  srl a2, t1, a1
  addi t1, a3, -431
  srli s4, a4, 26
  sltu a5, s2, s3
  sll a1, a2, s3
  srl a0, a0, s3
  lbu s2, 217(gp)
  sra s3, s3, s4
  lbu a5, 211(gp)
  csrr s2, minstret
  sltiu a2, a5, -803
  .word 0xffffffff
  sll a3, t2, a3
  andi a1, t0, -551
  sw s3, 0(gp)
  lw a0, 160(gp)
  sb s3, 253(gp)
  bltu a2, a0, L10
L10:
  c.ebreak
  csrrw t1, mscratch, s3
  .2byte 0x0000
  lhu t0, 40(gp)
  sltiu a4, a0, 252
  ecall
  ebreak
  sw a5, 180(gp)
  lw t0, 16(gp)
  lb s3, 237(gp)
  slti a5, t1, -926
  sb a4, 53(gp)
  sra a2, a4, t0
  xori a4, s2, 68
  sub s2, a5, t1
  sw a5, 76(gp)
  .word 0xffffffff
  srl a5, t1, a2
  ori s2, t1, 1403
  add s4, a2, s3
  xor s4, a5, t1
  ori a0, a0, -378
  or s4, a0, a3
  slti s2, a1, 730
  or a3, a3, t2
  j L11
  addi a2, t0, 1
L11:
  xor t2, a0, a1
  sw t0, 168(gp)
  lw s2, 180(gp)
  sub a2, t2, s3
  bge a3, a0, L12
  addi t0, a1, 7
  addi a3, a4, 37
  addi a0, a1, -38
L12:
  slt s4, a3, t2
  sra a3, a5, a0
  j L13
  addi s4, a5, 1
L13:
  sw s2, 104(gp)
  lw t2, 52(gp)
  srl a1, a0, s3
  and t2, t2, a1
  srl t2, s4, s2
  sub a0, a2, a3
  slt a5, a2, t0
  srl a2, t0, a3
  sra a1, t2, a3
  bltu s2, t2, L14
  addi s2, a0, -20
L14:
  sltu t2, a1, s4
  srli a2, a2, 31
  or s4, t1, s4
  ecall
  or s3, t1, a2
  xor s2, t2, s2
  bltu t1, t1, L15
  addi a5, t0, 47
L15:
  add a5, s4, s3
  sw a4, 220(gp)
  ori s4, s2, 1985
  sw s3, 32(gp)
  ori s2, s2, -975
  xori a5, a4, 2003
  or a4, a3, a0
  sw a3, 156(gp)
  xor a3, a5, s4
  div a3, a1, s4
  ecall
  ebreak
  mulhsu t1, a5, t1
  bgeu a4, t2, L16
  addi t0, a0, 48
L16:
  xor s4, a1, a0
  add a1, s2, a0
  or s2, t0, a1
  j L17
  addi s4, a2, 1
L17:
  or a1, s3, s3
  sw a1, 96(gp)
  srai t0, a4, 18
  sub t0, a0, a0
  slt s3, t1, s3
  beq s3, s3, L18
  addi s4, t0, -8
L18:
  bltu a0, a3, L19
  addi t2, t1, -54
  addi t1, s4, 32
  addi a2, a5, -28
L19:
  beq a4, a0, L20
  addi a4, a1, 11
L20:
  xori a2, a1, -1213
  sub a3, a0, a1
  add a0, a2, a5
  sra t2, t0, a0
  sub a2, t2, s4
  csrr a4, 0x5c0
  add a5, a2, s4
  beq a0, a0, L21
  addi t2, t0, -58
L21:
  lh t0, 58(gp)
  addi a0, t2, 701
  rem t0, t1, s4
  add a2, t2, t2
  srli s2, a3, 14
  andi a2, a5, 1359
  sll s2, a4, s2
  srl t2, a3, a4
  or a1, a0, a3
  and s3, s4, a4
  j L22
  addi a1, t1, 1
L22:
  sra t1, a3, t2
  .word 0xffffffff
  csrr s3, minstret
  srai a3, a4, 0
  slli t1, t2, 13
  xori t2, a1, -313
  ecall
  bne a3, t2, L23
L23:
  srli a3, a1, 9
  sll s4, a4, a5
  srai a4, a3, 27
  srli a0, a5, 29
  j L24
  addi a4, a1, 1
L24:
  lb s3, 59(gp)
  xori s4, a1, 463
  add a4, a0, s4
  ori s3, a0, -825
  .2byte 0x0000
  slt t0, s2, s3
  ori a1, t1, 1271
  sw a1, 248(gp)
  lw a1, 40(gp)
  divu a1, a2, a3
  mulh a4, t2, a3
  slti s4, t1, -1925
  sra t2, a2, t1
  mulh a0, t0, a0
  or t0, t2, t0
  bge s4, t0, L25
L25:
  .2byte 0x0000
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

