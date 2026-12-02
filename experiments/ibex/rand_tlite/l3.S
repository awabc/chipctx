  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1413193731
  li a1, -1322292226
  li a2, -812036143
  li a3, -2066617936
  li a4, 1237372060
  li a5, 857670145
  li t0, 1708472942
  li t1, 979285354
  li t2, 1428653562
  li s2, 1085875737
  li s3, 416699908
  li s4, 1437614844
  li s9, 0x40000000
  li s10, 0x1ffffc
  xori s3, a4, -942
  slt a5, a1, t0
  bne a1, a0, L1
  addi t1, a4, -26
  addi t2, a5, -41
L1:
  srai a2, a1, 18
  j L2
  addi t2, a2, 1
L2:
  sw t2, 60(gp)
  mulh a2, a4, s3
  lbu t0, 67(gp)
  sltu a1, a4, a1
  sw s2, 156(gp)
  lw t2, 140(gp)
  mul s4, a4, a4
  div s3, t1, t0
  mulh s4, s3, t2
  srl s2, t2, a2
  .2byte 0x0000
  add s3, a3, t2
  slli a5, a0, 29
  or t1, a2, a2
  addi s3, s3, -886
  sra t0, a5, a0
  sll a0, t1, t1
  and s4, a4, s2
  mulh t1, s3, s2
  add a5, t2, a2
  sll t0, s3, a0
  add s2, t0, s3
  addi a0, a5, -1563
  slt a0, s3, a2
  ecall
  sltu a4, a1, a3
  j L3
  addi a4, t1, 1
L3:
  ori a4, a0, -1144
  csrr a2, 0x5c0
  slti t2, a3, -1318
  sb s4, 77(gp)
  srl s4, s4, a0
  sltu a3, t1, s4
  addi a3, t0, 556
  div a3, a3, s3
  mulhsu a2, a5, a3
  ecall
  ebreak
  csrrw t2, mscratch, a3
  .2byte 0x0000
  lb a4, 145(gp)
  xor s2, s3, a3
  bgeu a3, s2, L4
  addi a4, a5, -29
L4:
  j L5
  addi t0, s2, 1
L5:
  j L6
  addi a5, a2, 1
L6:
  sub a2, a0, a2
  c.ebreak
  slti t1, a4, -1746
  bne t2, a5, L7
  addi a3, a1, -21
L7:
  lh a3, 202(gp)
  sub t2, a2, s3
  div a1, s3, t2
  mulh a5, s2, t1
  sw s2, 216(gp)
  lw a0, 88(gp)
  csrr a4, minstret
  slli a0, a4, 22
  xor s3, t0, a2
  bgeu t2, t1, L8
  addi a2, t1, 34
L8:
  sw s4, 144(gp)
  lw t1, 12(gp)
  csrrw a5, mscratch, a3
  sw s4, 232(gp)
  sltu a1, a4, t2
  add s3, a2, a5
  sltu s4, s2, s4
  addi a5, a3, -569
  slt a2, s3, a3
  or a3, t1, a0
  mul t1, a1, t2
  or a1, t2, t2
  lh s2, 66(gp)
  ecall
  lhu a2, 28(gp)
  ebreak
  slt a3, a1, t1
  bgeu a0, s3, L9
  addi a5, a0, 33
  addi a0, t0, -58
L9:
  add t1, s4, t0
  sub s4, a3, a4
  sw a1, 208(gp)
  lw s4, 188(gp)
  addi s4, a5, -1412
  mulhu a4, a2, a1
  srli a3, t0, 0
  sll t2, a3, t0
  divu a1, a4, s2
  sll a5, s2, s4
  bge a2, a2, L10
  addi t1, t1, -31
  addi a0, a5, 32
  addi t1, s3, 63
L10:
  add t0, t2, t2
  bltu s4, a4, L11
  addi a3, a3, 46
  addi a0, a5, 0
L11:
  or t0, a1, a2
  slt a3, s4, t2
  mul t0, a2, t2
  sw t0, 152(gp)
  sw s2, 204(gp)
  lw s4, 188(gp)
  srl a4, a1, t0
  bge a1, s3, L12
  addi a3, a4, 50
  addi a0, a4, -22
  addi a0, a3, 57
L12:
  sltu a5, a5, s3
  sw t1, 100(gp)
  lw a1, 48(gp)
  ecall
  lh a5, 2(gp)
  sb a0, 207(gp)
  bltu s3, a3, L13
