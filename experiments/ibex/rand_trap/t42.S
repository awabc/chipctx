  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1628726713
  li a1, 359201192
  li a2, -1846346433
  li a3, 1088487250
  li a4, 79148482
  li a5, 190840361
  li t0, 1181113782
  li t1, 1132515825
  li t2, 1340204546
  li s2, 2054770460
  li s3, 343608271
  li s4, 1371876654
  li s9, 0x40000000
  li s10, 0x1ffffc
  sltu a4, s2, a1
  slti t0, a4, 1193
  div a2, a4, a1
  sltiu t0, t0, 1635
  beq a0, s3, L1
  addi t1, a0, -46
  addi a2, a0, -34
  addi s4, t1, 3
L1:
  sub a0, t2, a5
  slt a1, t1, s2
  bgeu a1, s4, L2
L2:
  addi a3, s4, -533
  andi s2, s2, 1382
  mulh a5, t1, a4
  xor a2, a3, a1
  xor s2, t2, t2
  xor a4, a3, s4
  sw a1, 60(gp)
  sw a1, 184(gp)
  sltu a5, a2, t2
  div a0, a2, s3
  or a2, t0, t0
  sub a1, a2, t0
  sltu a1, a2, t1
  sub a5, s2, a2
  lh s2, 3(s9)
  csrrw t2, mscratch, t1
  add a3, a5, a3
  sltiu s2, t1, -353
  remu t0, a2, a3
  ebreak
  sra s2, a5, a1
  sltu a3, t2, a1
  slli t2, s2, 19
  ecall
  slli a1, a0, 16
  srl a5, a3, a2
  csrr a4, minstret
  bgeu t0, a1, L3
  addi s3, s4, 42
  addi a3, a4, 57
L3:
  sltu a0, t0, t0
  sltiu a2, a3, -1424
  sll a3, a5, a1
  srl a2, s4, t0
  add a5, a2, s3
  sra a4, t0, t1
  slt a4, t0, a0
  sw a2, 252(gp)
  ecall
  sw s4, 20(s9)
  srl a2, s4, a2
  j L4
  addi t0, s2, 1
L4:
  add a0, t0, t0
  lb a1, 145(gp)
  j L5
  addi a2, a1, 1
L5:
  slli t0, a5, 2
  lbu t0, 38(gp)
  srl s3, s2, a5
  srl a4, a2, a2
  and a2, a5, s2
  sll a0, a0, a0
  or a3, t1, a4
  lb s2, 115(gp)
  add a0, t0, s3
  mul s4, s2, s2
  bge a0, t1, L6
  addi s2, t2, -21
  addi s4, a3, 54
  addi a5, s3, 35
L6:
  addi t0, a5, -1574
  sub t1, a1, s4
  sll t0, a2, s4
  and t1, t0, a3
  add a5, t0, s3
  sra a3, s3, s4
  sll s2, t1, a2
  lhu a3, 56(gp)
  sub t0, a3, s4
  lbu a4, 217(gp)
  sw t0, 172(gp)
  lw t1, 224(gp)
  or a3, a3, a1
  sh t1, 3(s10)
  sw t1, 176(gp)
  lw t2, 248(gp)
  sw a0, 140(gp)
  lbu s2, 142(gp)
  csrrw t0, mscratch, a3
  beq s2, a3, L7
L7:
  or s2, t2, a4
  bne t2, t0, L8
L8:
  bne s2, a4, L9
  addi t0, t0, 35
  addi a1, a2, -31
L9:
  sra a0, a1, t2
  add a0, a3, a1
  csrrw a3, mscratch, a3
  .word 0xffffffff
  srli a2, a3, 11
  sw a1, 188(gp)
  lw a0, 0(gp)
  mulh a5, a3, a0
  lbu s4, 25(gp)
  bltu a0, s3, L10
  addi a1, s4, 12
  addi a5, s2, -18
  addi s2, a3, -6
L10:
  sltiu s2, a5, 977
  j L11
  addi s3, a1, 1
L11:
  ori a4, a5, 997
  xori t1, t0, 641
  sw s3, 216(gp)
  lhu a3, 12(gp)
  lw a4, 2(s10)
  bne a1, a5, L12
  addi s4, a3, 23
  addi a1, a3, -4
