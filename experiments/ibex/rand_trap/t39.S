  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 603262263
  li a1, -215295895
  li a2, 394643058
  li a3, 1568446377
  li a4, 1702971843
  li a5, -499990008
  li t0, -1477592561
  li t1, -689814283
  li t2, -1818685531
  li s2, 1232076935
  li s3, 1588868114
  li s4, -1397874628
  li s9, 0x40000000
  li s10, 0x1ffffc
  xori s3, a4, -622
  mulh s3, a5, t1
  xor s4, a3, a3
  and a3, a3, a3
  bltu t1, a0, L1
  addi a1, a0, -28
  addi a2, a0, 32
  addi a4, s3, -45
L1:
  slti a1, t0, 476
  lh a0, 3(s10)
  sub a4, t2, a2
  sra s4, t2, s2
  sltiu a0, t0, -1246
  srl a3, s4, a2
  beq a4, a3, L2
  addi t1, s2, 6
  addi a2, a1, -14
  addi a4, t1, -9
L2:
  slt a3, t1, s4
  and t2, a0, s2
  and a4, a1, a4
  srl t0, s3, t2
  bltu s3, a1, L3
L3:
  sw a4, 228(gp)
  lw t0, 172(gp)
  or a1, s2, a5
  add a2, s3, a4
  mulhu a3, s3, t2
  ori t2, a0, -1461
  and t1, a1, s3
  lw a3, 0(s9)
  ecall
  slt t0, a4, t0
  or s2, a1, s2
  lw s4, 0(s9)
  ecall
  sltu t2, t2, a4
  sw t0, 136(gp)
  addi a1, a4, 499
  mulhsu t1, t1, a5
  j L4
  addi a4, t0, 1
L4:
  ebreak
  sw a1, 0(s9)
  addi a1, t0, -1412
  andi s2, s3, 1472
  andi a1, t2, -1464
  sll s4, t0, a3
  andi t2, a3, 191
  .2byte 0x0000
  sll s2, a2, a2
  addi t1, s2, 1328
  sll a0, s2, s2
  sra s3, a5, a0
  lh a0, 172(gp)
  sub a4, a0, a2
  lhu a4, 220(gp)
  mulhsu a2, t1, a3
  bge a2, a1, L5
  addi a1, t0, -20
L5:
  add t0, a5, a4
  srl a0, a4, s3
  slt a0, s2, a4
  slt s2, a0, a5
  rem t2, s4, a5
  mulhsu a1, t2, a0
  bne a5, t0, L6
  addi a3, a4, -38
L6:
  sw s3, 144(gp)
  lw t0, 56(gp)
  srai a5, a4, 1
  sub a2, s3, a0
  sw t2, 104(gp)
  sra s4, a0, a3
  mulhu s4, t1, a2
  addi t0, a1, -918
  lh a0, 3(s9)
  sh s3, 3(s10)
  ori a2, s4, 2002
  bge s3, s3, L7
  addi s4, s3, 59
L7:
  bltu a3, a2, L8
  addi t1, t2, 33
  addi t0, a1, -8
L8:
  or a0, s3, s2
  srl t0, s3, a3
  ebreak
  xor a5, a3, s4
  xori a5, t0, -262
  lh a2, 3(s9)
  sh s4, 100(gp)
  sh a5, 86(gp)
  ori t2, s2, 1408
  j L9
  addi a2, a4, 1
L9:
  lhu s3, 178(gp)
  csrr t2, 0x5c0
  and s3, t2, a5
  slt a0, s2, s3
  slti a2, a1, 1442
  sltu s4, a4, a2
  sltu s3, a2, s2
  csrrw t2, mscratch, t1
  sltu a4, a2, a1
  j L10
  addi t1, a5, 1
L10:
  bge t0, a1, L11
  addi s2, t1, 61
L11:
  sltu a4, t1, s4
  srai s3, t2, 2
  sw a4, 24(gp)
  sll a4, a2, s4
  srli a4, t0, 17
  and a2, a4, s3
  srli a4, t0, 11
  sw s4, 192(gp)
  lw t0, 160(gp)
  or a0, a0, a1
  or s2, s4, t0
  sll a5, s4, t1
  csrr s3, minstret
  sll s3, t0, a2
  ebreak
  lhu t2, 196(gp)
  csrr t1, minstret
  remu s4, t2, a0
  mul s2, a1, a1
  mulhu s2, t2, a4
  sw a0, 36(gp)
  lw t2, 204(gp)
  sw a1, 188(gp)
  lw s3, 208(gp)
  sh s3, 3(s10)
  sb t2, 227(gp)
  srl a2, s3, a4
  lh s2, 3(s10)
  lw a4, 1(s9)
  srl s3, t1, a1
  bgeu t2, a0, L12
  addi a5, s3, 21
