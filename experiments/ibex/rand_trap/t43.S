  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1341965303
  li a1, 1822648640
  li a2, 89818214
  li a3, -377975573
  li a4, -1072311962
  li a5, 864665153
  li t0, -1278638347
  li t1, -1771545219
  li t2, 186692412
  li s2, 1167258853
  li s3, 1303034291
  li s4, 584690018
  li s9, 0x40000000
  li s10, 0x1ffffc
  bne t2, a0, L1
  addi t1, a0, -34
  addi a2, a4, -3
L1:
  sll a1, s4, s3
  or s4, a1, a0
  lbu s3, 95(gp)
  sltu a2, s2, s2
  sw a0, 3(s10)
  ori a3, s3, -716
  sw a2, 120(gp)
  lw t0, 208(gp)
  and t2, t2, a5
  sll s2, s3, a1
  lh s4, 36(gp)
  sra s3, a2, a2
  j L2
  addi a2, a0, 1
L2:
  sh a4, 3(s10)
  and s4, t1, a0
  add a4, a4, a1
  j L3
  addi s3, a1, 1
L3:
  and t1, a2, t0
  lh a1, 3(s10)
  sltiu a2, s2, 377
  sw s4, 232(gp)
  lw a3, 200(gp)
  andi t1, t0, -614
  remu s3, a2, a2
  lh a0, 20(gp)
  sll a4, a5, s2
  sw s2, 200(gp)
  lh a5, 3(s10)
  sub a3, a4, a4
  rem a5, a5, a0
  sltiu a4, a4, -417
  sra a2, a1, t1
  rem t1, a2, a5
  sub t2, t2, a0
  slli a0, s2, 17
  sltiu t0, a0, 1912
  lh a4, 198(gp)
  lh s4, 3(s9)
  j L4
  addi a0, t0, 1
L4:
  sra s3, t2, a0
  xor s4, t1, a5
  sltu s3, a0, a4
  lw t2, 44(s9)
  slti t0, t2, 422
  addi a5, t0, -351
  addi s3, t2, -78
  srl t0, a4, s4
  srl a3, a0, s2
  xor a1, s4, a5
  and s4, a2, t0
  ori t1, s3, -1870
  and t0, a0, a0
  bge t2, a2, L5
L5:
  mul t1, a1, a0
  lh t1, 3(s10)
  sw s4, 188(gp)
  sub a4, a4, s3
  or a4, t1, a4
  lw s2, 12(s9)
  slt a3, s3, t0
  xor t1, t2, s2
  or a2, t0, a2
  bltu a1, s4, L6
L6:
  lh t2, 3(s10)
  sll t2, s4, t1
  slt s2, t1, t0
  sub a2, s3, a4
  j L7
  addi s2, t2, 1
L7:
  ori a1, t0, -1349
  sra s3, s3, a1
  and s3, a4, s4
  remu a0, t0, a1
  .2byte 0x0000
  sw t2, 36(gp)
  lw t0, 64(gp)
  sw t1, 0(s9)
  rem t2, t1, t2
  or t0, s4, t0
  bltu a5, t2, L8
  addi a4, a4, 3
  addi t1, a0, -11
L8:
  slli t0, s2, 20
  xor a5, t2, a4
  addi t0, a5, -1184
  sll s4, a2, s4
  blt a4, s2, L9
  addi t1, t0, -37
L9:
  lw t0, 2(s10)
  sll s3, a3, t0
  sltiu a3, t1, 589
  sltiu s2, s2, 1754
  sw t2, 188(gp)
  lw t1, 144(gp)
  slti a5, t0, 544
  sub s3, t0, t1
  slli s2, s4, 31
  sb a2, 103(gp)
  or a1, t1, a4
  sra s2, a4, a5
  sltiu s4, t1, -1492
  sra a1, a0, s2
  add s3, t0, s4
  bne t1, t2, L10
L10:
  sw s3, 232(gp)
  sw t0, 224(gp)
  lw s3, 64(gp)
  j L11
  addi s2, s3, 1
L11:
  j L12
  addi s2, a5, 1
L12:
  remu a0, a2, t1
  and a1, s3, s4
  sb t1, 107(gp)
  lbu a2, 150(gp)
  sw a5, 184(gp)
  lw t1, 40(gp)
  sub a4, s4, a1
  srl t2, a1, s2
  j L13
  addi a5, a1, 1
L13:
  bltu a2, a2, L14
  addi t0, a0, -27
