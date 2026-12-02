  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 219283056
  li a1, -1031036792
  li a2, 1244368470
  li a3, -796133243
  li a4, 1497695825
  li a5, -1544027135
  li t0, -1228296286
  li t1, -1451646058
  li t2, 1968470522
  li s2, 687800106
  li s3, -1744979091
  li s4, -1927879679
  li s9, 0x40000000
  srl t1, a5, s2
  sra t0, a4, s3
  sltu a0, t1, a2
  addi a2, a2, -534
  srai s3, t2, 29
  sll t2, s2, t1
  sra a0, a5, a3
  sll s3, s2, a4
  bge a0, a3, L1
L1:
  sw a5, 16(gp)
  lw a1, 96(gp)
  csrrw t1, mscratch, a0
  sra s4, t2, a3
  lw t0, 20(s9)
  srli a2, s3, 28
  beq a2, a3, L2
  addi a4, s2, -47
  addi a4, a1, 21
  addi a0, t0, -6
L2:
  c.ebreak
  xori a1, s3, -616
  bltu a4, a2, L3
  addi s2, t2, -33
L3:
  bltu a0, a0, L4
  addi a0, a5, -53
L4:
  slt a2, a1, a5
  add s3, a0, s3
  j L5
  addi s4, a3, 1
L5:
  sltu t1, a1, s3
  sll s2, s3, a4
  slli s4, a4, 25
  or a2, a4, a5
  bge s4, a3, L6
  addi s3, a1, -47
L6:
  lbu a3, 242(gp)
  mulhsu a3, t2, a5
  sub a0, a0, a5
  or t1, a0, t2
  sh a1, 68(gp)
  sub a0, s4, s3
  sll s3, a2, t0
  sw a0, 52(s9)
  sra a0, s4, a4
  slli t1, a2, 5
  sltiu a4, s2, -1748
  blt t1, a4, L7
  addi s4, a5, -61
L7:
  mulh t1, t1, s2
  slt s3, t2, s4
  addi a3, a1, -1390
  slti a0, a0, 116
  div a1, a4, a2
  mulh a5, t2, s4
  slt t2, t0, s4
  mulhu a0, s3, s2
  srl s3, t2, a4
  slt t1, s2, s4
  slli a5, s2, 19
  sltu a4, a4, a0
  bgeu a1, a0, L8
  addi t0, a1, 41
L8:
  j L9
  addi a1, a1, 1
L9:
  bltu s3, a4, L10
  addi s4, a4, 55
L10:
  ebreak
  slti s3, a1, -654
  .word 0xffffffff
  andi a5, s4, -755
  or a3, t1, a5
  sub a3, t2, a2
  andi a1, a5, -260
  sltu t2, a0, a4
  slt t0, t0, s4
  lb t0, 19(gp)
  sltiu s4, a1, -1895
  slt s2, s3, t1
  addi a4, a2, 315
  slt s4, t1, s4
  add t1, a4, t1
  .word 0xffffffff
  or a4, a5, s4
  and a4, s2, s2
  sw s3, 64(gp)
  lw a1, 220(gp)
  .word 0xffffffff
  sltu a2, s2, a3
  slli t1, s4, 13
  slti a5, a4, 1167
  sub s3, a4, s4
  srl t2, s4, s4
  addi a2, s4, 73
  remu a3, t1, a1
  div a3, t2, t0
  sll t0, t0, a1
  bne s4, a4, L11
  addi t0, a3, -56
  addi a5, a2, 57
  addi t0, a2, -6
L11:
  and a3, t2, t1
  sltu a0, a2, a4
  sw t0, 48(s9)
  and s3, s2, s3
  srl a2, t0, a5
  srai a4, t0, 26
  sltiu a5, t2, -628
  sra t2, a4, a4
  or s3, a4, a0
  .word 0xffffffff
  sw a4, 220(gp)
  lw a4, 60(gp)
  bgeu t1, a0, L12
  addi a3, t2, -14
