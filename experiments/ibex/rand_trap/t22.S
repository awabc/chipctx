  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -344107285
  li a1, -1871436986
  li a2, -932900508
  li a3, -1480219777
  li a4, -610614499
  li a5, 578146758
  li t0, 1630634918
  li t1, 1691130097
  li t2, -201916021
  li s2, 1317266376
  li s3, 1188887802
  li s4, 417791438
  li s9, 0x40000000
  li s10, 0x1ffffc
  add a3, s3, s4
  xori s4, a5, 1076
  andi s3, a3, 977
  lb a4, 90(gp)
  xor s4, a0, a5
  sw a2, 220(gp)
  slti a4, t2, 1368
  and a0, s2, a4
  divu t1, t2, a3
  sw a3, 32(gp)
  lw a4, 24(gp)
  j L1
  addi a1, a1, 1
L1:
  or a4, t0, t2
  and a5, s3, t0
  sw s3, 228(gp)
  lw a5, 240(gp)
  lh a1, 48(gp)
  and a0, a4, a0
  slt t1, a1, a3
  slti a5, a1, -554
  sw a2, 96(gp)
  remu a3, s3, a0
  sub s3, t0, a2
  or a2, a3, t0
  ori a4, a5, -294
  xor a3, a4, a0
  remu s3, a5, a1
  slt s3, s2, t0
  rem a3, t2, a4
  srl t2, t2, s4
  xori t2, s3, -1404
  and t1, a5, s2
  andi t0, t1, -1477
  mulhsu t0, a0, t0
  sltu a0, s4, a1
  sra a4, s3, a4
  sw a4, 132(gp)
  lw a5, 144(gp)
  j L2
  addi a1, a2, 1
L2:
  xor s3, t1, s2
  and s2, s2, a4
  bgeu a4, t2, L3
L3:
  beq s4, a4, L4
  addi t2, a2, -18
  addi s2, s4, -30
L4:
  ori a3, s4, -628
  sltiu a4, s3, -790
  sltu s4, s4, a5
  sll a5, a0, s2
  sb s4, 229(gp)
  add s4, t1, t0
  lb t1, 180(gp)
  slti a4, a3, -1232
  .word 0xffffffff
  remu a1, a1, s2
  bgeu t2, a5, L5
L5:
  j L6
  addi a3, s4, 1
L6:
  bltu s3, a2, L7
  addi a1, s3, 24
L7:
  srai a1, a4, 17
  lw s2, 28(s9)
  lhu s4, 156(gp)
  sub t2, a3, t1
  xor s3, t0, s2
  remu t1, s3, s3
  j L8
  addi s3, s2, 1
L8:
  mul a0, s4, t2
  srli s3, a5, 30
  lh a1, 3(s9)
  or s4, a1, t0
  lhu t1, 22(gp)
  sra a4, t1, a1
  j L9
  addi t0, a2, 1
L9:
  j L10
  addi s4, s4, 1
L10:
  sh t2, 3(s10)
  xori t2, a3, 398
  csrr a1, 0x5c0
  sltu a1, a3, a5
  or a4, a3, a1
  srli t2, s2, 10
  ori t1, a0, 674
  j L11
  addi a1, a0, 1
L11:
  ori a5, s3, 337
  j L12
  addi a1, a0, 1
L12:
  lw a1, 2(s10)
  slt a1, s4, t0
  sub t1, t1, a3
  sw a1, 176(gp)
  lw a4, 248(gp)
  srai a0, a2, 18
  bne s2, s3, L13
  addi t2, t2, 27
L13:
  add a4, a5, a2
  sub t1, s4, t1
  slt a3, a0, t0
  bge a5, t0, L14
  addi a0, t0, -51
  addi a1, a5, -51
L14:
  xori t1, a2, 106
  xor s2, s4, s3
  add a5, a1, a0
  blt s2, a3, L15
  addi t1, t1, -60
L15:
  slli a5, s3, 18
  and t2, a5, s4
  bgeu a0, s3, L16
L16:
  xor a2, a0, s3
  srli a2, a0, 2
  bge a2, a3, L17
  addi s4, a0, -28
  addi a5, t2, -18
  addi a4, s3, -23
