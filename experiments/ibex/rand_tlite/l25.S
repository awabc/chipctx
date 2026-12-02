  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 2035687299
  li a1, 1309502780
  li a2, 768727115
  li a3, 422174738
  li a4, 1538572258
  li a5, 1881305915
  li t0, -971755644
  li t1, 285248316
  li t2, 995444961
  li s2, -1761490049
  li s3, -852750889
  li s4, 1810525607
  li s9, 0x40000000
  li s10, 0x1ffffc
  blt a2, t2, L1
  addi a0, a5, -22
  addi a4, a4, 61
L1:
  .2byte 0x0000
  sra a5, a4, s2
  srai a3, t0, 0
  srl t2, a0, a5
  sb t2, 199(gp)
  or s2, s2, a4
  div s2, a0, a4
  ori a1, s2, -1716
  and s4, a5, a4
  add s3, s2, s2
  srai a2, a0, 26
  sub s3, s3, a4
  or t1, s2, s2
  add a5, a5, t2
  sw a3, 172(gp)
  lw a1, 76(gp)
  csrrw t1, mscratch, s2
  csrr a1, minstret
  srli s2, s2, 18
  .word 0xffffffff
  sll a0, a1, t1
  ori t0, a0, -1546
  addi s4, t2, 58
  sll s4, a3, a5
  sw a1, 124(gp)
  lw a4, 36(gp)
  add a5, s4, a3
  rem a5, t0, a5
  remu t1, a3, s2
  sw a5, 32(gp)
  lw s4, 236(gp)
  sll s3, t1, a1
  srai a1, a5, 31
  xori s2, a4, 227
  sll s3, a3, s4
  csrrw a5, mscratch, s2
  srl s3, t1, a0
  sw a2, 180(gp)
  lw a5, 72(gp)
  and a1, t2, t0
  sw s3, 104(gp)
  lw a2, 152(gp)
  bne a3, a1, L2
  addi a1, s4, -2
  addi a5, a2, 47
  addi s2, t1, 10
L2:
  sb a1, 26(gp)
  xori a3, s3, 1110
  add a3, a1, t0
  .word 0xffffffff
  csrr a5, minstret
  sh a3, 32(gp)
  ecall
  sh a3, 44(gp)
  slti a2, s2, -830
  add t2, a4, a2
  j L3
  addi s3, a0, 1
L3:
  and s4, s2, s4
  lbu s2, 109(gp)
  sub t1, a5, a5
  sw a3, 140(gp)
  lw s4, 108(gp)
  add a3, t2, a2
  sw t2, 8(gp)
  or a4, t0, a5
  lh t1, 108(gp)
  addi s4, s2, -417
  slt s2, a4, t0
  sh t0, 138(gp)
  csrr a2, 0x5c0
  lh a4, 60(gp)
  sub a1, a4, a2
  .word 0xffffffff
  csrr t1, minstret
  sltu a1, a4, s2
  sub a2, a0, a1
  sub s3, s3, s3
  bltu a5, s4, L4
L4:
  add t0, s2, s3
  c.ebreak
  sub t1, a4, a0
  sltu t0, s4, s4
  and t2, t0, a1
  sra a1, a3, t0
  sll s3, s3, t2
  sltu s2, s2, a4
  ebreak
  sh t2, 254(gp)
  ori t1, a3, -1258
  addi a5, t1, 605
  sw a2, 168(gp)
  add a2, a1, s3
  sub t2, t0, t2
  sltu a2, a1, s2
  bne a0, a1, L5
  addi t0, a4, 43
  addi t1, t0, -1
  addi a0, a0, 5
L5:
  mulh t0, s3, a0
  j L6
  addi a1, t2, 1
L6:
  srl s4, t0, s4
  ori a2, t0, 509
  .word 0xffffffff
  or s3, a5, a2
  beq a3, a3, L7
  addi s4, a0, 48
L7:
  xor a0, t1, t0
  sll a2, t0, s2
  sltu a2, s3, a1
  j L8
  addi a3, t2, 1
L8:
  sll t1, a1, a4
  sltu a0, t0, s4
  sltiu a2, a1, 514
  and a1, s3, t2
  xor a1, s4, a0
  div t1, s2, a1
  .2byte 0x0000
  xor s3, a5, t2
  and a1, s3, s4
  sltiu s4, s2, -1753
  xor s2, s4, a3
  bge s2, a5, L9
