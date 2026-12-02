  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 677713888
  li a1, -1555565869
  li a2, 1092338111
  li a3, -1073246265
  li a4, 405435129
  li a5, -801180929
  li t0, 385557959
  li t1, 1812399190
  li t2, -1547983950
  li s2, -549368001
  li s3, -1456335745
  li s4, -30084536
  xor a4, a1, a3
  ori a3, a1, 1229
  xor a4, a0, t0
  sltu a3, s2, a1
  or t1, a3, s3
  lb t1, 225(gp)
  sra s2, s2, a0
  slt s4, a1, s3
  srl a4, a0, a3
  xor s4, t2, s2
  sll t0, s3, s3
  j L1
  addi s2, t2, 1
L1:
  srl t0, t0, a2
  lhu t0, 218(gp)
  and a2, a2, a1
  sll t0, a3, a4
  add a2, t1, a1
  sll t2, s2, t2
  and a4, a5, a1
  srl t1, s2, a2
  sw s4, 32(gp)
  lw a0, 80(gp)
  sw s4, 4(gp)
  xor a5, a4, a5
  and t1, a2, a2
  lhu a3, 32(gp)
  slti s2, s4, 1590
  lb t1, 187(gp)
  srl a3, a3, a3
  slti a0, t0, -1236
  sra a0, a1, s2
  sub s4, a4, a3
  xor s4, s4, t1
  srl a1, s4, t1
  mulhu a3, a3, t0
  xori a0, s4, -782
  slti a5, t0, 1045
  remu a1, a3, t0
  j L2
  addi s4, t0, 1
L2:
  lh s2, 154(gp)
  slt a0, a1, a1
  sub a0, a5, s4
  slli s4, s2, 25
  addi a2, t0, -823
  addi t0, t0, 1966
  mulhu a0, t0, t0
  sll t0, s3, a2
  bge s3, t1, L3
  addi a0, a1, -62
  addi a2, s4, -23
  addi a0, a2, 1
L3:
  slt a5, t0, s4
  mulh s4, a4, t0
  blt s4, t1, L4
  addi s2, t0, -46
  addi t1, s3, 2
L4:
  sll a2, t1, a3
  sltiu a2, a0, -1288
  mulhu a3, a0, a5
  blt a2, a4, L5
L5:
  sw a5, 88(gp)
  lw a0, 236(gp)
  blt s2, a5, L6
L6:
  sw t0, 48(gp)
  lw a4, 224(gp)
  xor a3, a0, t0
  xor a2, t1, t2
  sltiu a2, t0, -897
  lb t0, 173(gp)
  bltu t0, a4, L7
  addi t2, a0, -15
  addi a4, a5, -25
  addi a3, a3, 13
L7:
  sb s4, 26(gp)
  xor s2, a3, a4
  bne t1, t2, L8
L8:
  sltu s4, s3, t1
  sll t2, a2, t0
  remu s2, a0, t0
  beq a2, a2, L9
  addi a0, a3, -4
  addi t1, s2, 60
L9:
  add t1, a3, t2
  srli s2, a2, 30
  divu t1, s4, a3
  slt s4, t0, t2
  add a1, t0, a1
  srl t1, a2, a0
  j L10
  addi a2, t0, 1
L10:
  slt a4, a0, s3
  ori a3, t0, -889
  sra a0, s3, a0
  slt t2, a0, a0
  andi a0, a3, 1328
  addi t2, t0, -165
  sltu s3, t2, a3
  lb t0, 198(gp)
  and s2, s3, a2
  xor s2, t2, a1
  sra a5, a2, t1
  lbu a2, 19(gp)
  srl a1, t0, a1
  div a2, a0, s4
  slli s3, t2, 1
  sll t0, a5, t2
  mulhu a0, s3, a3
  j L11
  addi a1, s2, 1
L11:
  bgeu t1, s2, L12
  addi t2, a1, 38
  addi a1, a1, -35
