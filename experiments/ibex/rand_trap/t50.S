  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1674790162
  li a1, 1299205567
  li a2, 733104109
  li a3, 650297713
  li a4, 2045673517
  li a5, 385977927
  li t0, 2001172827
  li t1, -59747733
  li t2, 1107774721
  li s2, -898250797
  li s3, -497350879
  li s4, 110000064
  li s9, 0x40000000
  li s10, 0x1ffffc
  srai s3, t2, 24
  sll a2, a2, s3
  sltiu s4, t0, -864
  slt a0, t0, s3
  lh a3, 3(s10)
  bltu s4, a4, L1
  addi s4, a1, 29
  addi s2, a1, -43
  addi t2, t0, 3
L1:
  sll t1, t0, t2
  srl a1, a2, a0
  addi t1, s4, 568
  add a0, s2, a0
  j L2
  addi s4, t0, 1
L2:
  xor a2, a0, a5
  xor a1, a2, a0
  sub s3, a1, t0
  lbu a2, 251(gp)
  lw a0, 0(s9)
  ecall
  slt a1, t1, s2
  add a5, s4, s2
  beq t1, a4, L3
  addi a1, s2, -21
  addi a1, t1, -27
  addi a5, s2, -38
L3:
  sub t1, a4, a2
  slti s4, a0, -1031
  mulhsu t2, s3, a2
  or a4, t1, a4
  addi a4, a0, 585
  mul a5, t0, a1
  srli a1, t0, 31
  bltu a3, a3, L4
  addi a3, a4, 36
  addi t0, s4, 22
  addi a2, a0, 17
L4:
  div s2, s2, t1
  remu t1, t0, t0
  andi t2, a2, 45
  j L5
  addi a2, a3, 1
L5:
  sub t1, s2, a4
  addi t0, a3, 340
  andi t1, a0, 405
  sll s2, t2, a5
  sw t2, 168(gp)
  addi a3, t0, -1477
  bne s4, t2, L6
  addi s2, a2, -6
L6:
  sra t1, a4, a4
  lh a4, 3(s9)
  sra a2, s2, t2
  srli t0, t0, 5
  bne s4, a5, L7
  addi a4, a2, 57
  addi s3, a2, 61
  addi s2, a1, 29
L7:
  j L8
  addi t1, s4, 1
L8:
  sub s4, a5, a1
  xor a4, a4, s4
  slt t2, t0, a3
  mul a5, a1, a2
  xor a2, a3, t2
  sra a3, s2, a0
  addi s4, s3, -1234
  j L9
  addi a0, a3, 1
L9:
  j L10
  addi a5, t2, 1
L10:
  sub s4, a2, t2
  sltu a3, s2, t1
  sw s2, 236(gp)
  lw a0, 32(gp)
  sra a1, a4, t0
  sw t2, 48(gp)
  sub a5, a3, s2
  bgeu a0, s4, L11
L11:
  srl s4, a5, s3
  j L12
  addi t2, a3, 1
L12:
  sub s4, t0, a5
  sb s2, 109(gp)
  sltiu a4, t0, 1285
  xor s4, s2, a0
  or a0, a4, t1
  ebreak
  sw s4, 0(s9)
  sra t2, s3, t0
  beq t0, a4, L13
  addi s4, s3, -48
  addi a0, a5, -45
L13:
  sh a0, 184(gp)
  divu a2, a4, a5
  sll s3, s3, a4
  blt a4, a3, L14
  addi a4, a3, -49
  addi t0, s3, -36
L14:
  sw a3, 104(gp)
  sltu s4, t1, t1
  sll a0, a4, a0
  sra t2, a5, a5
  bne a5, t0, L15
L15:
  rem a3, s2, a5
  csrr t1, minstret
  lb t1, 4(gp)
  sltu t2, a2, t1
  j L16
  addi t1, t0, 1
L16:
  sll a1, s2, a0
  add t2, a2, s2
  .2byte 0x0000
  andi a5, a5, -1554
  andi a1, t1, 944
  rem a3, a1, a3
  beq s2, a5, L17
L17:
  ori a3, a2, 1469
  or a5, t2, a3
  sltu a0, t1, s2
  lh a1, 58(gp)
  addi s3, s2, -767
  bne a0, t2, L18
  addi s4, a1, 0
L18:
  and t1, a5, a1
  j L19
  addi s4, s2, 1
