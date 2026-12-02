  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 968804687
  li a1, -825155149
  li a2, 1707076360
  li a3, 1995385368
  li a4, -766225350
  li a5, -346990759
  li t0, -1265110519
  li t1, 1012161434
  li t2, -962683621
  li s2, -1498229451
  li s3, -2052687406
  li s4, 146485800
  li s9, 0x40000000
  li s10, 0x1ffffc
  sw a2, 52(gp)
  sw t1, 180(gp)
  bge t1, t2, L1
  addi s2, s2, 1
L1:
  ebreak
  sw a2, 0(s9)
  slti a5, s2, 1922
  slti a5, a2, -15
  sll s3, a1, a4
  sltu s3, t1, a2
  srl a5, t2, s2
  sra t1, t1, a2
  sll t0, s2, a0
  bltu a0, a1, L2
  addi t2, a4, -5
L2:
  add t2, a2, a3
  xor t2, s4, a1
  mulhu a2, s4, a2
  beq t0, s2, L3
L3:
  or s2, s2, a5
  sll s4, a2, a3
  csrr a0, minstret
  j L4
  addi t2, t2, 1
L4:
  bgeu a2, t0, L5
L5:
  bge a3, a4, L6
  addi t2, t1, -8
L6:
  sw a5, 240(gp)
  lw a1, 132(gp)
  slti a4, s4, 380
  xor t0, a5, a3
  sw a2, 0(s9)
  slti t2, a0, -1309
  srl a4, a2, a1
  mul a2, a1, a3
  andi a3, a2, -414
  .word 0xffffffff
  lw a1, 2(s10)
  sltiu a1, s3, -1245
  and s3, s3, s3
  sltu s3, s4, s3
  sll a2, t2, a4
  srl t0, a2, a1
  srli a2, a4, 15
  ori s4, s2, 886
  sra a3, s3, a0
  sll a4, a1, a4
  add s4, a5, t2
  sub t2, s2, a5
  .word 0xffffffff
  lw a5, 2(s10)
  sb a0, 93(gp)
  slt t1, t1, t2
  sra a5, a0, s2
  j L7
  addi a4, s2, 1
L7:
  csrrw a2, mscratch, a4
  sw t2, 3(s10)
  bne a5, a2, L8
  addi t0, a5, -31
  addi a2, a0, 0
L8:
  slli a3, s3, 21
  j L9
  addi t1, a1, 1
L9:
  .word 0xffffffff
  lw t0, 2(s10)
  and a3, a5, t2
  lb a0, 213(gp)
  and t1, a5, a4
  andi t0, s3, 225
  lw t0, 2(s10)
  slti a3, s3, -215
  sll t0, s3, a4
  srl a2, t1, t1
  bge t2, t2, L10
  addi s3, s4, -23
L10:
  bge s3, a4, L11
  addi a5, s3, 50
  addi a0, a4, 58
  addi t1, a2, -23
L11:
  andi t0, a2, -499
  sltu t1, t2, t0
  and t1, s3, a4
  j L12
  addi s3, t0, 1
L12:
  or s3, s3, a0
  j L13
  addi a2, s4, 1
L13:
  xor s4, a5, a5
  sw a1, 28(s9)
  andi s4, s2, 234
  beq t0, a3, L14
  addi a2, t1, -14
  addi a5, s3, 41
  addi s3, t0, 27
L14:
  xor a1, s4, a3
  bne a3, a5, L15
  addi s3, a1, 15
L15:
  blt t0, t0, L16
  addi s2, a4, 37
L16:
  sw a4, 180(gp)
  lb t0, 69(gp)
  slt t1, a0, s3
  sw a0, 136(gp)
  lw s2, 212(gp)
  .word 0xffffffff
  lw a1, 2(s10)
  slti s2, s3, -108
  add s2, s2, a0
  sw s3, 124(gp)
  ecall
  sw a0, 136(gp)
  sll a1, s4, a1
  slti a2, a5, 1618
  sltiu s2, s3, 870
  sltiu t2, s2, 171
  j L17
  addi t2, a4, 1
L17:
  slt a4, a3, a5
  lb a1, 123(gp)
  sll a5, a5, a0
  remu s4, s4, a0
  sltiu t1, s4, -1305
  add t0, a2, a3
  sra a0, s2, a3
  ecall
  lb a5, 13(gp)
  j L18
  addi t2, t0, 1
L18:
  sltu a5, a3, t2
  and a3, t1, s2
  csrr t2, minstret
  xori a4, s2, 1370
  rem a5, a2, s2
  slli t1, t0, 22
  j L19
  addi a0, a2, 1