L12:
  sw a3, 160(gp)
  or a0, t0, a1
  sw s2, 104(gp)
  sh t0, 3(s10)
  and t2, s2, a2
  or a0, s4, a2
  sw s2, 144(gp)
  lw a2, 236(gp)
  sw a1, 100(gp)
  lw s4, 168(gp)
  srli a4, t1, 24
  mulhu s2, s2, t1
  lw t1, 2(s10)
  bge s4, t0, L13
  addi a0, a2, -63
  addi s3, a3, -44
  addi t0, t1, 7
L13:
  andi a3, a2, -267
  mul a1, a5, t0
  or a3, a1, t2
  sltiu a3, t1, -933
  sll a1, a3, t0
  sw a1, 204(gp)
  sll s4, a3, t0
  sh a5, 3(s10)
  sra t1, t1, s2
  j L14
  addi a5, s3, 1
L14:
  or a5, t1, a0
  srai a0, s3, 25
  lw a0, 2(s10)
  lh a2, 90(gp)
  srl a5, s4, s4
  bne s2, a1, L15
  addi t0, s3, -58
L15:
  andi t0, a1, 1154
  add t2, t1, t0
  j L16
  addi s3, s4, 1
L16:
  or a1, a0, s4
  j L17
  addi a3, a5, 1
L17:
  j L18
  addi t2, s3, 1
L18:
  lh a0, 3(s9)
  sub a5, a4, a0
  sra a3, a0, t2
  xor a3, a2, a1
  ori a2, t0, -658
  sw t2, 100(gp)
  j L19
  addi t1, t1, 1
L19:
  bltu t2, a3, L20
  addi a5, a4, 44
  addi t1, a0, -27
  addi s2, t1, -17
L20:
  andi a3, a2, -1903
  sltiu t2, a3, 2035
  bne s2, a3, L21
  addi a3, a5, -31
  addi t2, s3, 16
L21:
  slt a3, s4, t1
  srl a0, a5, a1
  rem a5, t2, a1
  and a2, a3, t0
  sw a4, 52(gp)
  mul s4, a4, a0
  slt t2, s2, s2
  divu t2, a4, a5
  and a0, t1, a0
  lh a3, 128(gp)
  sw a0, 80(gp)
  andi a1, s3, -282
  j L22
  addi a1, s3, 1
L22:
  ori s2, a5, 494
  sltu t1, s4, a3
  sltiu t0, a0, 1485
  sltu a1, t0, a1
  sll a1, s4, a3
  mulh s2, a2, s2
  slt a0, t1, s3
  .word 0xffffffff
  sh a2, 3(s10)
  bltu a0, s2, L23
  addi a0, s2, 63
L23:
  srai a3, s4, 20
  rem a2, a0, a2
  slti a1, a4, 1448
  lw a1, 24(s9)
  bltu a4, a0, L24
L24:
  lhu s2, 12(gp)
  bgeu t1, s4, L25
  addi s2, t0, 51
  addi a1, a4, -31
  addi a5, a3, -5
L25:
  bne t0, t0, L26
L26:
  sw t0, 100(gp)
  lw a0, 44(gp)
  lw t1, 8(s9)
  mulhsu a2, a1, s3
  xor a0, a1, s4
  slt t0, s2, a5
  sw a2, 64(gp)
  lw a4, 36(gp)
  mulhu s3, a0, a2
  slt a1, a0, t1
  addi s4, a4, -142
  divu a2, s3, a4
  add t0, s3, t0
  sub a3, a3, a5
  addi a1, a0, -837
  sub a2, a4, s4
  sra t1, a2, a0
  xori t1, t0, -1446
  sub s2, a3, a3
  andi a5, a5, -2028
  j L27
  addi a0, a4, 1
L27:
  bltu a2, a2, L28
  addi a1, s4, -58
  addi t2, a3, -62
L28:
  andi s4, a3, -79
  xor s2, t1, a1
  addi s3, s4, -893
  xor a5, s2, a5
  sltu a5, t1, a0
  sltiu a4, a4, 321
  lbu a0, 167(gp)
  lb s4, 228(gp)
  csrr t1, minstret
  sw a4, 3(s10)
  ebreak
  sltu s3, s3, a5
  slt t0, a0, t0
  sltu t0, a2, t0
  sw t0, 188(gp)
  lw t0, 56(gp)
  sra a2, a4, a1
  bgeu t0, s3, L29
L29:
  sw a4, 4(s9)
  sb t2, 58(gp)
  sw a0, 212(gp)
  or a1, a3, t2
  .word 0xffffffff
  j L30
  addi t0, t0, 1
L30:
  sub s4, s4, s4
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

