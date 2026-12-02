  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -2011515827
  li a1, -1310370482
  li a2, -436886887
  li a3, -387796334
  li a4, 1407590239
  li a5, 798903821
  li t0, -467659627
  li t1, -30559892
  li t2, 1821507852
  li s2, 750861878
  li s3, 1884363382
  li s4, -1163003940
  li s9, 0x40000000
  addi a2, a3, -12
  bltu t2, s3, L1
  addi s4, a0, 5
L1:
  j L2
  addi a4, s4, 1
L2:
  slti s3, t1, -898
  j L3
  addi s3, s4, 1
L3:
  or t0, a0, a5
  add s4, s3, a1
  add a2, a2, a4
  sw s3, 12(gp)
  lw t2, 128(gp)
  sra s4, a2, s3
  sub a2, s2, a2
  sll t0, a2, a3
  remu a5, a0, t1
  andi t2, a4, 1703
  sra s4, a2, a5
  mulhu a1, a4, s3
  bgeu a4, s3, L4
  addi a5, t1, 4
L4:
  xor a4, a3, a5
  mul t2, s3, a5
  xor s3, s3, a1
  sw t0, 20(gp)
  lw t0, 80(gp)
  and t2, a2, t0
  lbu t1, 185(gp)
  sltu t0, a5, t2
  sra a1, a0, a0
  slt a5, s4, t0
  and a1, t1, a4
  sltiu t1, t1, -879
  lb t2, 51(gp)
  srl a1, t1, a5
  addi a1, a1, 1271
  blt a5, a0, L5
  addi t1, s3, 61
L5:
  ebreak
  or s2, a2, s3
  sltu a1, a4, a4
  mulhu t0, s2, t0
  and a5, t1, t0
  ori a5, s2, 337
  sltiu a2, a3, 833
  csrr t0, 0x5c0
  j L6
  addi t2, t0, 1
L6:
  sltiu t1, a2, -353
  and t1, a1, s4
  sb s4, 26(gp)
  sltu a3, a4, t0
  slli s2, a1, 29
  j L7
  addi s3, a3, 1
L7:
  xor s3, a4, a4
  csrrw a0, mscratch, t2
  ecall
  beq s3, t1, L8
L8:
  and t0, t2, t1
  ori t2, s2, -48
  slti a5, s4, -253
  lhu a5, 84(gp)
  blt a4, a5, L9
  addi s4, a0, 26
  addi t1, a0, -42
L9:
  bgeu s2, a1, L10
  addi s2, s4, 3
L10:
  sltiu s3, t2, 1972
  sll t2, a4, t2
  blt a2, s3, L11
  addi a0, a5, 4
  addi a1, s2, 4
L11:
  slt t1, a1, s4
  bgeu a2, a0, L12
L12:
  srli a4, s4, 24
  sltu t1, s2, s4
  sub s4, a4, a5
  mulhsu s4, a1, a1
  srai a0, s3, 20
  mulhu a4, a5, s4
  sub a1, t2, a4
  add s4, s4, t2
  sll a4, s3, a2
  slli a1, s2, 11
  andi t2, a5, -1720
  sw a2, 136(gp)
  mulhsu t0, a5, s4
  lhu a0, 138(gp)
  addi a2, t0, -567
  and a3, t1, a3
  and t2, s2, t2
  bne a3, t1, L13
  addi a2, a3, 59
L13:
  slt s2, t1, t2
  sltu s4, a2, a4
  srli a4, a3, 1
  bne s4, a5, L14
  addi s2, a2, 8
L14:
  sw t0, 176(gp)
  lw a5, 4(gp)
  sltu a4, a4, t2
  blt t1, s2, L15
  addi a3, t1, -28
L15:
  sll a4, a5, t0
  sb a4, 221(gp)
  c.ebreak
  c.ebreak
  srl s3, a3, a2
  beq s4, s2, L16
  addi s2, t0, 38
L16:
  sll a5, a2, a1
  and a5, s3, a4
  add s2, t0, t2
  slli a0, a2, 10
  ori a0, t2, 577
  xor t0, t2, a1
  lb s2, 231(gp)
  and t1, a5, t0
  srl s2, a5, t2
  sw t2, 116(gp)
  sw s2, 28(gp)
  lw a0, 132(gp)
  add a0, t0, t1
  c.ebreak
  srl a3, t0, s3
  srl a1, a3, a5
  sw a2, 44(s9)
  and t1, s4, a1
  sltiu a3, s2, -1551
  sll a3, a1, a3
  j L17
  addi a5, a4, 1
L17:
  sra a2, a2, a1
  slt a3, a5, a5
  lh t1, 104(gp)
  srl s4, a0, a5
  beq a0, a0, L18
  addi s2, a5, 32
  addi a0, a5, -32
L18:
  add a5, t2, s4
  and a3, s2, a0
  sll a3, t2, a1
  sub s4, a0, s3
  sw t0, 20(s9)
  sltiu a2, a3, 720
  slti s4, a4, -186
  or a5, s4, s4
  mulh a0, a3, s3
  ori a5, a2, 393
  add s4, s4, t0
  lb s3, 146(gp)
  sltu a3, a1, t0
  sb s3, 172(gp)
  ori s4, s4, 1820
  divu t0, t1, a5
  csrr a4, 0x5c0
  sh s4, 84(gp)
  lbu t0, 93(gp)
  bltu a1, a0, L19
  addi s3, a4, 49
  addi s2, s2, 37
  addi a0, t2, -7
L19:
  sub s3, a5, t1
  slli a1, a1, 31
  and a4, s3, s4
  slli t1, s3, 28
  srli s2, a5, 5
  sra a2, s3, a2
  sb a2, 40(gp)
  sra s2, a5, s4
  srl s3, a0, a1
  sltu s3, a0, a0
  sh t2, 32(gp)
  lw a4, 0(s9)
  csrrw a0, mscratch, a4
  sw a5, 220(gp)
  lw t2, 140(gp)
  slt s2, a3, a5
  sltiu a5, a3, -1849
  sw a1, 24(gp)
  sltu t2, t2, a5
  sll a3, t2, s3
  srl s2, a3, a2
  sub s4, s3, s2
  or a3, t2, s4
  csrr s2, 0x5c0
  slt s3, s3, t1
  sw t2, 236(gp)
  lw a2, 76(gp)
  j L20
  addi s4, a4, 1
L20:
  sra a4, s2, a3
  mul t2, a2, a1
  csrrw a2, mscratch, s3
  sra s4, a5, s4
  sub s3, a2, a3
  sll a1, t2, a0
  sra a4, a5, a2
  addi a0, a2, -598
  sw s2, 80(gp)
  xor t0, a3, s4
  sw a1, 28(s9)
  sw a0, 120(gp)
  and a1, a0, t2
  remu t2, s2, t1
  sub t2, s3, s4
  slt t2, t1, t2
  or a3, s3, t0
  ori a2, t1, -500
  or s3, s4, a2
  sw s3, 164(gp)
  lw a2, 16(gp)
  sra s3, t1, a2
  and a0, t0, a5
  sw t2, 0(s9)
  xor s2, a3, a0
  sw s4, 84(gp)
  blt a4, a4, L21
  addi a0, s2, -16
L21:
  j L22
  addi s2, t1, 1
L22:
  srl t0, a1, a3
  lh a3, 192(gp)
  lw t1, 48(s9)
  sll a0, t1, a1
  sltu t1, s4, a4
  andi a5, a3, -727
  j L23
  addi a3, a2, 1
L23:
  ecall
  mulh t0, s4, t0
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

