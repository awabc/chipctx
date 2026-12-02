  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -962284303
  li a1, -801273061
  li a2, -1053575418
  li a3, 2021308914
  li a4, 1328033261
  li a5, -964856429
  li t0, 231827658
  li t1, -1998295108
  li t2, -1960372464
  li s2, -48674468
  li s3, -1576538231
  li s4, -1045772734
  li s9, 0x40000000
  li s10, 0x1ffffc
  srai a4, a4, 9
  sw a3, 20(s9)
  xor a3, t1, a2
  sub t1, a0, t0
  bgeu t1, a3, L1
  addi a0, t0, -50
  addi s4, s4, 62
L1:
  and t1, t0, t1
  srl a2, t0, s4
  xor s2, t2, a3
  beq a4, a0, L2
L2:
  sub t0, a0, a1
  sw a0, 116(gp)
  lw a5, 56(gp)
  .word 0xffffffff
  slt a3, t1, a0
  and a4, t0, t2
  mulhsu a1, t1, a4
  slti t2, a3, 938
  mul t1, a3, a4
  sw s4, 140(gp)
  lw t1, 196(gp)
  sb s3, 73(gp)
  xori a0, a1, -1138
  slt s4, a5, a2
  xor s3, a2, a3
  or t2, t1, s3
  bltu s4, s4, L3
  addi s4, a1, -64
  addi a1, a5, -8
  addi t0, a3, -24
L3:
  ori t2, a3, 171
  addi s4, a3, -255
  add s2, t2, t0
  xor a4, s4, s4
  slt a2, s2, a3
  slt a1, t1, s3
  and s3, a5, a3
  ebreak
  sb a4, 136(gp)
  divu s4, t1, a1
  and s3, t0, t1
  divu a2, a5, s2
  add s4, t0, a4
  andi a0, a2, 73
  lh s2, 3(s9)
  sw t2, 100(gp)
  xor s3, a2, a1
  and s2, s4, a5
  lw s2, 0(s9)
  ecall
  bge s3, a0, L4
L4:
  addi s2, a3, -1176
  add a5, a5, a3
  remu t1, a0, t0
  sra t1, t0, t0
  lhu s3, 36(gp)
  sub a2, a1, s4
  slt s2, a4, a4
  bne a2, s3, L5
  addi t0, s2, 23
  addi a0, a2, -27
  addi t0, t2, -9
L5:
  sub t0, a1, a5
  lh t0, 94(gp)
  mulhsu a5, a4, a5
  addi a1, t0, -1867
  xor t0, s4, a0
  mulh a4, a5, a4
  xor s3, t2, a5
  addi a2, t2, 1309
  divu s2, a0, t0
  sub t1, a1, a5
  xori s3, s4, -397
  xor a5, t0, t2
  mul a1, s4, a0
  and a4, a1, s3
  xor s3, a2, s2
  and a5, t1, a2
  beq t1, a3, L6
L6:
  ebreak
  srl a1, a4, t0
  sltu a4, a5, a4
  j L7
  addi a2, t2, 1
L7:
  mulhu s4, a5, t0
  srli a1, t2, 16
  slt a2, a1, a3
  srl a2, a3, t1
  srl s2, a0, a5
  sw t1, 128(gp)
  lw t1, 76(gp)
  lw a5, 4(s9)
  slli s3, a4, 19
  sra a2, t1, a3
  c.ebreak
  and t0, t0, a5
  srli t1, a0, 7
  srl a1, a3, t0
  sltiu s3, a4, 1939
  sh t1, 132(gp)
  ori t1, t1, 1198
  sll a3, s2, a0
  addi t0, a1, -795
  lbu a1, 196(gp)
  lh t2, 3(s10)
  blt t2, t1, L8
  addi a0, t2, -9
  addi s2, a4, 52
  addi t0, s2, -24
L8:
  sra a5, a4, a3
  slti s2, t2, 787
  addi a5, t2, -744
  sh a4, 3(s10)
  addi t2, s2, 947
  sltu s3, s2, s3
  or t0, a1, t0
  bge s2, s3, L9
  addi t0, a2, -53
  addi t1, a2, 3
  addi a0, t2, 0
L9:
  xori s2, a0, 1861
  c.ebreak
  and t2, a4, a0
  slt s3, a1, a2
  xor s4, t0, t2
  or t0, s4, t0
  bgeu t2, a2, L10
  addi t1, t2, -3
