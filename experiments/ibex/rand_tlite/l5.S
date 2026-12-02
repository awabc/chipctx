  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1504927165
  li a1, 1478800459
  li a2, -942739513
  li a3, 866088909
  li a4, 620888799
  li a5, -1887671185
  li t0, 952862548
  li t1, 1467031960
  li t2, 1858600742
  li s2, -1076937724
  li s3, -2061947165
  li s4, -943139357
  li s9, 0x40000000
  li s10, 0x1ffffc
  add t0, t2, a4
  slti a4, a4, -1457
  ori s4, s2, 238
  add a2, s2, s3
  mulh s2, a5, s2
  xori t2, t2, -1375
  sw a5, 116(gp)
  lw t0, 68(gp)
  sw s3, 192(gp)
  lw t2, 92(gp)
  addi a0, a4, 1694
  slli a1, t2, 2
  sra s4, s3, t2
  ecall
  ecall
  ebreak
  srl a1, s3, a2
  mul a5, a2, s2
  csrr t0, minstret
  xor t2, t2, t0
  sltiu t2, a1, 753
  sll a3, s4, t1
  and t0, a1, a4
  or a3, a1, t2
  srai a3, a3, 17
  xor s2, a1, a5
  sw a1, 196(gp)
  lw a1, 248(gp)
  sll t2, t2, t2
  csrr a5, minstret
  sra a4, a1, a3
  blt a4, a5, L1
L1:
  sll s3, a1, a5
  sra a3, a3, a1
  mulhu s4, s4, s2
  csrr s3, minstret
  sw s2, 192(gp)
  blt a1, s2, L2
  addi t2, s2, 63
  addi t2, a2, -13
  addi a5, a5, 38
L2:
  add t0, t1, a4
  xor t1, a2, a2
  sb a3, 55(gp)
  xor s4, s4, t1
  sw t2, 184(gp)
  bgeu t1, a5, L3
  addi t2, s3, -32
  addi a3, a1, -41
  addi t2, t1, 33
L3:
  sw t2, 152(gp)
  lw t1, 208(gp)
  divu s2, s4, t1
  sra a5, a0, t2
  .word 0xffffffff
  csrr s2, minstret
  ecall
  ebreak
  remu s2, a0, a2
  sltu s3, s2, s3
  slt s2, a4, a0
  sltiu a0, a0, -376
  and t2, s4, t2
  slli s4, t2, 7
  or t2, a2, s3
  ori t2, a3, 827
  slti a4, a1, -1830
  sh a1, 26(gp)
  srai a5, a5, 17
  and t1, a5, a0
  or a1, t1, s3
  j L4
  addi s2, s3, 1
L4:
  and a0, t0, s4
  sw t2, 96(gp)
  add a0, a0, a5
  beq s3, a0, L5
  addi t0, s3, -63
L5:
  slti s4, a3, 118
  j L6
  addi a5, a5, 1
L6:
  andi s2, a4, -1276
  slli s4, a2, 14
  lb s3, 197(gp)
  or a1, a0, a0
  c.ebreak
  bge a1, t0, L7
L7:
  slt t1, t0, a0
  sw a2, 136(gp)
  lw s2, 68(gp)
  lhu s3, 106(gp)
  sw s4, 20(gp)
  or a3, a0, a3
  slli a0, t1, 17
  slt a0, a5, a5
  ori a3, s2, -1922
  add a0, a3, a1
  srli a2, a2, 30
  c.ebreak
  sw a0, 92(gp)
  beq t1, a3, L8
L8:
  sll a5, s2, t0
  j L9
  addi s3, t2, 1
L9:
  or a5, s3, a3
  add t2, a0, s3
  j L10
  addi a3, s2, 1
L10:
  and s4, a3, a0
  j L11
  addi t1, a5, 1
L11:
  mulhu a3, s3, s2
  srli s2, a4, 29
  slli a5, s4, 11
  slt a0, s2, a5
  .2byte 0x0000
  sltu s3, t2, a1
  lh a0, 158(gp)
  srli a0, a1, 4
  lh s4, 138(gp)
  slti t2, t2, -1661
  and a3, a3, t0
  addi t1, a2, 521
  j L12
  addi t2, a3, 1