L19:
  sra t0, t0, a5
  slt a1, a3, a5
  slt a1, a1, t2
  c.ebreak
  xor a5, a2, a4
  beq t0, a4, L20
L20:
  addi t0, a2, -873
  lhu s2, 182(gp)
  sra s4, a4, t2
  j L21
  addi a2, s2, 1
L21:
  addi s2, a1, 967
  xori s3, t0, -589
  sw a2, 28(gp)
  lw a1, 28(gp)
  slli a4, a0, 10
  j L22
  addi t0, a3, 1
L22:
  addi s3, a4, -636
  xor a3, s4, a4
  j L23
  addi t0, t0, 1
L23:
  lb a3, 255(gp)
  xor s4, t0, a1
  ecall
  sll a1, a0, a4
  or s4, t1, s3
  sra t0, s2, a5
  slti s4, a1, -1122
  add a1, t1, t1
  andi s4, t0, -1775
  srai a2, a4, 17
  rem a1, t2, a3
  sw a5, 220(gp)
  sw t0, 188(gp)
  csrrw a2, mscratch, t2
  srl s3, t1, a4
  sltu a0, a3, a4
  sub a0, a5, a2
  and s4, s4, a1
  csrrw a1, mscratch, a5
  slti t0, t1, 63
  xori a0, a3, -1031
  lh s4, 0(gp)
  xor a0, a4, a2
  sw s3, 252(gp)
  lw a4, 164(gp)
  j L24
  addi t2, a2, 1
L24:
  ori s4, a2, -175
  slt s4, s3, s2
  slt s3, t2, a0
  add t1, s2, t0
  or s3, a1, t2
  srai s4, t2, 27
  add t0, t0, a2
  srli a3, s3, 21
  or s2, s4, t2
  srli s4, s4, 19
  lw a5, 16(s9)
  sra s2, a1, s3
  addi s3, a0, -610
  or a0, t2, s3
  sw s3, 184(gp)
  lw a3, 100(gp)
  xor a3, a3, s3
  slt t1, a2, t0
  srai t0, a5, 28
  add s3, a0, s2
  bge a3, t0, L25
L25:
  lhu a4, 228(gp)
  j L26
  addi t2, a3, 1
L26:
  slt a0, t2, s4
  sb a4, 194(gp)
  slti a5, a0, -738
  sra s4, a0, s2
  sw t2, 196(gp)
  and a3, a1, s2
  j L27
  addi a5, a2, 1
L27:
  add s3, s3, t1
  sub s4, s4, a2
  sltu a4, a2, t2
  ecall
  sw a3, 220(gp)
  lw s3, 188(gp)
  slti a4, s4, -1261
  srli a3, s4, 23
  sw a5, 168(gp)
  lw a2, 116(gp)
  sll t2, a1, t1
  sw a1, 184(gp)
  lw s3, 144(gp)
  addi t0, s3, -227
  ori t0, a3, 1394
  sub a2, a2, s2
  lh a4, 3(s9)
  .word 0xffffffff
  lw a0, 2(s10)
  sltu a4, s3, a0
  srl t2, a1, a4
  lhu s3, 194(gp)
  .2byte 0x0000
  sltu a0, s2, a5
  lbu a5, 132(gp)
  sw a1, 104(gp)
  sll a0, t1, s4
  slt t2, s2, s2
  bne t0, a1, L28
  addi s2, s3, -10
L28:
  ori t0, t2, 1712
  sltiu t2, a5, 470
  sra a3, t0, a5
  sll t1, a3, s3
  lh s3, 3(s9)
  andi a4, a3, -867
  lb s3, 65(gp)
  addi t0, a0, -440
  or a0, t0, a1
  csrrw a1, mscratch, a0
  sll a5, s4, a4
  sw t1, 148(gp)
  lw a5, 224(gp)
  xori t0, a4, 1841
  srli a2, a2, 12
  sltu s2, t2, a4
  bgeu a1, t0, L29
  addi t0, s4, 14
  addi a0, a5, -38
L29:
  or s3, a4, a5
  sw a2, 3(s10)
  sw s3, 92(gp)
  lw a3, 248(gp)
  j L30
  addi a1, t0, 1
L30:
  sltiu a2, s3, 1186
  srl t2, a1, a3
  bge a2, a4, L31
  addi a3, t1, -9
  addi a4, s2, -56
  addi s3, a3, -3
L31:
  slti a2, t2, 445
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

