  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -260890472
  li a1, -377946239
  li a2, -1419017175
  li a3, -1111037251
  li a4, 1069616290
  li a5, -384258500
  li t0, 90154692
  li t1, 910885223
  li t2, 712881236
  li s2, -2056923416
  li s3, -1253430065
  li s4, 924444662
  li s9, 0x40000000
  li s10, 0x1ffffc
  andi t1, s4, -1965
  j L1
  addi s2, t1, 1
L1:
  xori s4, a3, -1410
  mulhu a2, a5, s3
  andi a1, s3, -1259
  add t2, s4, a0
  j L2
  addi s2, a0, 1
L2:
  or a5, t2, t1
  slt s3, a0, a3
  csrr a5, 0x5c0
  div s4, a3, a0
  j L3
  addi a0, a3, 1
L3:
  .2byte 0x0000
  srli a1, a4, 25
  lb s4, 66(gp)
  xor s3, s2, a0
  lb a4, 20(gp)
  slt a3, a4, a2
  csrr t1, 0x5c0
  xori s4, a4, -116
  sra s2, a4, t1
  sub s2, s2, a1
  sltu t1, t0, s4
  j L4
  addi s2, a3, 1
L4:
  csrrw t1, mscratch, a1
  sltu a3, a0, a2
  addi a0, s4, 405
  slt t0, a3, t2
  mulh t2, a2, t2
  sltiu a4, a2, -696
  slt s3, t0, t1
  remu t0, s3, t2
  mul a4, a3, t2
  sll s4, a5, a5
  addi a1, s3, -102
  bltu t1, a5, L5
  addi a1, a5, 39
  addi t0, a4, -4
  addi t2, a0, 28
L5:
  sltu a5, t2, s4
  sw t2, 76(gp)
  lw a3, 128(gp)
  ecall
  sll a2, a4, a2
  xor t1, s3, t0
  slt t0, s4, a3
  .2byte 0x0000
  addi a4, a2, 515
  sll s3, t2, a5
  sll s2, t1, a2
  slti s2, a2, -1350
  sw s4, 116(gp)
  lw a4, 152(gp)
  lhu t1, 100(gp)
  bge t0, t2, L6
  addi a3, s2, 11
  addi a0, t1, -52
  addi t2, a1, 26
L6:
  slt a1, t2, t0
  j L7
  addi t2, a4, 1
L7:
  xor t2, a2, a1
  addi s4, s4, 325
  or t1, a4, a4
  csrrw s4, mscratch, a0
  slt a2, a3, s4
  sub a1, a2, a0
  sub a1, a0, a4
  xor t0, a3, a4
  mulhsu a1, t2, a4
  lb a2, 48(gp)
  .word 0xffffffff
  srli a5, s2, 16
  sw t0, 8(gp)
  or a5, t1, a0
  sll s2, a1, a1
  and s3, s4, a2
  sll a3, a1, a4
  lh a4, 28(gp)
  srl t0, a1, a5
  bltu a2, s3, L8
L8:
  ebreak
  csrr s4, minstret
  sw s2, 40(gp)
  srl t0, t1, t2
  or a5, a0, a1
  mulh a0, a0, a3
  addi s3, t1, 1517
  mulhsu a5, a2, t0
  j L9
  addi a1, a3, 1
L9:
  sra t1, a5, a4
  c.ebreak
  addi t2, s3, 852
  xor t0, s3, a1
  sb s4, 104(gp)
  sra s4, t0, t1
  srl s3, t0, a1
  sltu t1, a5, a5
  .word 0xffffffff
  sub a5, a0, s3
  divu a0, a5, t2
  addi a1, a3, 1458
  sll a5, a2, t0
  or s4, s3, t2
  or a4, a3, a4
  xor s2, a2, a2
  bge a5, s2, L10
  addi s3, a3, -49
L10:
  addi a2, t0, 1169
  sw t0, 24(gp)
  lw t0, 68(gp)
  ecall
  ebreak
  sll a3, a5, a1
  .2byte 0x0000
  beq a4, t2, L11
  addi a0, a5, -33
L11:
  j L12
  addi a3, a5, 1
L12:
  lhu t2, 162(gp)
  bgeu a1, s2, L13