L12:
  srli a0, s4, 0
  lhu s3, 124(gp)
  ori a5, s2, -29
  slt a0, t0, s2
  andi s3, t2, -1568
  bgeu a1, s3, L13
  addi s3, a2, 32
  addi a5, t1, -58
  addi t0, s4, -10
L13:
  sub s3, a3, t1
  ecall
  sll a4, a5, s2
  sw t1, 56(gp)
  lw a2, 40(gp)
  sub a2, s2, a1
  sltu s3, a4, a3
  j L14
  addi a4, s3, 1
L14:
  divu s4, t0, a4
  j L15
  addi t0, a1, 1
L15:
  j L16
  addi a0, a1, 1
L16:
  or t0, a2, t2
  lb s3, 71(gp)
  sltu a1, t0, a2
  add t2, a0, t2
  sltu t0, a3, s4
  addi a1, a1, 71
  sll t2, t1, s2
  andi t2, a1, 1861
  addi s3, a4, 192
  ori a1, s2, 863
  lhu a0, 202(gp)
  divu t1, a1, t0
  sb t2, 96(gp)
  ori a2, t1, -327
  xor t1, a5, a1
  remu t0, a0, a3
  sltiu t2, s3, 1783
  add s3, a5, a4
  addi a1, a4, 380
  ecall
  ecall
  srli a5, t2, 1
  ori t2, s4, 580
  slt a5, s4, s4
  lh a4, 232(gp)
  beq a4, a3, L17
  addi a2, a1, 6
L17:
  addi s4, a1, 1711
  sra a0, s3, a5
  mul s2, t2, s4
  j L18
  addi a0, a3, 1
L18:
  divu s2, a5, a3
  divu t0, t0, t1
  srli s4, t0, 12
  sh t1, 84(gp)
  sltu a1, s2, s2
  sw s2, 148(gp)
  remu s3, s4, s4
  sltiu a0, s2, -118
  csrr t2, 0x5c0
  srl t0, a3, a4
  csrrw a1, mscratch, a1
  and t0, s2, a0
  remu s4, a5, t2
  ori a1, a2, -1870
  sw a1, 180(gp)
  lw a0, 180(gp)
  and a4, t1, s4
  ecall
  ebreak
  xori a1, a4, -100
  ecall
  ebreak
  slli a1, t1, 17
  srl t1, s2, a3
  add a0, t1, a0
  sub a2, t2, t2
  and t1, s4, s2
  sll t1, a4, t2
  sll s3, t1, s4
  sltu s4, t0, a2
  add a0, a1, a0
  beq t1, s3, L19
  addi s2, a1, -39
  addi a5, a1, 39
L19:
  j L20
  addi a2, s4, 1
L20:
  csrr s4, minstret
  slt a5, a0, a2
  sub s2, a1, s4
  sw s3, 236(gp)
  lw t2, 232(gp)
  slt a5, s2, a3
  sll s4, a5, a5
  bge a3, t1, L21
  addi a2, a2, 11
  addi s3, t0, 36
L21:
  sltiu s2, s3, -460
  j L22
  addi s2, a2, 1
L22:
  sltu a3, t2, t1
  mulhu s2, a0, a4
  slti t1, a1, 1274
  beq t2, s4, L23
  addi a1, s2, -21
  addi s3, a1, 22
L23:
  slt t1, a3, t2
  xori a1, a4, -1575
  srl s2, a3, t0
  beq t2, s2, L24
  addi s2, a3, 51
L24:
  blt a5, a0, L25
L25:
  xori a5, a1, -520
  sll a0, a1, s3
  sh s2, 208(gp)
  slt s2, s4, s4
  sub t2, a0, a1
  lb t0, 126(gp)
  xor t2, s2, a5
  lbu t0, 11(gp)
  sltu a1, a3, s3
  lh a3, 252(gp)
  blt a4, t1, L26
  addi s2, t0, 58
  addi a5, a4, -6
  addi s4, a0, 17
L26:
  andi a2, a2, 891
  sll t1, a0, t2
  csrr a4, minstret
  ori a1, t1, -1473
  add a3, t0, a3
  ecall
  sll s2, s3, t1
  j L27
  addi t2, a1, 1
L27:
  ori t0, a5, 296
  slt a3, a1, s2
  bge s3, s3, L28
  addi t1, a5, 44
  addi a4, s3, 9
  addi s2, a4, -34
L28:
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

