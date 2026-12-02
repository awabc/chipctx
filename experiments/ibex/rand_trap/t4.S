  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1572482216
  li a1, -208684033
  li a2, -833319262
  li a3, -1929777235
  li a4, -905182926
  li a5, -1775115613
  li t0, -471054526
  li t1, -509551534
  li t2, 279853489
  li s2, 1923068708
  li s3, -176288718
  li s4, -1712301824
  li s9, 0x40000000
  sra a5, t2, t0
  bne a5, s2, L1
  addi t0, a1, -42
  addi a0, s4, 11
L1:
  slli a0, t0, 11
  beq a4, t1, L2
  addi s2, a3, -56
L2:
  csrr t1, 0x5c0
  slti t0, a0, 379
  ebreak
  c.ebreak
  srl a2, a4, a4
  add a1, a4, a3
  sltiu a4, s2, -1869
  slt a2, t2, a4
  addi a2, a1, 1042
  srli t2, t1, 28
  srai a4, s3, 15
  j L3
  addi a0, s4, 1
L3:
  bltu s2, a2, L4
  addi t2, a3, -56
L4:
  addi t0, a3, -1165
  sra t1, a1, a1
  or t2, s3, t1
  sltiu a2, t2, 1225
  srli a4, t2, 27
  csrr a3, minstret
  xor a1, s3, s2
  csrrw t2, mscratch, a1
  j L5
  addi a2, a2, 1
L5:
  remu a1, t0, a2
  sw a5, 124(gp)
  sub a2, t2, a4
  slti t2, s2, 669
  csrr a3, minstret
  xori a1, s3, -1730
  add a2, s3, a1
  srl t0, a2, a4
  srl a4, a2, t2
  slt a4, s3, s2
  sh a0, 146(gp)
  andi a2, s4, 1580
  or s4, a2, a5
  lhu a1, 160(gp)
  slli t2, a1, 7
  andi t2, a3, -768
  add s2, s4, s2
  lh t2, 100(gp)
  lbu t1, 33(gp)
  addi s4, s4, 694
  ecall
  sltu a5, s4, t2
  andi a2, a1, -398
  sltiu a4, a3, 1489
  j L6
  addi a0, s2, 1
L6:
  xor t1, a4, a4
  bne a2, a3, L7
  addi a1, a1, -47
  addi a0, a0, 63
  addi a4, t1, -54
L7:
  lw t1, 8(s9)
  csrr s2, minstret
  srl t0, s3, s2
  sub t1, s3, t2
  srl s3, s4, a4
  ori a2, t0, -1993
  csrrw a1, mscratch, a4
  srli a2, a1, 17
  j L8
  addi s2, a1, 1
L8:
  remu a0, a5, s3
  sub a1, a3, a2
  sra t2, a1, a5
  slli a5, s4, 4
  sltu a1, a1, t0
  lh a1, 184(gp)
  j L9
  addi s4, a1, 1
L9:
  ori a1, a4, -706
  slt a3, a1, s4
  lb a4, 158(gp)
  sll t1, s4, t0
  xor a5, a4, s3
  or a2, s3, s3
  or a4, a1, s2
  sltu a1, a1, t0
  sub a5, a4, s2
  ori t1, a3, -754
  add s4, a3, s2
  sll s4, a5, a1
  div a2, a1, s3
  sra a0, t2, a3
  sw a2, 204(gp)
  lw t0, 4(gp)
  sb a0, 188(gp)
  srli t2, a2, 27
  or a0, s4, a1
  sh a2, 80(gp)
  blt a4, t0, L10
L10:
  sw a5, 52(s9)
  slt a2, s2, a3
  srl a4, s4, a4
  lbu a0, 72(gp)
  xori s4, t0, -544
  sltu a2, t2, a2
  mulhu s2, t0, a3
  or s2, s3, t0
  beq a0, a0, L11
  addi s3, t2, -22
  addi a3, t1, -53