L9:
  sll a0, t2, t1
  j L10
  addi t2, t0, 1
L10:
  and a5, a2, t0
  j L11
  addi s2, a3, 1
L11:
  srl s4, a1, t1
  lhu s3, 114(gp)
  csrrw a3, mscratch, t0
  sll a3, a3, t0
  sll t0, a4, s4
  j L12
  addi a1, a4, 1
L12:
  or t0, a4, a5
  sw t1, 208(gp)
  sltiu a4, t0, -1557
  slti a3, t0, -33
  ecall
  ebreak
  sra a2, t2, a3
  sll t0, t2, s3
  lb a3, 253(gp)
  sw t2, 208(gp)
  lw a3, 228(gp)
  slt a4, s3, a1
  sra t0, a4, s4
  sw a0, 196(gp)
  lw s4, 4(gp)
  j L13
  addi t0, t2, 1
L13:
  mulhsu t1, a2, t0
  csrr a0, 0x5c0
  srl a4, t1, a3
  andi s2, a2, 153
  bltu a0, s4, L14
  addi a1, t1, 52
  addi a0, a4, 10
  addi a5, t2, 30
L14:
  andi a2, a5, 607
  srl t0, s3, t0
  lbu a0, 110(gp)
  andi s3, a3, -704
  sra a5, a1, t2
  lbu t1, 180(gp)
  blt t2, t0, L15
L15:
  sra a2, a2, a4
  xori t2, a2, -1214
  bgeu t1, a2, L16
L16:
  bgeu t1, s2, L17
L17:
  xor s3, a1, a2
  andi a4, a3, -1163
  csrrw s4, mscratch, t0
  sw s2, 56(gp)
  lw s2, 168(gp)
  srli t2, a4, 13
  slt s3, s4, a4
  sltu a3, a4, s4
  xori s2, s3, 944
  xori a5, s2, -152
  sltiu a4, s3, -1543
  j L18
  addi t2, a4, 1
L18:
  j L19
  addi s2, t2, 1
L19:
  .word 0xffffffff
  csrr s3, minstret
  srl s3, t2, t1
  slt a1, a3, s4
  slli t1, a1, 26
  ebreak
  slt t1, a3, s2
  sra s3, s4, a1
  srli a3, s4, 22
  lhu a2, 214(gp)
  .word 0xffffffff
  csrr a4, minstret
  or a0, s3, a4
  ecall
  ebreak
  addi t0, t1, 1550
  .2byte 0x0000
  sll t0, a0, a1
  ori t0, a5, -1875
  sltiu t1, a1, -205
  sub a0, s4, a1
  sub s4, t0, a2
  bltu t1, a3, L20
L20:
  sw a4, 40(gp)
  sw a5, 184(gp)
  lw s4, 144(gp)
  sltu t2, s3, a5
  sltu a2, a1, s4
  bne a0, t0, L21
  addi a3, s3, 20
  addi s2, a1, 8
L21:
  xori t1, a2, 1339
  sw a5, 80(gp)
  ori a2, a5, -164
  mulh t2, a0, a1
  srl a4, t0, a2
  .word 0xffffffff
  and a2, a4, a5
  andi a2, t0, 1565
  slti t2, a2, 1115
  sltiu a1, s4, -1427
  sw s3, 236(gp)
  lw s4, 136(gp)
  slt a1, t0, a3
  sll s2, a4, t2
  sub a1, s4, t2
  bge a5, t1, L22
  addi t2, a4, -17
  addi a1, t1, -3
L22:
  sltu t1, t1, a5
  srl a3, a3, t1
  sh t1, 210(gp)
  c.ebreak
  div s3, t1, s3
  xor a1, s2, t1
  .word 0xffffffff
  slt a1, a3, a0
  rem t2, t2, a2
  slli a3, a3, 21
  sra a2, s4, t2
  bltu a0, s4, L23
  addi a5, s4, -23
  addi a1, a2, 49
L23:
  addi s2, a4, 1970
  ori s3, s4, -624
  xori t2, a4, -1710
  sw a3, 164(gp)
  lw s2, 108(gp)
  blt t0, a0, L24
  addi a2, s4, -23
  addi s3, t2, -8
  addi a1, s3, -7
L24:
  sltiu a3, a5, -1534
  bltu a2, t2, L25
  addi t1, t1, -64
  addi t1, s2, -64
  addi t2, s4, -30
L25:
  slt s2, a5, a1
  srl s4, a0, a3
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

