  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 645908187
  li a1, 672724520
  li a2, -1511205791
  li a3, 2022876432
  li a4, -1320633588
  li a5, -253148394
  li t0, 2006345310
  li t1, -1487051117
  li t2, -776339181
  li s2, 940845824
  li s3, -1061802631
  li s4, 1285171798
  li s9, 0x40000000
  or a3, a1, a2
  and a1, t1, a2
  sltiu a3, s3, -1855
  sra s3, s4, s2
  j L1
  addi a3, a3, 1
L1:
  sub a3, t2, a4
  bge s2, t2, L2
L2:
  addi s2, a1, 385
  xor s3, a3, a3
  or a3, a1, a3
  sub a3, s2, a2
  xori t1, a2, -1697
  xor t2, a4, s2
  lhu a3, 224(gp)
  beq a2, s3, L3
  addi a3, a5, -11
  addi a3, a2, 21
L3:
  remu s2, a5, a5
  andi s3, a5, 866
  sw s4, 48(s9)
  lbu t0, 13(gp)
  .2byte 0x0000
  sub s2, t1, a5
  ori s2, a4, 898
  c.ebreak
  sub a5, a3, s3
  j L4
  addi a3, s2, 1
L4:
  or a0, s2, a4
  srl t1, s3, s3
  lh a1, 0(gp)
  bne t0, a1, L5
  addi a3, a3, 36
  addi t0, a4, -19
  addi a1, s2, -48
L5:
  rem a1, a4, s2
  srai t0, a1, 14
  lbu s2, 180(gp)
  bgeu t0, a2, L6
  addi t2, a1, 30
  addi a3, a4, 49
L6:
  sra t1, s2, a1
  sw a5, 0(s9)
  mul t1, a1, s2
  slt s2, t0, a5
  andi s4, s4, 1955
  j L7
  addi a0, s3, 1
L7:
  slli t1, a0, 14
  sw a3, 140(gp)
  lw s3, 180(gp)
  sw a4, 160(gp)
  bltu s2, t1, L8
  addi a0, s4, -40
  addi s2, t2, 50
  addi t2, a4, 6
L8:
  slti a2, a2, 1279
  add t1, a3, s4
  xori s4, t0, 1162
  slti a1, a4, -45
  xor a5, t2, s4
  sra a4, a4, a5
  mul s3, t2, s4
  sw a5, 36(s9)
  sw a2, 152(gp)
  xor a2, a3, a5
  beq a3, a4, L9
  addi a0, a1, 31
  addi s3, s2, -41
  addi a5, a4, 35
L9:
  lbu a3, 104(gp)
  srai a3, s4, 14
  addi t0, a2, -1147
  slti s4, a5, -1008
  srl a4, s2, t1
  andi t1, s3, -23
  sh a2, 88(gp)
  j L10
  addi s4, s2, 1
L10:
  slt a2, s4, s3
  bge t0, t0, L11
  addi s3, a4, -48
  addi t1, t0, -30
L11:
  blt t1, a1, L12
L12:
  or a2, a1, t0
  slli s2, a5, 20
  slt t2, s4, t2
  and a4, a2, a2
  lh s3, 160(gp)
  slti a5, t0, -1667
  or a3, t0, a4
  sll s2, a3, a2
  sll t1, a2, a1
  j L13
  addi a4, a2, 1
L13:
  srl s4, a4, s2
  lbu t1, 210(gp)
  sw a2, 140(gp)
  lw a3, 0(gp)
  sltiu a0, t2, -1270
  csrr a5, 0x5c0
  sb a2, 20(gp)
  sra s3, t0, t2
  lh a3, 224(gp)
  andi t0, t0, -263
  slli s2, s4, 25
  sub a4, s2, t0
  beq t0, s2, L14
L14:
  slt a5, s4, t2
  xori a0, t0, 223
  sll a2, t0, a3
  sra t1, a2, s4
  xori t1, s3, -1236
  srai s3, t0, 2
  slt s2, a1, a1
  sw s2, 40(gp)
  lw a0, 252(gp)
  lhu a5, 238(gp)
  sll s4, a3, s2
  csrr t2, minstret
  sltiu a5, t2, -551
  bltu a0, t1, L15
  addi s4, a5, -17
