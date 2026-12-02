  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -505832767
  li a1, 1673760880
  li a2, -1637718070
  li a3, -1794291472
  li a4, -2041292824
  li a5, 100609564
  li t0, -364910805
  li t1, -1078544132
  li t2, -562109951
  li s2, 345036190
  li s3, 1694631043
  li s4, 122702495
  sh a0, 74(gp)
  ori a4, a1, -1256
  j L1
  addi s3, s4, 1
L1:
  lb a1, 196(gp)
  srl t1, s2, s2
  sltiu s4, t1, -1519
  xor a0, a5, s3
  j L2
  addi t2, a3, 1
L2:
  sub t0, a2, s2
  sw a0, 232(gp)
  lw t0, 72(gp)
  lbu a5, 118(gp)
  and t1, a4, t0
  add a5, t2, s2
  lb s3, 249(gp)
  sub s3, s3, s4
  j L3
  addi s2, t0, 1
L3:
  sltiu a4, a4, 563
  xori a4, t2, 1649
  xori t0, a2, 1588
  sltu s3, s2, t2
  and t1, a0, a5
  srl t1, s4, s3
  j L4
  addi a4, s3, 1
L4:
  sw t2, 56(gp)
  add a2, t2, a5
  bne a4, s4, L5
  addi t0, a1, 11
  addi t0, s2, 58
L5:
  sltu t0, s3, s3
  divu s4, s2, a3
  slt a4, s3, s2
  add t1, t1, t0
  sw a0, 88(gp)
  lw t1, 48(gp)
  sw a4, 192(gp)
  lw a5, 60(gp)
  xor s3, a5, t1
  xor a5, a5, s4
  xor t0, a1, a4
  slt s4, t1, a5
  sltiu t1, s4, 171
  srl a2, t1, a2
  sll a4, s3, s4
  sll t0, a1, a4
  add a4, s4, t2
  lb t1, 184(gp)
  add a4, a1, a5
  bne a5, s3, L6
  addi t1, a4, 41
L6:
  sltu a3, s4, a4
  sra s3, s4, s2
  xori a1, a2, -115
  sltiu a2, t1, 488
  sw s4, 84(gp)
  sltu a1, s3, t1
  sw t1, 160(gp)
  lw s4, 24(gp)
  lh a0, 124(gp)
  sra a5, a2, a5
  srl a3, a1, s4
  slt a3, a1, a1
  andi s2, t1, -1838
  j L7
  addi a0, t0, 1
L7:
  sw t0, 188(gp)
  lw t1, 248(gp)
  sltiu t1, a4, -2010
  ori s4, a1, -423
  sub s4, s2, a0
  blt s2, t1, L8
L8:
  rem a5, a0, s2
  sw s3, 8(gp)
  bgeu a2, t0, L9
  addi a2, t2, -19
  addi a1, a3, 39
  addi a2, a3, 24
L9:
  add a0, t1, s4
  sw a1, 76(gp)
  lw a5, 220(gp)
  j L10
  addi s4, t0, 1
L10:
  lhu a2, 248(gp)
  sw s2, 200(gp)
  sra a5, a0, s2
  sw t2, 60(gp)
  lw t0, 188(gp)
  slt s2, s4, a5
  sw a2, 172(gp)
  sw a5, 88(gp)
  lw s4, 128(gp)
  sw t2, 20(gp)
  lw t0, 92(gp)
  sw a1, 12(gp)
  lw a2, 216(gp)
  remu a5, a0, s3
  sltu a4, a1, a5
  slti a5, a0, -1932
  and s3, a5, t1
  slli s4, s4, 5
  sltu t1, a3, t0
  j L11
  addi a5, s4, 1
L11:
  bge t1, a4, L12
  addi a0, t0, 55
  addi s3, t2, 38
  addi s4, a2, -25
