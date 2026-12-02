  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1598440725
  li a1, -1360764867
  li a2, -1105592581
  li a3, 1490446871
  li a4, 2090400806
  li a5, 1837711619
  li t0, -257070633
  li t1, 835778505
  li t2, -604148629
  li s2, 291520837
  li s3, -167306598
  li s4, 876616034
  li s9, 0x40000000
  li s10, 0x1ffffc
  srai a2, a3, 12
  sw s3, 184(gp)
  andi a1, t1, -1313
  or t1, s3, a0
  sb t1, 250(gp)
  add a0, a0, t1
  sra s2, a1, a0
  sub t0, t1, s4
  slti t2, a3, 1735
  sub a1, t2, t0
  beq a3, a3, L1
  addi s4, a5, 33
  addi a2, a4, -17
  addi t2, a3, -6
L1:
  addi a2, a2, 1358
  mulh s4, s4, s2
  sw t2, 124(gp)
  lhu a2, 158(gp)
  beq a5, a3, L2
  addi a2, a5, 19
  addi a1, a0, -53
  addi t2, t1, 38
L2:
  .2byte 0x0000
  lh s4, 3(s9)
  bge t0, a5, L3
  addi a4, a3, 28
L3:
  sltiu t1, a5, -1596
  addi a2, a4, -1382
  srl s2, s4, a2
  remu t2, a5, a1
  lb s2, 54(gp)
  bne t1, s4, L4
  addi a2, s3, -39
  addi t0, s4, -2
  addi s2, t0, 2
L4:
  slt s3, a4, a5
  sltu a1, s4, a2
  sra a2, a2, a3
  bne a2, a4, L5
  addi a3, t0, 5
  addi a2, t2, -49
  addi a0, s4, -20
L5:
  rem t2, s2, a3
  sll a2, a4, a1
  sll t1, t0, t1
  srli a1, a4, 15
  mulhsu a1, a0, t2
  sltu a5, a4, s3
  bgeu a5, a5, L6
  addi a2, t2, -33
  addi t2, t2, 40
L6:
  lb a1, 31(gp)
  slt t1, a1, a1
  sw a4, 52(s9)
  xor a1, s3, s2
  andi t1, s3, 1877
  lb a4, 2(gp)
  slt a4, t2, s4
  j L7
  addi a1, s3, 1
L7:
  sw t1, 136(gp)
  xori t2, s3, -1183
  sw s3, 184(gp)
  lw t0, 68(gp)
  lh a3, 210(gp)
  and s2, t2, a3
  sra s4, s3, s2
  j L8
  addi a2, a5, 1
L8:
  xor t2, a0, a1
  sub a1, t0, s3
  andi a1, t2, -607
  lhu s2, 116(gp)
  lw t2, 1(s9)
  sll a5, t2, a1
  addi a2, a2, -270
  div s2, s2, a5
  .word 0xffffffff
  lw t1, 2(s10)
  csrr a5, 0x5c0
  sltiu a3, s4, 1890
  ecall
  sra s2, a2, a4
  sub a5, a0, a2
  lh t1, 20(gp)
  sra t1, s3, t1
  slti s4, a1, -111
  sw a5, 36(gp)
  lw t1, 64(gp)
  remu a4, s3, a3
  sra s2, t2, a5
  beq a1, s2, L9
  addi s2, a4, -23
L9:
  beq s4, s2, L10
L10:
  sll a0, s3, s3
  sw t0, 3(s10)
  andi t0, s2, 1566
  sltiu t1, t1, -1571
  c.ebreak
  or a1, s3, t2
  add t1, a3, t0
  lh a3, 234(gp)
  slt t1, t1, s4
  slt t0, a3, a5
  ebreak
  sll s3, t1, a5
  sb a2, 23(gp)
  slt a1, t1, s3
  or t2, t0, s2
  xor a5, a5, a2
  sw t1, 92(gp)
  lw s3, 208(gp)
  srli t2, t1, 4
  addi a1, t1, -419
  sll t0, t0, a2
  bge t1, s4, L11
  addi t1, a2, -8
  addi t2, a0, 55