L13:
  slli a1, t2, 18
  lb t2, 109(gp)
  slli s2, s3, 11
  xor t0, a3, a3
  sltu a3, t2, s3
  sra a3, a1, t2
  bge a3, s4, L14
  addi a2, s2, -62
  addi s3, t1, 19
L14:
  srl s4, s3, a5
  xor a5, a0, a5
  sltu a5, t1, t0
  sub s3, t1, s4
  sh a0, 136(gp)
  beq a1, t1, L15
  addi s2, t0, 10
L15:
  j L16
  addi t0, s2, 1
L16:
  sh t1, 100(gp)
  add s2, t1, a2
  add t1, t2, a0
  sh s4, 46(gp)
  .2byte 0x0000
  sltu s3, s4, t0
  sw a2, 12(gp)
  lw a4, 36(gp)
  and a3, s3, a3
  sub a0, a4, a3
  slt a4, s4, a1
  and a2, a4, s3
  sh t1, 174(gp)
  sub a0, s2, a0
  ecall
  ebreak
  addi a1, s3, 583
  sw a2, 208(gp)
  lw a5, 252(gp)
  bne a0, a3, L17
L17:
  slt s4, t1, t2
  xor a1, a2, t1
  .2byte 0x0000
  and s3, t1, a1
  srl a3, s2, a3
  ebreak
  lh t0, 136(gp)
  beq t2, t2, L18
  addi a4, t2, -11
  addi a5, s2, 40
  addi t2, t2, -22
L18:
  srl a5, s3, a2
  andi a0, a4, 632
  xor a4, t2, s3
  sltu t1, t0, a4
  mulhu t0, t0, a2
  and a1, s4, a5
  .2byte 0x0000
  ebreak
  .word 0xffffffff
  csrr a1, minstret
  lhu a3, 72(gp)
  sltu s2, a5, t1
  lb a5, 64(gp)
  sltu s4, s3, a4
  addi s2, t0, -1907
  blt a1, s3, L19
  addi s2, a3, -8
  addi a1, a5, 49
L19:
  divu a3, a3, s3
  sra a3, s2, s3
  sb a4, 101(gp)
  sb t2, 229(gp)
  sltu a3, a1, a3
  sra a3, t0, t2
  sll a0, t0, a3
  sw a0, 208(gp)
  lw a2, 236(gp)
  sra a1, t2, a4
  j L20
  addi a5, s2, 1
L20:
  or a2, a2, a4
  xori a0, a2, 211
  xor a2, a0, a2
  sltu a4, a5, a2
  remu t2, s2, t1
  or t2, a5, s4
  j L21
  addi a4, t0, 1
L21:
  .2byte 0x0000
  slt s2, t2, a4
  sltu a3, a1, t1
  or s4, t2, s2
  sw a5, 60(gp)
  lh t0, 194(gp)
  sltiu s2, s4, 412
  and t0, a3, a5
  divu t1, t0, a1
  lb a2, 145(gp)
  srl a5, t0, s3
  slt t2, a5, a3
  lb t2, 167(gp)
  xori s2, a4, 1712
  j L22
  addi t0, a2, 1
L22:
  sh t1, 42(gp)
  or s2, s2, a0
  and s4, a1, t1
  mulhsu a3, s2, a4
  sltu t0, s4, s2
  j L23
  addi a4, s4, 1
L23:
  and a3, a5, t1
  bgeu s4, t0, L24
  addi a4, a1, 0
  addi a3, a0, -39
L24:
  sub a4, a0, a4
  rem s3, a5, a2
  sll s2, t1, s2
  sw a3, 8(gp)
  lw s4, 56(gp)
  ecall
  ebreak
  sltu s3, s2, a2
  or a5, a1, a0
  srl t0, s2, t0
  sltu a1, a0, a1
  sw s3, 28(gp)
  lw a1, 128(gp)
  slt a2, a5, t2
  lb a5, 65(gp)
  sw a0, 236(gp)
  lw s4, 44(gp)
  addi t2, t2, -1087
  sw a4, 148(gp)
  lw s2, 152(gp)
  sltu t1, a1, a3
  and s4, a1, a4
  srl a0, a4, a4
  slti a4, a5, -949
  slli s4, a1, 29
  slti a1, t2, -1024
  .word 0xffffffff
  csrr a1, minstret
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