L12:
  srai a0, s3, 9
  lbu a4, 201(gp)
  andi t1, a3, 580
  div a1, a1, s3
  ori a2, s3, 752
  sub s2, s3, s3
  srl t1, s4, a3
  sw t1, 140(gp)
  lw s4, 92(gp)
  lh a1, 252(gp)
  j L13
  addi a2, s2, 1
L13:
  sra t2, a0, s3
  xori s2, s2, 1970
  addi t1, t1, 45
  slli s2, a5, 22
  bge a5, a2, L14
  addi a2, a5, 10
  addi t0, a5, 25
  addi s3, s4, -63
L14:
  csrr a2, minstret
  or a3, a5, a4
  xor a4, s2, a2
  ecall
  j L15
  addi a3, s4, 1
L15:
  csrr a1, minstret
  srai s4, s4, 12
  j L16
  addi a1, a5, 1
L16:
  bltu s4, t0, L17
  addi t2, a3, -62
L17:
  sub a0, t0, a4
  blt a3, a2, L18
L18:
  srai s3, a5, 6
  bne a4, a4, L19
L19:
  srl a4, a4, a5
  mul s2, t2, a5
  sll t1, s2, a3
  j L20
  addi s4, a5, 1
L20:
  add s3, a2, t0
  xor a0, a2, a5
  xori t1, t1, 866
  sub t0, a0, t2
  sub s3, a1, a5
  sll s2, s2, t1
  sltiu a0, t2, -1685
  sw s2, 200(gp)
  lw t2, 92(gp)
  srl a2, a3, a4
  slli a1, a3, 29
  srl s3, a4, s3
  sltu a5, a4, t2
  sll a4, a1, s4
  bgeu a0, s2, L21
  addi t2, a0, 14
  addi a3, a1, 3
L21:
  andi s4, a2, -1695
  andi s3, a1, -1007
  or t1, s2, a2
  ecall
  and t0, a2, a5
  xori a2, s4, -1007
  .word 0xffffffff
  bltu t2, s3, L22
  addi a4, t0, -5
  addi a0, a1, 11
  addi a4, a4, -28
L22:
  slt t0, t1, a1
  ecall
  andi s3, a1, -1599
  sra a2, a4, a0
  srl a0, a1, s4
  sll a2, a4, t1
  sw a1, 160(gp)
  addi a4, a4, -757
  j L23
  addi s2, t0, 1
L23:
  add s3, t1, t0
  xor a2, a5, t1
  xor t0, a5, a0
  rem a2, s4, s3
  sll t2, a0, a4
  srai a3, s2, 6
  div t2, a3, a3
  or a0, a1, t1
  mulh s3, a0, a3
  srai a0, s3, 3
  andi a2, a1, -1197
  xori a2, t0, 902
  xor a3, a1, a3
  sltu a1, a0, a1
  sw t2, 236(gp)
  lbu s2, 116(gp)
  and a4, a2, t1
  sw a0, 96(gp)
  lw t1, 200(gp)
  andi a0, t1, 1021
  addi a4, t1, 1675
  xor a5, t0, t0
  csrr s3, minstret
  sll t0, a5, a5
  sltiu s2, s3, -1270
  bge t0, a2, L24
  addi a4, a2, 8
  addi a4, a2, -13
  addi s4, a3, 13
L24:
  and a5, a0, t2
  .word 0xffffffff
  sltu a1, s4, a2
  sltiu a5, t2, 300
  srl a5, a2, a3
  csrr s4, minstret
  sub t2, s3, a3
  or a1, a5, a4
  sw a3, 36(gp)
  lw s4, 32(gp)
  sw a4, 36(s9)
  and a2, s3, a0
  xor a5, a1, s4
  add t0, s4, a1
  sw s2, 152(gp)
  srl t0, a1, t0
  andi a2, t0, 639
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