L12:
  sra a5, t1, a1
  slti t2, a3, 919
  addi a5, t0, -890
  sub t1, a5, s2
  lh a2, 92(gp)
  srli s3, a3, 23
  lbu s3, 154(gp)
  and a0, a0, a5
  sb t2, 81(gp)
  lh a0, 80(gp)
  ori a4, t2, 1229
  and s3, s4, a3
  sub a3, a1, a4
  andi s2, a3, -585
  remu a4, a0, t0
  xor s2, a3, s3
  sll s2, a2, t2
  j L13
  addi s3, a4, 1
L13:
  lb a1, 140(gp)
  srai s2, a0, 5
  sw a0, 188(gp)
  lw a0, 168(gp)
  slt s2, s4, t2
  sw s2, 104(gp)
  slti s3, a2, 1087
  lhu s2, 190(gp)
  srai a2, a4, 14
  sltiu a4, a1, 1384
  addi a2, t1, 1635
  lb a4, 96(gp)
  mul s2, t1, a2
  lbu s4, 160(gp)
  lbu a0, 88(gp)
  j L14
  addi a0, s4, 1
L14:
  lhu s2, 32(gp)
  lhu s4, 242(gp)
  slti a3, a0, -1827
  mulh t0, s4, a0
  srai s3, a0, 17
  sra a0, a1, a4
  srl s3, s3, a5
  xor a1, a4, a2
  and a1, a5, a0
  or a1, s4, a0
  srl a1, a1, a0
  mul a1, a1, a0
  lhu s3, 210(gp)
  bltu a5, s2, L15
  addi a2, t1, 5
  addi s3, a3, -12
L15:
  sltu t0, a3, a4
  bltu s3, t2, L16
  addi a3, t2, 40
  addi a5, t2, 12
L16:
  sub a4, t2, a5
  sub t1, t2, a1
  sra a3, t2, t2
  bltu a1, t1, L17
  addi a3, t0, 24
L17:
  add s2, a0, a2
  sh a5, 58(gp)
  slt a0, s2, a2
  beq a4, a3, L18
  addi s4, a0, -59
L18:
  add a2, t1, s2
  sra t2, a0, a3
  bgeu a1, s4, L19
  addi t2, a5, -39
  addi t1, s4, 18
L19:
  slli a1, a3, 20
  lbu a3, 162(gp)
  sb a5, 78(gp)
  lh t2, 166(gp)
  bge t0, a0, L20
  addi a0, t1, 40
  addi a5, t1, 5
  addi a4, s3, -48
L20:
  add a3, s3, a4
  sra a5, s3, t0
  mulhsu s2, a2, s3
  and s3, a0, s2
  lhu s3, 46(gp)
  remu s4, a0, s4
  divu t2, s2, t0
  sb s2, 24(gp)
  bge a0, a5, L21
  addi a1, s3, -44
  addi s4, a5, 46
L21:
  andi a2, s4, -164
  sra a5, s3, a2
  sw a1, 152(gp)
  lw s2, 48(gp)
  sw s3, 232(gp)
  lw t0, 180(gp)
  slt a2, a1, a2
  lhu s3, 142(gp)
  xor s2, a2, s3
  sw a1, 200(gp)
  slti a5, a0, 706
  xor s3, a4, t1
  sltu s3, a2, a2
  xor t0, a1, s2
  srl a2, a3, a5
  sra t1, s3, t1
  slt a0, t1, s3
  srai t0, s4, 25
  bge a1, t1, L22
L22:
  blt t0, s3, L23
  addi a0, s4, 15
  addi a5, a5, -15
L23:
  sw t0, 176(gp)
  div s2, s2, a4
  sw a3, 196(gp)
  xor a2, a0, t1
  sra a5, a1, a5
  and a4, a3, s3
  lh a5, 248(gp)
  xor a1, t2, s2
  slt a1, a2, a1
  mulhu a0, a5, a3
  or a4, a0, s3
  slli s3, a5, 17
  andi a3, t0, 1348
  divu t2, t2, t1
  lh a5, 76(gp)
  mulhu s2, a0, a1
  ori a1, s4, 494
  mul a3, a2, a5
  j L24
  addi a5, t2, 1
L24:
  ori t0, s3, -494
  sw s4, 120(gp)
  sltu a2, a5, a1
  sub t2, t2, s2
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