L10:
  lw s4, 1(s9)
  add a3, a5, t0
  slt a2, t2, a0
  slli a0, a5, 0
  sra s3, s4, a3
  bltu a1, a4, L11
  addi a5, t1, -13
  addi s2, a3, 21
  addi s4, t0, -12
L11:
  rem a4, s2, a2
  slli a5, t2, 10
  srl a4, a3, a0
  sub a1, s3, s4
  xor a0, s4, s3
  mul s2, a0, s4
  remu t1, t1, t2
  sltu a1, a1, t0
  add s4, s3, a0
  slti t2, a4, -1827
  csrrw a5, mscratch, s2
  xor a3, s2, a2
  sw a2, 72(gp)
  lw a4, 60(gp)
  slti a5, s2, -1519
  sw a1, 148(gp)
  add t1, s4, s3
  slt a4, a4, t1
  or s3, a3, a5
  mulhu a4, a1, a3
  lw a1, 1(s9)
  sub s4, a1, a1
  srl t1, a2, s4
  lw t2, 2(s10)
  slti a3, s3, 759
  srl a4, s4, t2
  and a2, s3, a3
  lb a2, 140(gp)
  remu s2, a0, a2
  xor a3, t2, a3
  sll s2, a3, a0
  j L12
  addi t2, s2, 1
L12:
  sra a1, a0, t0
  sltu t2, s3, a4
  lh a0, 0(gp)
  xor a1, a3, s3
  sw s4, 100(gp)
  lw a1, 48(gp)
  rem t1, a3, a0
  blt t2, t0, L13
  addi a3, s2, 42
  addi a2, s3, 30
  addi a4, a3, -64
L13:
  sltu t2, a5, a2
  srai a0, s3, 22
  sw s3, 180(gp)
  sub t1, s4, t0
  sw s3, 220(gp)
  lw t0, 8(gp)
  ori a3, t2, -560
  j L14
  addi t2, s2, 1
L14:
  lbu a4, 188(gp)
  xor a0, t0, a3
  srl a0, t1, s2
  srai a3, a4, 6
  sll a3, s3, a3
  beq s4, t2, L15
  addi t0, s4, -13
L15:
  lb s3, 4(gp)
  lbu s4, 204(gp)
  or a3, a1, s3
  remu a1, a1, a4
  slli a1, t0, 6
  bne s2, a4, L16
  addi t0, a4, -22
  addi a4, t2, -35
L16:
  bltu a0, s2, L17
  addi a3, s4, 38
  addi a5, s2, -38
L17:
  lh t0, 120(gp)
  sra s2, t0, a2
  slli a0, s4, 18
  sw s4, 48(gp)
  sw a0, 128(gp)
  bne s3, a2, L18
  addi a1, a4, -5
  addi a0, s2, 24
L18:
  bltu a1, s4, L19
  addi t1, a2, 54
  addi s4, t1, 1
  addi s3, t2, 51
L19:
  xor a2, t1, a5
  sra s4, s2, a2
  or t1, t1, a5
  sw s4, 52(gp)
  lw s4, 140(gp)
  or t0, t2, a2
  sltiu s4, a2, -805
  sll s4, s2, a3
  sra t2, s2, a1
  andi s2, t0, -662
  sw t0, 220(gp)
  csrr s3, 0x5c0
  sra a5, a4, t0
  sltu a4, t1, s3
  xor t0, a5, s2
  sub a4, a5, t0
  j L20
  addi a2, t0, 1
L20:
  srl s2, s3, a2
  sw t0, 28(s9)
  srl t2, a2, s3
  slli s3, s2, 18
  addi s3, t2, -1704
  add a1, s4, a0
  sw s2, 3(s10)
  sw a1, 176(gp)
  lw a5, 156(gp)
  srli a0, t0, 18
  mulhu t2, a5, t1
  slt s4, t1, a4
  mul t2, t0, t1
  sub a3, a1, t0
  slt s3, a4, t0
  slti t2, s3, -832
  slli t0, a3, 13
  sltu t0, t1, t0
  and a5, a1, a2
  sltiu t0, a4, -1120
  sb a0, 172(gp)
  or t1, t0, a4
  or t1, a3, s3
  xori t2, a1, 38
  mulhsu t1, a5, s3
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

