  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 386935258
  li a1, -124554488
  li a2, 150223987
  li a3, 1414286235
  li a4, -1837453986
  li a5, -1347971439
  li t0, -622723290
  li t1, 1539406482
  li t2, 311137060
  li s2, 1270414619
  li s3, 1487357163
  li s4, -1587599158
  li s9, 0x40000000
  li s10, 0x1ffffc
  add s4, a4, a2
  csrr t1, minstret
  ebreak
  ori a2, a0, 146
  divu a2, a4, a2
  blt s2, s3, L1
  addi a5, t0, -4
  addi a1, s2, -42
L1:
  sltiu t1, a2, 1763
  sra s3, a0, s4
  andi t0, s3, -56
  sh s2, 3(s10)
  beq a5, a4, L2
  addi a2, a1, -39
  addi s4, t0, 23
  addi a1, t1, 33
L2:
  sub t1, s4, s4
  csrrw a1, mscratch, a3
  sb t1, 160(gp)
  sltu a2, a5, s3
  slli s2, a1, 3
  slli a5, s2, 23
  sltu a5, a3, s4
  mul s2, t2, s2
  lbu t2, 154(gp)
  slli t1, a3, 27
  srli a1, t2, 7
  sw a5, 32(gp)
  lw s2, 0(gp)
  sw s3, 116(gp)
  lw a1, 188(gp)
  sltu a4, t2, s2
  addi a1, s3, -64
  sra t2, a0, a0
  xor a0, t0, t1
  and s3, t0, s4
  ori a5, a3, 980
  bgeu a3, a5, L3
  addi a1, s3, -63
  addi a2, a3, -2
L3:
  blt t0, t0, L4
  addi a3, a4, -9
L4:
  bne a0, t1, L5
  addi s4, s3, 63
L5:
  sltu a0, s3, s4
  j L6
  addi a1, a3, 1
L6:
  andi a3, t1, -1063
  srl a2, a0, a1
  slti s2, t0, 125
  srli s4, t0, 16
  srl s4, t1, s3
  lw a0, 28(s9)
  mulhsu s2, a4, a5
  add a3, a2, s2
  ori s3, a4, -56
  xor t0, s2, t2
  mulh s4, a5, s3
  bne t1, a5, L7
  addi a3, a1, 51
  addi t0, s4, 39
  addi a1, t2, 27
L7:
  sw a1, 120(gp)
  sll a0, s4, s3
  mul t1, a2, s3
  sh t1, 206(gp)
  ori s2, s2, 1036
  sw s3, 156(gp)
  lw a0, 132(gp)
  srai s3, a3, 27
  sra t2, s4, a3
  csrr t2, minstret
  sub s2, a3, a0
  slt a2, s3, s3
  slti t0, s4, 436
  sw t2, 56(s9)
  sw s2, 3(s10)
  lb t2, 4(gp)
  mul t0, t2, a4
  xori a4, a5, -735
  sltu s3, a2, a3
  sltu a5, t0, t0
  add a1, a3, s3
  or a5, s4, a4
  j L8
  addi t0, s4, 1
L8:
  srli t1, a3, 30
  addi t1, t1, -1388
  and a1, t1, a0
  mulh s3, a0, a2
  rem s2, s2, a4
  sw a0, 188(gp)
  lw a5, 176(gp)
  sll t1, a4, t2
  slt t1, a1, a1
  rem a2, s3, t2
  sll a4, s3, s3
  j L9
  addi s3, a0, 1
L9:
  lw a2, 0(s9)
  ecall
  mul a2, t2, s3
  ori a0, a4, 1614
  blt a3, a3, L10
  addi s4, a1, 13
  addi a5, a2, -36
  addi t0, t1, -25
L10:
  ori s3, t1, 219
  or s2, a3, a3
  ori t0, a2, 1602
  bne a4, a3, L11
  addi a5, a0, -44
L11:
  rem a0, a5, t1
  andi a1, a2, 414
  sltu t1, a2, a4
  andi a5, s4, 29
  srl a3, s2, t2
  j L12
  addi a3, a4, 1
L12:
  sltiu t0, a3, -57
  and s2, a5, a4
  beq a5, a0, L13
  addi a4, t1, 62
  addi t0, s2, 29