L11:
  lh a5, 240(gp)
  and a4, t0, s2
  lhu a2, 180(gp)
  srli s3, s2, 26
  sw a4, 52(gp)
  lw a5, 200(gp)
  ebreak
  and t0, a1, t2
  xori a0, t0, -722
  sra a0, a5, s4
  mulhu a5, a3, t1
  csrr a3, minstret
  xor a1, s2, s4
  mulhsu s3, t1, s3
  andi a2, a2, -518
  or s2, t0, a2
  blt s3, a2, L12
  addi s2, a2, -5
  addi t0, a0, -33
L12:
  and a5, a1, t0
  c.ebreak
  add t2, a2, t0
  j L13
  addi s4, a0, 1
L13:
  or a5, a5, a4
  lh a4, 3(s9)
  sw t0, 236(gp)
  lw a1, 204(gp)
  ecall
  j L14
  addi a3, a2, 1
L14:
  sra t0, a1, s2
  rem s4, a0, t1
  c.ebreak
  lbu s4, 210(gp)
  sltiu a4, a4, 33
  add s4, a0, s2
  sll a2, s4, a4
  srl a1, a3, s2
  xor t1, a0, s4
  c.ebreak
  xor s2, t2, s3
  or t0, t2, t1
  xori t2, t0, 319
  sw s4, 160(gp)
  lw a4, 140(gp)
  sb a2, 109(gp)
  remu a0, a3, t2
  sra s2, a5, s2
  csrrw a1, mscratch, t0
  slti a2, t1, -1504
  remu t1, t1, s4
  sh t0, 178(gp)
  and t1, t0, t1
  lw a2, 1(s9)
  .word 0xffffffff
  lw a3, 2(s10)
  srl t0, a0, t2
  srli t0, a0, 22
  sltiu a3, a5, -66
  slti t1, a5, -1728
  sw a5, 180(gp)
  sub s2, t1, s4
  sb s4, 3(gp)
  xori a2, a3, 54
  add t2, a3, s3
  lhu t0, 180(gp)
  xori t0, t0, 1346
  j L15
  addi a2, a2, 1
L15:
  sll a4, t2, t2
  sltiu a0, s2, -1267
  xor a2, t0, s3
  sltu a3, a5, a1
  .word 0xffffffff
  sltiu a4, a5, -403
  mulh a1, s3, t2
  bge t1, t2, L16
  addi a0, s4, -5
  addi a3, t1, 12
  addi s3, a3, 2
L16:
  addi a5, s3, 1670
  sw a4, 124(gp)
  j L17
  addi t1, t2, 1
L17:
  slli t2, a5, 8
  mulhsu t0, s4, s2
  j L18
  addi t0, a1, 1
L18:
  j L19
  addi a3, a0, 1
L19:
  sll a3, t2, a3
  xori a1, t0, 1230
  lb a4, 176(gp)
  sw a0, 176(gp)
  or s2, a4, a5
  or t0, a1, a1
  lbu s2, 181(gp)
  add t2, a5, t1
  xor a0, a1, a1
  sw s4, 188(gp)
  lw s2, 8(gp)
  srli a3, a4, 9
  ebreak
  sw a5, 0(s9)
  xor t2, t0, a2
  bne a5, a2, L20
L20:
  srai a0, s4, 27
  addi a3, t2, 699
  xori a0, a1, -485
  srl a4, t1, s2
  sh t0, 62(gp)
  sra a3, a2, t1
  add t2, t1, a5
  or t1, a1, t2
  xor t2, s3, a1
  j L21
  addi a3, a0, 1
L21:
  sltu s2, a4, t2
  add a2, t2, a3
  addi a3, a5, -1811
  xori t2, t0, -389
  sltiu t0, s4, 1247
  sltiu t1, s2, 1102
  slt t2, a4, a0
  srai s2, s4, 25
  add a0, a2, t2
  srai t1, s4, 16
  bne a0, a5, L22
  addi a3, a3, -39
  addi s3, a5, 3
  addi a3, a2, -31
L22:
  sltu s4, t0, s2
  add a0, s4, s3
  andi t2, a5, -222
  slt a1, s2, s3
  j L23
  addi a1, a0, 1
L23:
  ori s4, a5, 423
  sra a5, a5, a1
  xor a5, a2, t1
  andi a3, a2, 1828
  sw s3, 244(gp)
  sw s4, 164(gp)
  and a3, a4, s4
  bge s2, s3, L24
  addi s4, a3, -6
  addi s4, s2, -49
L24:
  ori a0, a3, -782
  mul t0, a5, a5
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

