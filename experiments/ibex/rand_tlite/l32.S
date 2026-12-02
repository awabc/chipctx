  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 507236995
  li a1, -51416502
  li a2, 915229151
  li a3, 655110166
  li a4, -1550064410
  li a5, 2119461249
  li t0, 1442752683
  li t1, -596414595
  li t2, 384878981
  li s2, -559800493
  li s3, 1057499401
  li s4, -1671426052
  li s9, 0x40000000
  li s10, 0x1ffffc
  bltu a2, a1, L1
L1:
  sw a2, 124(gp)
  lw a4, 208(gp)
  slt s2, s2, a0
  sw s4, 184(gp)
  slli t0, s4, 7
  addi s3, a4, -236
  beq a4, a3, L2
L2:
  srl s4, s4, a0
  sltiu a4, a5, 699
  xor a5, a0, a4
  sw a3, 192(gp)
  lw s2, 240(gp)
  csrrw a2, mscratch, s3
  bltu t2, a0, L3
  addi s3, a5, -56
  addi a1, a3, 7
  addi t0, a3, 10
L3:
  sll t0, a5, t0
  ebreak
  lbu a4, 71(gp)
  bne t1, t2, L4
L4:
  lb a4, 143(gp)
  srl s2, t2, t0
  csrr t2, minstret
  xor a3, a5, a1
  sra a5, s2, t1
  ebreak
  sll t2, t1, s4
  xori a1, s3, 1608
  xori a3, a5, 542
  sw s3, 152(gp)
  sw s2, 188(gp)
  lw a3, 200(gp)
  lb a3, 255(gp)
  slti a1, a3, -1953
  sra s3, t1, t0
  mulhsu s4, a0, t0
  bge a5, a1, L5
  addi t0, a4, -41
  addi a1, a2, -45
  addi t0, a2, 49
L5:
  bge t1, a2, L6
  addi s2, s2, -32
L6:
  rem s2, a0, a1
  sub a4, t2, s3
  xor a3, s2, a2
  c.ebreak
  ori t2, a2, -874
  sw a5, 180(gp)
  lw s3, 220(gp)
  sll s3, s3, t0
  or a5, a3, t1
  mulhu a2, s4, s2
  sw a5, 80(gp)
  lw s4, 64(gp)
  slli a2, a4, 19
  add s4, a0, a2
  csrr a4, 0x5c0
  blt s4, s2, L7
  addi a3, t1, 24
L7:
  div a4, a5, a0
  blt t1, a3, L8
  addi t0, t0, 16
  addi t1, s4, -8
L8:
  and s4, a4, a1
  slti a5, a0, 837
  sb a0, 128(gp)
  bltu a4, t1, L9
  addi s4, a4, 52
L9:
  lbu s4, 236(gp)
  and s4, a1, a0
  add s3, t2, s4
  c.ebreak
  sw t2, 80(gp)
  .word 0xffffffff
  srl a0, s2, s4
  srl a3, a0, t0
  add s4, a4, a0
  sll a0, t1, t1
  ebreak
  xor s3, t1, t2
  mulh a2, s4, t1
  csrr a1, minstret
  .word 0xffffffff
  csrr s2, minstret
  xor t2, t1, s3
  slt t2, t2, t2
  c.ebreak
  ori a1, a2, -928
  .word 0xffffffff
  csrr s4, minstret
  lh s2, 220(gp)
  mulhu a1, s2, a1
  sltu s4, t0, a2
  ecall
  lhu a0, 198(gp)
  srl s4, a1, s4
  srli a2, a0, 24
  .word 0xffffffff
  csrr a3, minstret
  sw a3, 92(gp)
  and s2, s2, a3
  sw a1, 104(gp)
  lw a2, 124(gp)
  sw a2, 156(gp)
  lw t2, 240(gp)
  addi t1, s3, 2027
  sra a1, a1, s3
  or a1, a0, s2
  csrrw a2, mscratch, a2
  lb a3, 10(gp)
  or a0, s3, a2
  divu a0, s4, a5
  xor s2, t2, a5
  ecall
  srli t0, t0, 30
  mulhu s3, a1, a5
  slt a5, s2, s4
  and t2, t2, a5
  ecall
  bge s2, t0, L10
  addi a5, a1, 22
  addi a2, a4, -43
L10:
  lbu t0, 12(gp)
  add a3, a3, t2
  or t2, s4, a1
  slti s2, a5, -1032
  csrr t0, 0x5c0
  sw t1, 204(gp)
  sra s3, a2, a4
  ecall
  ebreak
  mulh s4, t1, a2
  sw s3, 196(gp)
  sra a4, a5, a3
  xori a0, a3, -837
  div s2, s2, a1
  j L11
  addi a3, s2, 1