L13:
  ori t1, a2, -1161
  sb s4, 227(gp)
  or t1, a4, a1
  sltu t2, a2, t1
  or a2, a1, a2
  sw a4, 80(gp)
  lw t2, 24(gp)
  slli a2, s4, 10
  xor t1, a4, t1
  add s4, a3, a0
  sub a3, s3, a0
  xor a5, a1, s2
  sw a1, 232(gp)
  lw t1, 40(gp)
  and t2, s3, a0
  bgeu a4, a1, L14
  addi t2, t0, -47
L14:
  lw t1, 60(s9)
  or t2, s4, s4
  csrr s3, 0x5c0
  sltu a3, t0, a1
  sltiu t2, s4, 1140
  bltu s3, s2, L15
  addi t2, s4, -49
  addi t0, s2, 31
  addi s2, s2, -35
L15:
  xor a1, a3, a1
  sub a4, s3, a2
  sltu t2, t1, a4
  sb a0, 129(gp)
  lb s4, 91(gp)
  sw a0, 208(gp)
  lw a2, 180(gp)
  slti a1, a0, -1790
  slti t0, a0, 1079
  add a4, a0, s3
  beq t2, a2, L16
  addi t0, a4, 34
  addi s2, t0, 11
  addi a4, s4, -32
L16:
  sll a3, t0, a0
  j L17
  addi s4, s4, 1
L17:
  srai a5, s4, 19
  sw a3, 20(gp)
  lw s3, 224(gp)
  mul a2, s2, t0
  rem a3, a5, a0
  lw a1, 24(s9)
  srli t0, a1, 8
  and s3, a5, s3
  addi s4, a0, 512
  xor s4, a3, t1
  remu t2, t1, s2
  sll a0, s3, a5
  andi s4, t0, -408
  sub s2, a1, t1
  mul a1, a2, a2
  bgeu a4, t0, L18
L18:
  srl s4, a0, a4
  lh t1, 216(gp)
  lh a5, 3(s9)
  add a4, a3, s3
  sw s2, 36(gp)
  srl a3, s2, a4
  bne a4, a1, L19
  addi s4, s2, -28
  addi a2, a4, 33
L19:
  sltiu a2, a1, 538
  sw t0, 180(gp)
  lh t2, 224(gp)
  or t2, t0, a0
  sll s3, a4, t1
  sh t2, 3(s10)
  lw t0, 1(s9)
  and a2, s2, t1
  sltu t1, t1, a2
  sh s3, 3(s10)
  xor s3, a3, a3
  sh a4, 50(gp)
  sll s3, a2, t2
  xor s4, a4, a2
  sll s4, a0, s2
  remu s3, a5, a1
  j L20
  addi a1, s2, 1
L20:
  bgeu a2, a5, L21
  addi a3, a4, -18
  addi a2, t0, 38
L21:
  srl t2, s4, t0
  j L22
  addi a2, t2, 1
L22:
  sll a5, t1, s4
  and a3, t0, a5
  sltu t1, t0, t2
  slt t1, t1, a0
  bge t2, a0, L23
L23:
  srli s3, a4, 19
  sw a1, 92(gp)
  sw a2, 3(s10)
  lh t1, 34(gp)
  sll t0, s2, a5
  mulh a0, t2, s3
  srl t1, a5, a3
  sub a5, s3, t1
  sltiu a1, t2, 739
  and a5, a0, t2
  bne a1, t2, L24
  addi a2, t2, -8
  addi a5, a1, -13
  addi a5, a3, -58
L24:
  sltu s4, a4, s3
  srl s4, a0, s2
  sub s2, s3, a3
  andi a5, a1, -994
  rem a0, t0, s3
  csrrw a1, mscratch, t0
  srl s4, s4, t1
  srli a5, a2, 17
  slli t1, t1, 30
  lw a1, 1(s9)
  sltiu s2, a2, -650
  sub t2, t1, a5
  bltu t0, a1, L25
L25:
  rem a4, s3, a2
  or s2, t1, a1
  sw a3, 64(gp)
  lw s4, 192(gp)
  sll s3, a2, a3
  bgeu s4, a1, L26
L26:
  sll s3, t2, a2
  ecall
  or s4, a4, t1
  addi s3, s4, 1328
  srl a4, a0, s4
  xori t1, s3, -832
  sw t1, 120(gp)
  lw s3, 224(gp)
  and s2, t2, a4
  lhu a0, 30(gp)
  sll a0, t1, s2
  j L27
  addi s4, a0, 1
L27:
  bgeu a5, a5, L28
  addi s4, s3, 3
  addi s3, t2, -55
L28:
  .2byte 0x0000
  lh t2, 3(s10)
  srl a3, s3, a3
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