L14:
  lw s3, 0(s9)
  ecall
  ebreak
  divu a1, t0, s3
  andi s4, s2, -808
  or a0, t0, a2
  and a1, a4, s2
  beq s2, a2, L15
  addi s4, s3, 45
  addi a1, s3, -39
L15:
  csrrw s3, mscratch, s3
  addi a2, a2, -893
  srl t1, a0, t0
  mulhu a0, t0, s4
  mulh a3, t2, a1
  slt t0, s2, s2
  sll a5, s2, a1
  rem t2, a2, t0
  div t2, a3, a3
  or a1, a3, t2
  andi s2, a2, -752
  divu a2, a1, a2
  mulhu a5, s4, a1
  or a0, t2, s3
  j L16
  addi a1, t0, 1
L16:
  sltiu t1, t1, -2008
  ecall
  andi s4, a0, 482
  and a4, t1, a1
  xor a3, a4, s4
  sb a5, 16(gp)
  add s4, s2, a0
  sra t0, s2, a2
  blt t0, a0, L17
L17:
  bge a2, a0, L18
  addi s2, a3, -25
L18:
  beq s4, t1, L19
  addi a1, a4, 20
  addi t2, t2, -22
L19:
  slti s4, a0, -584
  and t0, a0, a0
  lb t0, 94(gp)
  mulhu a4, s3, a2
  bgeu s4, t0, L20
  addi a0, a4, -59
L20:
  add a2, a3, t0
  slt a0, t0, t1
  addi s3, t2, 421
  and t2, s2, s4
  ori a5, s2, -1341
  lhu s2, 4(gp)
  sb a5, 14(gp)
  sll t1, t0, a3
  sw a5, 196(gp)
  lw t1, 32(gp)
  slti t2, s4, 1217
  sltiu a5, s3, 1886
  j L21
  addi s3, t0, 1
L21:
  xor t0, a5, t2
  or t2, t1, s2
  slt t2, t2, t0
  srai a5, s3, 11
  mulhsu a5, a2, s2
  xori t1, a1, -584
  sh a2, 4(gp)
  j L22
  addi s3, a0, 1
L22:
  sw t2, 168(gp)
  lw a2, 84(gp)
  xor a2, s2, a2
  divu a0, a1, a0
  sub a4, a0, t0
  sw a0, 120(gp)
  lw s2, 120(gp)
  sll a4, t2, s3
  sb a3, 161(gp)
  sw a2, 28(s9)
  sll a2, t1, a1
  or a1, s3, t1
  sll t2, a1, a2
  bne a2, a5, L23
  addi a5, a2, -27
  addi t1, s2, 2
  addi s3, t2, -57
L23:
  j L24
  addi s4, a3, 1
L24:
  sw a4, 8(s9)
  .word 0xffffffff
  lw t0, 2(s10)
  slli a2, t2, 20
  mulhu a0, t0, s2
  srl s2, t0, a0
  sub a4, t0, t2
  mulhsu s4, t2, s4
  bne a1, a4, L25
  addi s2, t0, -58
  addi a2, s2, 3
  addi t2, s3, -1
L25:
  slt s3, t2, s4
  sw a0, 36(s9)
  csrrw a5, mscratch, a1
  slt t1, s3, t1
  sltiu a0, a2, 654
  sll a5, t1, a1
  mulhu a0, a4, t1
  bne t2, a0, L26
  addi s3, t2, 11
L26:
  srl t0, a2, a1
  .word 0xffffffff
  lw a1, 2(s10)
  j L27
  addi s2, a0, 1
L27:
  srai t1, a3, 12
  slt t0, a5, t2
  xor a0, s3, a0
  or t0, a0, a3
  sll a2, t1, s3
  sra a5, s3, s3
  mulh t0, a4, t0
  beq s2, a5, L28
  addi a1, s2, -61
  addi a3, s3, 53
  addi a3, a3, -28
L28:
  lw a1, 16(s9)
  and a5, t2, s4
  slt a2, s4, t1
  bgeu s4, s3, L29
  addi s3, t2, 57
L29:
  j L30
  addi a5, a5, 1
L30:
  beq s2, a0, L31
  addi a0, t2, -54
  addi s2, a5, 43
  addi a2, t2, -56
L31:
  lbu a0, 151(gp)
  sra s2, a4, s2
  mulhsu a1, a5, a3
  slti a4, t0, -1062
  slli t1, a0, 8
  srl s4, t0, a0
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