L11:
  add a3, t1, s4
  .2byte 0x0000
  srl s2, t0, t0
  sw s4, 56(gp)
  lw a5, 144(gp)
  or s2, s2, t2
  xori a0, a3, -1288
  ori a3, t1, 1091
  sltiu a0, a2, -1674
  sub a3, t0, a0
  sw s3, 212(gp)
  lw a5, 64(gp)
  bltu s2, a4, L12
  addi a5, a4, -52
  addi a2, a3, -14
  addi s2, s4, 59
L12:
  c.ebreak
  sw a5, 40(gp)
  lw a0, 180(gp)
  mulhsu a2, t1, a2
  or a0, t0, t0
  sra a0, s3, s2
  sw a0, 152(gp)
  lw s3, 252(gp)
  sw s3, 112(gp)
  blt t1, a2, L13
  addi t1, t2, -7
  addi a0, a1, 50
L13:
  div a5, s4, a1
  sw a1, 156(gp)
  lw s2, 188(gp)
  sh t0, 218(gp)
  sra s2, a5, t0
  sltiu a5, a1, 135
  sltu a3, t2, s3
  sra a0, a0, a3
  bne a1, a1, L14
  addi a5, a1, 55
L14:
  bge a2, t0, L15
L15:
  sll a4, a2, s2
  bgeu a5, s2, L16
  addi a0, a0, 13
  addi t0, t2, 32
  addi s3, a5, 23
L16:
  sll s3, t0, a2
  sw a2, 84(gp)
  or s2, a4, t2
  blt a2, s2, L17
  addi a5, s3, 28
  addi s4, a0, 5
L17:
  .2byte 0x0000
  mulh t0, a4, s3
  sll a2, a5, s2
  sb a0, 234(gp)
  srai a5, t1, 5
  slli t0, s4, 4
  ebreak
  sb t1, 198(gp)
  blt s4, t1, L18
  addi t1, s2, 47
  addi t0, a0, 23
L18:
  lb t2, 194(gp)
  xor s4, t0, t2
  xor s2, a4, t1
  ecall
  sra t1, s4, t2
  add a4, a3, a4
  csrr a0, 0x5c0
  sw a1, 12(gp)
  lw s3, 16(gp)
  slli a1, s2, 18
  sw a5, 148(gp)
  slli a5, s2, 20
  slt t2, a1, t0
  slli a1, a4, 6
  sltiu a4, a1, -312
  srl t1, a3, a3
  sra s3, t1, s4
  lw a4, 20(s9)
  remu t0, a4, a0
  xor s3, s2, t2
  and s3, s3, t0
  sltu a2, a2, a4
  xor a4, t0, t0
  xori s4, t2, 221
  slt a4, t1, s4
  bgeu s3, a5, L19
  addi a0, a2, 52
L19:
  sra t2, s4, t0
  sw t0, 216(gp)
  beq s2, t0, L20
  addi s3, a2, -42
L20:
  divu t0, s2, t0
  sll s4, a0, s4
  srai a0, a0, 25
  srl a3, a0, t0
  lbu s3, 221(gp)
  j L21
  addi t1, a1, 1
L21:
  div a0, t2, a5
  xor a2, a1, a4
  srli a4, a5, 1
  mul a2, a5, s4
  ecall
  or s3, t0, a1
  xori a3, t1, -2000
  addi s2, a3, -751
  or a2, s2, a3
  j L22
  addi a4, a3, 1
L22:
  sra a1, t2, a4
  andi a5, a2, -1419
  csrrw a5, mscratch, a0
  add t2, a2, a1
  andi t0, t1, -1809
  srai t2, s2, 25
  rem a1, a3, a4
  bne s3, t2, L23
  addi t2, a2, -2
  addi a2, a0, 34
  addi s4, s3, -10
L23:
  sw a4, 140(gp)
  add t2, a4, t0
  srl a0, a5, a3
  sub a1, a4, a5
  lw a5, 36(s9)
  lhu t0, 196(gp)
  sra t1, a5, a4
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

