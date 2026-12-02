  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -162362719
  li a1, -492882411
  li a2, -1286626796
  li a3, 244242815
  li a4, 883457153
  li a5, -737821441
  li t0, -1038046918
  li t1, 1488628704
  li t2, 1782308532
  li s2, 4002066
  li s3, -562439153
  li s4, -871791010
  li s9, 0x40000000
  li s10, 0x1ffffc
  sra a0, a0, a4
  slt a0, a2, s2
  srai a4, a2, 12
  sw a3, 32(gp)
  lw a1, 240(gp)
  sw a1, 176(gp)
  lw t1, 16(gp)
  lhu a1, 80(gp)
  sw a3, 80(gp)
  sw t2, 60(gp)
  lw a5, 168(gp)
  xor t0, t2, a1
  srl t1, a0, a1
  sh a4, 3(s10)
  add s3, t0, a3
  slti a3, a2, -232
  sra s2, a4, a2
  lh s2, 3(s10)
  bltu a4, a4, L1
L1:
  slt a0, a3, a5
  slt t2, a4, a2
  beq a1, a5, L2
L2:
  rem a3, t0, s2
  sw a0, 216(gp)
  lw a2, 92(gp)
  sltu t2, a4, a4
  sub t1, a2, a3
  slt s3, a2, a2
  sub t2, s4, a2
  sub t2, a1, a0
  j L3
  addi a1, a3, 1
L3:
  sra a1, s2, a2
  sw a2, 80(gp)
  or a5, a3, a4
  slti a5, a0, -533
  lbu s3, 122(gp)
  slti t2, t2, 114
  mulh a3, a5, a1
  sltiu a3, t2, -5
  slli a5, s3, 6
  sw a5, 248(gp)
  lw t0, 60(gp)
  lw t1, 2(s10)
  mulhsu s3, a1, a5
  bge s3, t1, L4
L4:
  srl t1, s3, a2
  srai a0, t0, 8
  sw s2, 52(gp)
  lw a1, 232(gp)
  sltiu a1, a0, 1391
  bgeu s3, a2, L5
  addi t2, a2, -27
  addi s2, a2, -22
  addi a1, s2, -28
L5:
  divu a2, a0, t2
  sw t2, 148(gp)
  sra a1, a3, s4
  andi a3, s2, -309
  lb a4, 110(gp)
  slt t2, a4, s3
  blt t1, t2, L6
  addi s4, a3, -59
  addi a4, s4, -22
  addi a2, a0, -62
L6:
  slti s2, t2, -210
  ebreak
  sw a5, 0(s9)
  ebreak
  sw t1, 0(s9)
  lhu a0, 194(gp)
  j L7
  addi a5, s4, 1
L7:
  sltiu s2, a5, -1800
  slt a3, s4, a5
  sltu a0, a2, a5
  j L8
  addi a2, t0, 1
L8:
  sub s2, t0, s3
  slt a2, s2, s4
  lhu a4, 214(gp)
  sltu a3, t1, s3
  sw t1, 60(gp)
  lw t2, 20(gp)
  lh a1, 3(s9)
  sltu a4, a0, t0
  sltiu s3, s3, -2024
  sub a3, a2, s2
  sltu a0, s3, a3
  sub t0, t0, a5
  blt a5, t1, L9
  addi s3, s3, -10
L9:
  mulh a5, a1, a4
  sll t0, s2, s3
  lhu s4, 82(gp)
  j L10
  addi a3, t1, 1
L10:
  bltu t1, t0, L11
  addi s4, a2, 26
  addi a1, s2, -52
L11:
  addi a5, a4, -533
  sll a2, s2, a2
  sh a1, 14(gp)
  slt s2, a4, s3
  sw t1, 164(gp)
  lw a3, 8(gp)
  srli s2, t0, 0
  lh s4, 244(gp)
  sltiu s3, t1, 1497
  bltu a2, s2, L12
  addi a0, t0, 22
  addi a3, s3, -53
L12:
  or s4, a4, a1
  sltiu a1, t1, -859
  srli t2, s3, 27
  slti a4, s2, -1860
  xor a1, s4, a4
  ebreak
  sw a3, 0(s9)
  blt a0, t1, L13