L17:
  sll t1, t0, a4
  and a5, t1, a4
  sra s2, a3, s4
  mulhsu a2, a5, s2
  lw t1, 32(s9)
  lb s4, 127(gp)
  sltu a2, a5, t1
  csrr t0, 0x5c0
  andi a3, a2, -1925
  c.ebreak
  sll t1, a3, a5
  blt a3, a3, L18
L18:
  slt a1, a0, a1
  csrrw a5, mscratch, a0
  sltu t1, s4, s2
  ebreak
  sw s3, 0(s9)
  add s4, t1, a3
  sh s3, 3(s10)
  lh a3, 3(s9)
  sll a5, a0, s4
  xor a2, a2, s4
  bgeu s3, a5, L19
  addi a0, t2, 45
  addi t1, s2, -21
L19:
  srl t2, a4, s2
  sub a2, t2, s3
  mulhsu a0, t1, t2
  xor a3, a2, s3
  lw s4, 1(s9)
  divu t2, s3, s2
  sltu a2, t1, a5
  bgeu t0, a2, L20
L20:
  sw a4, 44(s9)
  sw a0, 3(s10)
  sltu a5, s3, a3
  sltu t0, a1, s2
  and a3, a1, a4
  divu t0, s2, t2
  sltu a0, a3, a3
  sra a2, a2, a1
  beq a4, a5, L21
L21:
  sb a2, 221(gp)
  csrr a4, 0x5c0
  slti a0, a1, -162
  srai t2, a2, 21
  sw a1, 116(gp)
  lw a5, 108(gp)
  mulhsu a5, a0, s3
  bgeu a1, s2, L22
L22:
  blt a5, a4, L23
L23:
  ebreak
  sw a1, 0(s9)
  xor s2, s3, a1
  xor s2, a2, s4
  sltu a1, t1, a5
  add a5, a4, s2
  bgeu a3, a1, L24
  addi a1, a0, 47
  addi s2, a1, -30
L24:
  j L25
  addi a0, t0, 1
L25:
  sw a1, 136(gp)
  lw a0, 20(gp)
  andi s4, s3, 1593
  sh s2, 3(s10)
  sub s2, a5, a3
  mul a0, s2, a5
  lb s2, 149(gp)
  srl t0, a1, a0
  or a1, t2, a5
  srl s2, a1, t2
  slt a0, t0, a4
  slt s2, a5, t1
  xor a5, s2, t0
  add t0, a3, a2
  lw t2, 12(s9)
  mulh a1, a5, a1
  csrr a5, 0x5c0
  and a0, a5, a5
  lh t0, 3(s10)
  slt t1, a2, a1
  add s4, a2, t2
  sra a2, a4, a3
  srl s3, s3, a1
  rem a1, t0, a4
  csrr a4, minstret
  add a4, t0, a0
  beq a5, a1, L26
L26:
  bne a4, s3, L27
  addi a1, t0, 29
  addi a3, s4, 42
L27:
  bgeu t2, s3, L28
  addi a3, s2, 7
L28:
  sra a3, a4, a3
  xori s3, a4, 1671
  mul t0, a4, s3
  beq s2, a2, L29
L29:
  slti s3, t2, -1303
  or s4, a3, s2
  and s4, a2, s3
  sh s2, 3(s10)
  j L30
  addi t2, t0, 1
L30:
  and a2, a0, s2
  j L31
  addi t0, a0, 1
L31:
  bne a3, a0, L32
  addi a5, s4, 57
  addi s4, s4, 50
L32:
  sub s4, t0, a3
  .word 0xffffffff
  slt s2, t0, t0
  bgeu t1, a0, L33
  addi s3, a4, 46
L33:
  sh a0, 244(gp)
  slt a5, t0, a0
  sub t2, s2, s3
  sll a1, t2, a0
  mulhu a1, a0, a2
  slt a0, s3, a2
  csrr a1, minstret
  j L34
  addi a1, t2, 1
L34:
  sh a3, 3(s10)
  mul s2, a2, a5
  xor a4, a5, a1
  ecall
  mulhsu a0, s3, t0
  addi s2, t2, 1092
  lhu t2, 2(gp)
  ori a2, a0, -176
  slli s2, s2, 0
  slt s3, a3, t1
  sub a0, a4, s3
  sub a1, s3, t1
  and a5, a3, t0
  sra a0, t2, a1
  sll t0, t1, t0
  bne t1, a3, L35
L35:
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