L19:
  divu a0, t1, a0
  slli t0, s2, 4
  lw t0, 48(s9)
  add a3, t2, s2
  csrr a1, 0x5c0
  xor t1, a2, a3
  sw s2, 168(gp)
  ori a1, t0, 275
  lbu a3, 102(gp)
  sra t0, a0, a5
  lb a1, 201(gp)
  and a2, a5, a5
  xor s4, a5, s4
  srl a4, t1, t2
  sra t2, a4, s4
  j L20
  addi a0, a5, 1
L20:
  or a3, s2, a2
  mulhsu t0, a3, a1
  ebreak
  sll t2, s3, s3
  rem s2, s2, s4
  slt t1, t0, t2
  sub a0, a1, s3
  and s2, a3, t2
  lbu a3, 153(gp)
  j L21
  addi a2, a4, 1
L21:
  xor a5, s2, a1
  sb t1, 127(gp)
  .word 0xffffffff
  lw a4, 2(s10)
  sll t1, a2, a5
  sb t2, 102(gp)
  ori t0, a5, -803
  addi s2, a3, 960
  beq t1, a4, L22
  addi s2, a5, 25
  addi a2, a1, -20
L22:
  sub a4, t0, t2
  csrrw a5, mscratch, s4
  addi a1, a5, -1050
  blt a3, t0, L23
  addi a2, t0, -48
  addi s3, a3, -35
  addi a1, a4, 62
L23:
  mulhu a1, a4, t0
  sub t1, a5, a5
  sw a0, 64(gp)
  lw s2, 252(gp)
  slt s3, s2, a1
  add t1, a1, a4
  bne a3, s3, L24
L24:
  slt t0, t0, s3
  lw a4, 0(s9)
  ecall
  slli t0, t2, 22
  sw t1, 216(gp)
  lw t2, 228(gp)
  add t0, s2, t0
  sra s4, a3, a4
  slti a4, a3, -1919
  mul a4, t2, a0
  lw a4, 20(s9)
  sll a3, t2, s2
  ecall
  sub a5, t2, s2
  sra a2, a5, t2
  j L25
  addi t1, t1, 1
L25:
  sltu t1, a4, t0
  sll s2, a3, a2
  sub t1, a3, a3
  bltu t2, a3, L26
  addi s4, a3, -17
L26:
  sltu t2, s2, a4
  xor a2, a2, s3
  srli s4, s3, 8
  beq a3, s2, L27
L27:
  xor t1, s3, a5
  xor s2, a4, t1
  xori a5, a4, -1974
  bgeu a3, a4, L28
  addi a4, a4, -46
  addi t1, a1, -34
  addi t2, a4, -31
L28:
  sltu a4, t1, t1
  slti t1, a3, -1652
  sltiu a4, s4, -2
  lw a4, 1(s9)
  sh a2, 3(s10)
  c.ebreak
  srl t2, a3, a5
  srli s4, a2, 12
  srl t0, a2, s2
  lh t2, 248(gp)
  csrr a3, minstret
  sw s2, 156(gp)
  blt a0, s3, L29
  addi t2, s3, -31
L29:
  sw t2, 56(gp)
  sltu s4, a4, a0
  sltu a1, a3, a0
  mulhu t0, a0, s4
  beq t1, a0, L30
  addi t0, t2, 60
L30:
  sb a4, 175(gp)
  lh t2, 184(gp)
  lh s4, 104(gp)
  sb t2, 92(gp)
  sra t1, a2, s3
  sh s2, 110(gp)
  xor a5, a2, s4
  lh a1, 242(gp)
  j L31
  addi t2, s4, 1
L31:
  sltiu s4, a4, 1329
  sw s4, 4(gp)
  lw t1, 28(gp)
  bge s2, s2, L32
  addi s4, t1, 20
  addi t1, t2, -50
L32:
  j L33
  addi a1, t1, 1
L33:
  beq a2, a1, L34
  addi a3, s3, 24
  addi a0, t2, -56
  addi a2, t2, 6
L34:
  xor s4, a3, t1
  sw a2, 212(gp)
  lw a0, 160(gp)
  sub a5, t0, a5
  bltu s2, s3, L35
L35:
  .word 0xffffffff
  lw a1, 2(s10)
  sltu t0, t2, s2
  bne s3, a5, L36
  addi t0, s2, -12
L36:
  mulhsu a2, a1, a0
  or a1, s3, s3
  slt s3, s3, a5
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