L15:
  sltu a1, t0, s2
  sw a0, 136(gp)
  lw a0, 216(gp)
  sltiu a3, t1, 455
  csrrw t0, mscratch, t0
  xori s3, a4, 483
  div t0, a2, a5
  slti a4, a0, -1603
  ecall
  srli a1, s2, 5
  or t1, t0, t2
  srli s2, a3, 23
  slt a2, a0, t1
  sra s2, s4, t1
  sub s3, s2, a1
  and s4, s3, a0
  bne a3, s2, L16
  addi t1, a4, -20
  addi a1, t1, -24
  addi a2, s3, 8
L16:
  lbu t0, 254(gp)
  add s4, a3, t1
  sltiu s4, s2, 1055
  xori a0, t2, 1065
  lh s3, 214(gp)
  srli s4, a2, 27
  sw a5, 200(gp)
  lw s3, 40(gp)
  sw s4, 176(gp)
  lw t0, 132(gp)
  blt t1, a5, L17
  addi s2, a1, -36
  addi t1, s4, -9
L17:
  slt a0, a2, a2
  blt s2, s2, L18
  addi a0, a0, -20
  addi t2, s3, -23
  addi a5, a4, 35
L18:
  xori s4, a1, 945
  sub a1, t1, a3
  bne a3, t1, L19
  addi a2, t0, 8
  addi a5, a3, 40
  addi t0, a5, -21
L19:
  andi t1, a5, -553
  ebreak
  or a3, s3, s2
  sub s4, a2, t2
  bgeu a0, a0, L20
  addi s4, a3, 7
  addi a2, t1, 45
  addi t1, a3, -30
L20:
  sltu a1, s2, t0
  sll a5, a0, s3
  srl a1, s2, t0
  sub s2, a4, t2
  remu t0, s4, a4
  sw s3, 112(gp)
  lw t2, 8(gp)
  bgeu t0, a3, L21
  addi a1, t2, -7
  addi t2, a3, 46
L21:
  mulhsu a5, t2, a1
  sll a4, s2, t0
  and a1, t2, a1
  sra t0, s4, a4
  ori t0, a5, -457
  bne t2, a2, L22
L22:
  divu a2, a1, a2
  sw a5, 84(gp)
  slli t1, t0, 31
  bge a1, s3, L23
  addi a0, s2, -49
  addi a1, t2, 21
L23:
  slli a4, t1, 23
  or a3, a5, t1
  j L24
  addi a2, a4, 1
L24:
  sltu a4, a3, t2
  srai a0, a2, 12
  bne a1, a4, L25
  addi a3, a0, -10
  addi a4, a0, -56
  addi a0, a3, -9
L25:
  mul t2, s4, a0
  srli a4, a1, 10
  sub t0, a1, a2
  and s4, a1, a0
  csrrw s4, mscratch, a5
  j L26
  addi a2, t2, 1
L26:
  j L27
  addi a2, t2, 1
L27:
  srli t1, a0, 19
  sra s3, a2, t0
  bge a3, a2, L28
  addi t0, s3, -21
  addi a3, a2, -18
  addi a3, a1, 16
L28:
  sub a2, a1, s2
  srai a1, a3, 2
  srl a1, t2, t2
  sw a5, 68(gp)
  lw a3, 40(gp)
  rem t2, a3, a1
  slli t1, a0, 13
  sw a2, 48(gp)
  lw s4, 252(gp)
  .2byte 0x0000
  ebreak
  sub s4, t1, a4
  mulh a2, s2, t0
  srl s4, a3, t2
  slt a5, a4, s3
  add t0, t2, s2
  xor s2, a3, t1
  slt t0, a0, a2
  remu a5, s2, t2
  sll t1, a5, a0
  xor s3, a2, s3
  srl a0, a3, s4
  addi a0, a3, -1014
  lb s2, 133(gp)
  sll a0, a1, t2
  sw t1, 248(gp)
  lw a3, 16(gp)
  slt a1, a0, a1
  lw a1, 12(s9)
  sw a1, 88(gp)
  lw t1, 4(gp)
  ori t1, a2, -1403
  add t2, s3, s4
  sw t2, 204(gp)
  sltu a1, a2, s4
  sltu a1, a4, a4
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