L13:
  ori a4, t1, -1987
  xor t0, a1, t2
  lb s4, 66(gp)
  and a0, a5, a5
  and t2, s4, t0
  or s2, t1, s4
  sltu s3, a3, a4
  bltu s4, t1, L14
L14:
  and t0, a0, a2
  add s3, s4, t0
  sltiu t2, s4, 49
  sw a4, 28(gp)
  .word 0xffffffff
  csrr s4, minstret
  bgeu s3, a4, L15
  addi t1, a1, -61
  addi a1, s2, -4
  addi t2, a5, 26
L15:
  sb a0, 191(gp)
  slli a3, s4, 12
  blt t1, a0, L16
L16:
  lhu a3, 168(gp)
  sw s3, 248(gp)
  lw a0, 204(gp)
  add a2, a3, s4
  mul a2, a4, a1
  sub a5, a2, s3
  bge s2, a3, L17
L17:
  .2byte 0x0000
  slti s2, a5, -1526
  addi t2, t0, -1287
  .word 0xffffffff
  ori a4, a1, -2014
  sw s2, 136(gp)
  csrrw s4, mscratch, a0
  sll t2, s4, a4
  sw s4, 72(gp)
  sltu a2, s3, a3
  sub t0, t2, a5
  rem a5, a2, t1
  j L18
  addi a5, t0, 1
L18:
  ori s2, s4, 1808
  sub s4, a2, a0
  srl a0, s2, a1
  slt a4, a1, s3
  sb t0, 20(gp)
  lb a5, 15(gp)
  remu s3, t2, a4
  ori a2, a5, 893
  csrrw t2, mscratch, t1
  ecall
  ebreak
  bge s4, t1, L19
  addi s2, a3, 21
  addi s4, t1, 22
  addi a2, a2, -26
L19:
  sll t1, s3, a2
  bne t2, s4, L20
  addi s2, a3, -1
  addi s4, t1, -41
  addi s4, a5, -41
L20:
  or t0, t2, a4
  sltu a3, a3, t2
  slli a0, t1, 22
  srl a4, t0, a1
  mulh s2, s3, s4
  mulhsu s3, t1, a4
  slti a1, t2, -66
  lh t2, 30(gp)
  sltiu s4, a0, 764
  srl t1, t2, a3
  c.ebreak
  bge a4, a5, L21
  addi s4, s3, 15
  addi t2, a5, -12
L21:
  sw a4, 88(gp)
  lw s2, 224(gp)
  j L22
  addi a2, a5, 1
L22:
  and a3, t2, s4
  srl a3, a1, t0
  divu s4, a3, a3
  j L23
  addi t1, t1, 1
L23:
  c.ebreak
  lhu t0, 102(gp)
  beq a2, t1, L24
  addi s3, a1, -64
  addi s4, a0, 31
L24:
  xor s2, a5, a5
  sub s4, s4, s3
  .word 0xffffffff
  csrr a0, minstret
  .word 0xffffffff
  divu a3, a3, a1
  slt s3, a2, a0
  sra t0, t0, a3
  srl a5, a0, a3
  sw s2, 56(gp)
  lw a3, 48(gp)
  add a4, s4, s2
  or a1, a2, a1
  csrr a5, 0x5c0
  csrr s4, 0x5c0
  .2byte 0x0000
  slt a5, a4, a5
  mul a0, s4, t1
  add s3, a3, a0
  j L25
  addi a3, t0, 1
L25:
  sltu a2, a5, a4
  and a3, a4, s2
  lb s2, 227(gp)
  sra a5, a5, t0
  add s2, s2, a4
  j L26
  addi a4, s4, 1
L26:
  srl t0, s3, s3
  srl a4, a2, a0
  div s2, a5, a3
  sub a5, t0, t0
  andi a0, a0, 1872
  or a3, a0, s2
  or t1, a5, a2
  bne a2, s4, L27
L27:
  sw a5, 224(gp)
  lw t0, 168(gp)
  lh t0, 86(gp)
  sb s4, 239(gp)
  slti a4, t2, 228
  .word 0xffffffff
  mulh t0, a5, a2
  lbu a0, 214(gp)
  sh s4, 98(gp)
  and a2, a3, a3
  c.ebreak
  div s3, a0, a5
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