L12:
  mulhu a3, s2, a5
  xor a5, s4, s3
  xor s3, a3, t2
  and a1, t0, s4
  sltu s4, t1, t2
  add t1, s4, t1
  sltu t1, t0, s3
  sll a5, s3, a2
  j L13
  addi a1, a5, 1
L13:
  sra s2, t1, s3
  sub a5, a5, t0
  add t1, a4, t0
  xor a5, s3, s2
  sw a5, 28(gp)
  sb s3, 38(gp)
  remu s4, a2, a0
  lh a5, 176(gp)
  xori a1, a0, -1400
  rem t1, a4, a0
  srl a5, a3, a2
  mul a5, a0, t0
  xori s3, a1, 1225
  sb t1, 141(gp)
  sub t0, t1, s3
  srl s4, s4, t0
  sra t2, t2, a5
  sub a2, a1, t2
  srai a4, t0, 23
  bgeu t1, s4, L14
  addi a3, a3, 40
L14:
  xor a0, a2, t0
  sltiu s3, a4, -356
  sw a5, 120(gp)
  sltiu t2, t2, 1272
  or s3, t2, s3
  bne a4, s4, L15
  addi a5, t1, 49
  addi t1, a3, -39
L15:
  and s3, a1, s4
  xor a0, a3, s4
  srai a2, a1, 29
  slt a5, s4, s2
  sltu a4, a1, s4
  andi a2, a5, 953
  srl a2, t0, s4
  srl a0, t0, a1
  mul a1, a0, s2
  sw t2, 132(gp)
  slti s4, a5, 952
  beq a3, a1, L16
  addi s3, a5, 38
  addi a3, t1, -59
  addi s4, s2, 59
L16:
  sltiu a2, a0, 223
  bgeu s4, s4, L17
L17:
  sw a5, 152(gp)
  lw t0, 60(gp)
  lbu t2, 228(gp)
  srli t1, a4, 28
  and a4, a5, a2
  add s3, a3, a0
  bge a3, t1, L18
  addi s4, s3, 24
  addi a0, s4, 36
  addi a2, t1, 63
L18:
  sb s3, 253(gp)
  lh s3, 104(gp)
  lbu s2, 205(gp)
  srl a4, t2, t0
  lh a5, 194(gp)
  addi t1, a3, -1773
  srl a2, a1, a3
  or a3, t1, a2
  sb s4, 134(gp)
  xori t2, a1, -986
  mulhu t2, a2, a5
  lbu s3, 128(gp)
  mul s2, a0, a0
  xor t0, t2, a4
  xori a4, t1, -596
  srl a0, t1, a3
  bltu a2, a5, L19
L19:
  ori s4, s4, 787
  sll a4, t1, a3
  sra a4, a3, a1
  xor a2, a3, s3
  sll t1, a2, a3
  sb t2, 14(gp)
  sb s3, 130(gp)
  bge s2, a2, L20
  addi a5, a5, 22
L20:
  addi a1, t0, -1960
  bne a3, t1, L21
  addi a2, a3, -17
  addi a4, s3, -11
L21:
  slti t0, a2, -698
  sltu t0, a5, s3
  srl a1, a1, a1
  slt a0, a3, s2
  srl a0, t1, a1
  or a2, t0, t0
  xor a2, a3, t0
  blt s2, a2, L22
L22:
  sltiu t1, t2, -398
  ori t1, s4, 894
  mulh s2, a1, s3
  slli s2, a4, 9
  xori t2, a5, 81
  sub a2, a3, s3
  slt t1, t0, t1
  sb a0, 233(gp)
  sw a3, 32(gp)
  sub a0, a1, t2
  sll a0, t2, a1
  xori s4, s4, 125
  sw a2, 204(gp)
  lw a0, 116(gp)
  sltiu s4, a0, -738
  add a4, s4, t1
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