L12:
  sra t2, a0, a2
  srli a3, a2, 3
  sub a0, a2, t1
  xor s2, a2, a0
  or a4, t0, t2
  sw s3, 28(gp)
  j L13
  addi t2, t1, 1
L13:
  ori a2, t1, 441
  ebreak
  sw t0, 0(s9)
  sltiu a5, s3, 1957
  lb s2, 253(gp)
  sh s3, 3(s10)
  lb s3, 66(gp)
  srli a1, s3, 2
  sub s2, a4, a3
  bltu a2, t2, L14
  addi a5, a3, 49
  addi a2, a4, -4
  addi t2, a1, -25
L14:
  sll a3, s3, t2
  mul a4, a1, a4
  lh a0, 3(s10)
  remu a4, s2, a3
  ori s3, s3, 1275
  srl a4, a3, a3
  bgeu a3, a2, L15
  addi t1, t1, 4
L15:
  add a2, a0, t2
  or a1, a0, t2
  srl t1, t1, a3
  or s2, s3, t1
  mulh s2, a3, t1
  .2byte 0x0000
  sw s4, 240(gp)
  lw s2, 212(gp)
  sra a2, s4, a1
  sltiu s4, s4, 515
  sll s2, a4, t2
  sw t0, 48(gp)
  j L16
  addi a0, t2, 1
L16:
  andi s4, s4, -594
  add a0, a3, a0
  sw s3, 188(gp)
  j L17
  addi s2, s2, 1
L17:
  slt t0, t2, t0
  addi a4, t0, -967
  xor a0, a2, t2
  or t0, a2, a0
  xor a5, t1, t2
  slli a4, t0, 14
  beq a5, t1, L18
  addi s3, t1, -64
L18:
  lbu a1, 29(gp)
  mul t0, a3, s4
  addi s3, s3, 692
  sw a5, 192(gp)
  lw t1, 168(gp)
  slti t0, s3, 1793
  srli a5, t2, 23
  sub s3, t1, a0
  or a3, a5, t0
  xor a4, a3, t1
  j L19
  addi a5, t0, 1
L19:
  andi t2, t2, 1991
  sub a1, a4, a4
  xor t2, s4, t1
  beq t1, a3, L20
  addi a2, a3, -39
  addi s2, s2, -15
L20:
  bgeu a0, s2, L21
  addi s3, a0, 1
  addi a4, s4, 35
L21:
  bgeu a4, a5, L22
  addi a4, a3, 50
L22:
  srai s4, s3, 26
  and s4, t0, s3
  addi t2, a0, 1317
  xori a3, t1, -954
  add t0, a2, t1
  c.ebreak
  div a1, s3, t1
  sub s4, t1, s3
  beq t2, t0, L23
L23:
  ori s4, a3, 196
  divu a3, t1, s2
  lw a1, 0(s9)
  ecall
  blt a2, a0, L24
  addi s3, a4, 46
  addi t2, t1, -31
  addi a4, s4, 39
L24:
  or a1, a3, a1
  srai a4, a2, 6
  lhu a5, 162(gp)
  j L25
  addi a4, s4, 1
L25:
  lhu a5, 116(gp)
  ori t0, t0, 717
  ebreak
  sw t2, 0(s9)
  add s3, a2, a1
  sltu a1, a2, a4
  sltiu a5, t1, 228
  sub s2, a2, a5
  sltiu a5, a3, 1136
  srl s4, a0, a2
  sll s4, a2, a0
  sub t1, a1, t2
  j L26
  addi a0, a3, 1
L26:
  sltiu s2, a5, 32
  lb a1, 127(gp)
  add s3, a3, t2
  srl a4, s4, t0
  bge t2, a0, L27
  addi a1, a4, 27
L27:
  andi t1, a3, 1646
  add a3, a2, t2
  sw s3, 92(gp)
  lhu a5, 172(gp)
  sub a0, a4, a4
  sltu a3, s4, t2
  j L28
  addi t1, s4, 1
L28:
  srli a0, a4, 9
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