L13:
  slt t2, a3, s3
  slli t1, s4, 26
  and t0, s3, a5
  remu a2, s2, a1
  lb t1, 233(gp)
  sh a2, 232(gp)
  sw a0, 104(gp)
  lw a4, 200(gp)
  lh a5, 188(gp)
  ecall
  xori t0, t0, 1749
  lb t1, 11(gp)
  rem a5, a1, a1
  slt a3, t2, a2
  slt a5, s2, t0
  andi s3, s4, 1678
  slt t1, s2, a1
  remu s2, s2, s4
  add t0, a2, s4
  sw a4, 172(gp)
  lw t2, 240(gp)
  .word 0xffffffff
  xor t0, a2, a5
  sub a2, t2, t0
  ori a3, t2, 1940
  or a5, a0, a5
  sra t1, a3, s4
  j L14
  addi s2, t0, 1
L14:
  ecall
  sw s2, 152(gp)
  sltu a4, s3, s4
  mulhsu a4, s3, a3
  remu t1, a5, s2
  bge a2, s4, L15
L15:
  lh t0, 3(s10)
  sub t2, s2, s3
  slti s3, s3, -1621
  ori t0, t1, 1883
  ebreak
  slt t1, s4, s3
  divu a3, s4, a4
  srl a2, t0, a1
  j L16
  addi s2, a0, 1
L16:
  bge a0, t2, L17
  addi a2, a3, 15
  addi t2, s2, -9
  addi a4, a2, 4
L17:
  sra a4, a4, a4
  slt a1, t0, a1
  srl t0, a0, t2
  xor a0, s2, t1
  lbu a0, 52(gp)
  addi s4, s3, -1202
  sw s2, 176(gp)
  mulhu a4, a0, a1
  slt s4, s3, a4
  csrr a4, 0x5c0
  sra a1, t0, a0
  slt a3, t1, s2
  and a2, s2, a4
  srl a3, a3, s4
  srl a4, a2, a1
  ebreak
  ebreak
  sw a4, 0(s9)
  sw a3, 24(gp)
  lw a5, 228(gp)
  slt a4, s3, a1
  divu a2, t2, s3
  ori s2, s3, -494
  or s2, a3, t2
  sub s3, a4, s2
  and a4, s2, a5
  j L18
  addi a4, s2, 1
L18:
  sw t2, 176(gp)
  sub a1, t1, a0
  slt a5, s3, t1
  csrr a5, 0x5c0
  slt a0, s4, a0
  and a3, a4, a5
  slt t2, a0, s4
  sw a4, 188(gp)
  lw t0, 180(gp)
  mulhu a4, s2, s4
  add a1, a0, a1
  lw t2, 2(s10)
  bltu a1, s2, L19
  addi t1, a0, -42
  addi t1, a5, -42
  addi s4, t0, 29
L19:
  lw a0, 1(s9)
  xor a0, a0, s4
  sltu a5, s4, t2
  bgeu s3, s4, L20
  addi a4, a4, -53
  addi t0, a1, 44
  addi s3, a0, 9
L20:
  and a1, t0, s3
  lb s2, 128(gp)
  bge s4, t0, L21
  addi a4, s4, -55
  addi s2, a0, 59
L21:
  sw a2, 240(gp)
  lw a3, 164(gp)
  lbu t2, 40(gp)
  mulhsu t0, a1, s3
  xor a3, a5, t2
  sub a1, a2, t1
  srl s4, a1, s4
  slli s3, t0, 3
  lbu a0, 194(gp)
  sltu a4, t1, a2
  or t0, s4, a4
  sub s3, s4, s2
  slli a5, t2, 4
  and t2, a2, s2
  sh a0, 46(gp)
  xor s3, a4, t1
  bne s2, a4, L22
  addi s2, s4, 32
  addi a1, a0, -50
  addi t0, t1, 27
L22:
  bne s3, s2, L23
  addi t1, s2, 34
  addi a3, a4, -37
L23:
  sw a5, 56(s9)
  or a3, a4, a1
  or a5, a1, s3
  addi t1, a5, -363
  srl s4, a5, a3
  sltu a1, a4, t0
  remu a4, a2, a4
  srl a4, s2, t2
  add a2, a3, s4
  lw a2, 40(s9)
  sltiu s2, a0, -1531
  lh s4, 204(gp)
  sw a5, 200(gp)
  lw s4, 108(gp)
  sw a3, 92(gp)
  lw s3, 44(gp)
  csrr a2, minstret
  bne a0, s3, L24
  addi s3, s3, 4
  addi a5, s3, -53
L24:
  sw t0, 144(gp)
  sw t0, 104(gp)
  j L25
  addi a4, t1, 1
L25:
  sw s3, 228(gp)
  lw a1, 44(gp)
  sw a2, 68(gp)
  lw s4, 200(gp)
  mulhsu s3, a1, s2
  mulh s4, a3, s2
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