L11:
  j L12
  addi a1, t0, 1
L12:
  blt t0, a1, L13
  addi a1, a2, 8
  addi a0, s4, -35
L13:
  addi t1, t2, -401
  xor t1, a5, a1
  bltu t1, a2, L14
  addi s4, a3, -46
  addi t0, s3, 23
  addi s4, a0, -51
L14:
  srl a0, a4, s4
  srl t2, a1, a0
  csrr t0, 0x5c0
  csrr s2, minstret
  and t1, a5, t1
  and s2, s4, s3
  or s4, t2, t0
  sw s4, 104(gp)
  lw a0, 116(gp)
  j L15
  addi t1, s2, 1
L15:
  .word 0xffffffff
  slt t0, s2, t2
  blt a2, a5, L16
  addi a0, a3, -30
  addi a0, a2, 25
  addi a1, a0, 18
L16:
  add a4, s4, t2
  addi a5, t1, 434
  sub a1, s3, t2
  addi s4, s4, -1300
  .word 0xffffffff
  csrr t2, minstret
  add t0, s3, t0
  sra t2, s2, a2
  sltu a3, s3, t0
  sra a2, a5, a5
  remu s4, a1, t2
  sw t0, 40(gp)
  sll a5, a1, s2
  sw a5, 176(gp)
  lw s3, 16(gp)
  sll a0, t2, a5
  add s4, t1, a4
  addi a4, a0, -508
  rem a3, a4, t2
  .word 0xffffffff
  srl s4, a1, a5
  bge s3, a2, L17
  addi s4, a1, -28
  addi t1, a1, 29
  addi a5, t1, -49
L17:
  srl a1, t1, t2
  ori s3, a0, 857
  lb t0, 5(gp)
  sw a5, 152(gp)
  lw a3, 164(gp)
  sltu a5, a5, s2
  sw a5, 0(gp)
  lw t0, 160(gp)
  ori t1, s4, 1576
  sra t0, s2, a0
  addi a3, a0, -1804
  xori s3, a0, 260
  xor s2, t2, a4
  sltu a1, a5, s2
  lh s2, 90(gp)
  j L18
  addi t1, a4, 1
L18:
  beq s4, a2, L19
  addi a0, a0, 8
  addi t0, a5, 52
  addi a0, a1, -47
L19:
  sltiu a4, a3, -656
  sub t0, a0, a0
  addi a4, a1, -959
  or a3, s2, t0
  or s3, t0, s2
  sra t0, t0, t1
  sw t1, 192(gp)
  lw s2, 80(gp)
  csrr a2, 0x5c0
  slli t0, a3, 1
  sh a2, 228(gp)
  sll a4, a5, a2
  sw a1, 248(gp)
  lw t1, 132(gp)
  sw s2, 48(gp)
  lw a2, 244(gp)
  bltu a2, t2, L20
  addi a4, a0, 37
L20:
  bge s2, a1, L21
L21:
  sll a2, a4, s2
  and t2, t0, s2
  sw s2, 192(gp)
  lhu t1, 8(gp)
  sll t1, a2, t0
  sub a0, t2, t2
  sw a4, 200(gp)
  lw a0, 44(gp)
  sra a4, s2, a4
  xori a0, a2, -834
  blt a4, a5, L22
  addi s2, s4, -39
L22:
  bge a0, t0, L23
L23:
  .word 0xffffffff
  add a3, a2, t0
  csrrw s3, mscratch, a0
  sltu a5, s3, s4
  divu a5, a3, a3
  mulhu t0, s2, t0
  sltu t2, s4, a4
  srai t1, a4, 22
  add s2, a2, s3
  .2byte 0x0000
  ori s4, t2, 436
  sw a3, 72(gp)
  lw a1, 144(gp)
  add t2, a4, a4
  ori t1, a4, -425
  andi t2, a4, -91
  mul a1, t1, a1
  slti a1, a4, -1020
  sll a0, a4, a2
  slt a5, a5, s2
  j L24
  addi s3, a4, 1
L24:
  sub t1, a3, s4
  bne a1, a2, L25
  addi a4, a2, -54
L25:
  sw t1, 20(gp)
  sw a5, 168(gp)
  lw t1, 92(gp)
  srai t1, t2, 29
  sltu s4, t0, a5
  rem a3, t2, t2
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

