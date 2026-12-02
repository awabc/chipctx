  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 598807194
  li a1, 552881705
  li a2, 1317655404
  li a3, -584541535
  li a4, 936391063
  li a5, -636618521
  li t0, -175072295
  li t1, -545551711
  li t2, 1103864417
  li s2, -1229605719
  li s3, 753719885
  li s4, -142739443
  li s9, 0x40000000
  li s10, 0x1ffffc
  add t0, a5, a5
  sb s2, 142(gp)
  sw a0, 172(gp)
  srai s2, a2, 4
  .word 0xffffffff
  j L1
  addi t0, t0, 1
L1:
  xor a1, a5, a5
  sra s3, a0, a0
  srli a3, t0, 3
  addi s3, t2, -1910
  srl s2, a5, s4
  mulhsu a1, a2, a0
  .word 0xffffffff
  csrr a0, minstret
  sltu t2, a3, a0
  xor s4, a1, a3
  sh t0, 218(gp)
  add a1, t0, a0
  addi t1, s3, 1248
  and a2, a5, a5
  bge a0, t1, L2
  addi t0, s2, 53
  addi a2, a1, 50
L2:
  rem s3, t2, a1
  lbu a2, 57(gp)
  sub a0, a0, s2
  srai t1, a3, 9
  slti t1, s3, 1456
  sra a5, s2, t0
  sw t1, 92(gp)
  lw a5, 144(gp)
  sra a0, a1, s4
  sw a1, 248(gp)
  lw t1, 132(gp)
  sra a4, t1, t0
  csrr s3, minstret
  sw t2, 244(gp)
  lw a5, 112(gp)
  sw a1, 248(gp)
  lw s4, 164(gp)
  sltu a0, a1, a3
  lb a3, 160(gp)
  j L3
  addi a1, a3, 1
L3:
  bltu a2, a3, L4
  addi a5, a2, 11
  addi a5, a4, -8
  addi s3, a3, -2
L4:
  xor t0, a2, a0
  beq s2, a2, L5
  addi a5, t1, -30
L5:
  xor s4, t1, s4
  ori s2, t0, -1200
  sra a1, a1, a3
  csrrw a3, mscratch, s3
  srl s3, a2, a4
  addi a1, a2, 1696
  xori t2, s4, -862
  sra s2, t2, a5
  sll s3, a4, s3
  bge t2, a2, L6
  addi a2, a3, -22
L6:
  sltu t1, s4, a3
  bltu a1, t1, L7
L7:
  divu t1, a5, a5
  csrr a3, minstret
  slti a5, t2, 178
  slti a3, t2, 1252
  and a4, s3, a0
  srl s2, a0, t0
  csrrw s4, mscratch, s3
  srai a0, t0, 16
  slt a0, a3, a2
  andi s4, t2, 2035
  srli s4, t2, 13
  and s3, t2, t2
  xor s4, t1, s3
  blt a5, a3, L8
  addi t0, a2, -28
  addi a4, t1, -64
  addi s4, t1, 6
L8:
  sltiu t0, a4, -1293
  slt a5, s4, a5
  sw a2, 100(gp)
  sll a0, a4, a2
  xor t0, a4, a3
  andi t0, a4, 239
  bge a3, s4, L9
  addi a5, t2, -37
  addi a4, t1, -32
L9:
  csrr a1, minstret
  sll s3, a4, s2
  sh t2, 186(gp)
  sltiu a5, t2, -1642
  lb s3, 24(gp)
  sltu s4, a2, a5
  ori s3, s3, -988
  xori a4, a5, 500
  sw a2, 40(gp)
  rem a4, a4, s4
  slt s3, s4, a5
  and a0, s4, a2
  slt a2, t1, a5
  sb a0, 179(gp)
  ori a5, a3, -1985
  lh t0, 24(gp)
  and a3, a0, a1
  blt t1, a1, L10
L10:
  j L11
  addi t1, a2, 1
L11:
  .word 0xffffffff
  csrr t0, minstret
  xori s4, t0, 1766
  mulhu s2, a5, a1
  sw s4, 64(gp)
  lw a4, 116(gp)
  add t0, t0, t1
  .word 0xffffffff
  csrr a1, minstret
  lh s4, 160(gp)
  j L12
  addi a5, t1, 1
L12:
  sub a4, a4, a1
  sb t0, 218(gp)
  sltu a3, a2, t1
  add a0, a0, t1
  sra a5, a3, t2
  slt s4, s2, a2
  srl a5, s3, t1
  sw a3, 188(gp)
  lw a1, 32(gp)
  rem t1, s4, a0
  and s2, t2, a1
  sltu t1, s2, a3
  lhu a2, 248(gp)
  addi s4, s4, -1653
  sra s4, a2, a2
  slt a4, a4, a5
  csrrw t0, mscratch, a4
  add t2, t1, s3
  slli s3, s2, 9
  sll a5, a0, s3
  andi s4, a3, -1987
  sltiu t2, t0, -709
  srl a3, t0, s2
  beq a2, a0, L13
  addi a1, s4, 26
L13:
  sw t2, 164(gp)
  lw t2, 128(gp)
  xor s3, a3, s3
  bne a5, t2, L14
  addi s4, t2, 16
L14:
  slti a1, a0, -748
  mul s2, t1, a3
  sltiu a0, a3, 1730
  sra a2, s3, a1
  or t0, a4, t0
  andi s2, t1, -1258
  slti a5, a0, -209
  ecall
  mulh t1, a4, a5
  sh s2, 90(gp)
  lb a0, 4(gp)
  slli s4, a1, 21
  slt a3, t2, t2
  bne s2, a2, L15
L15:
  add s4, a2, t1
  bgeu a2, a4, L16
L16:
  c.ebreak
  xori a3, a3, 1008
  srl a1, t2, t0
  slti s4, a4, 690
  ecall
  ebreak
  ebreak
  xor a5, a3, s2
  sltu s4, a4, s2
  srli a2, a5, 13
  sra s3, a1, s3
  ori a1, a0, -12
  j L17
  addi s3, s3, 1
L17:
  xori a2, a5, -921
  mulhu t0, s3, a2
  lh a1, 206(gp)
  ori s2, t0, 407
  slti a5, s3, -429
  srl a5, a4, a2
  sub s2, s2, a4
  srai a2, a1, 7
  slt t2, a3, s4
  bgeu a4, a2, L18
  addi s4, t0, 23
  addi t1, t2, -14
  addi a4, t1, 28
L18:
  srli s3, t2, 1
  sw t2, 68(gp)
  lw a0, 132(gp)
  bge a3, t0, L19
  addi t1, a2, 19
  addi a1, a2, -44
  addi a2, s3, -61
L19:
  addi t2, s3, -1726
  .word 0xffffffff
  xor a1, s2, a4
  srli a4, s3, 29
  mulhsu t2, t2, a4
  and a1, s2, t0
  j L20
  addi t1, a1, 1
L20:
  blt t2, t2, L21
  addi a5, s3, 31
  addi s2, t2, -53
  addi a0, t0, -53
L21:
  xori a4, s2, 147
  lbu a3, 251(gp)
  mulhsu a1, a5, s3
  sltu a0, a1, a1
  andi a5, t1, -1055
  sw a3, 180(gp)
  lw t0, 152(gp)
  ecall
  ebreak
  .word 0xffffffff
  srl a0, t0, a4
  remu s2, a1, a3
  sltiu t0, s2, 2042
  add t0, s2, a4
  bne t2, a3, L22
  addi s2, a4, -33
  addi a5, a5, -20
  addi a2, a4, 41
L22:
  ebreak
  xor a3, a4, t0
  lh a5, 6(gp)
  beq s3, s2, L23
  addi a2, a1, -25
  addi t2, t1, -23
  addi s2, a3, 27
L23:
  or s2, t1, a0
  j L24
  addi a1, a1, 1
L24:
  xor a5, s4, t1
  sra a5, s3, t0
  sra s4, a3, s3
  beq t2, s4, L25
  addi t0, s2, -20
  addi a1, a4, -41
L25:
  lbu t1, 214(gp)
  srl t2, a3, t2
  ori a3, t0, -710
  and s2, t0, s2
  csrrw t2, mscratch, t1
  sll a5, t0, s4
  sltu a3, s3, t1
  srl a2, a1, a4
  sll a3, s2, a1
  and a0, t0, a4
  .word 0xffffffff
  srl t0, a3, t0
  beq a4, a2, L26
  addi t0, t2, -30
  addi a2, a5, 49
  addi a5, a1, 11
L26:
  xor s4, t2, t2
  sb a4, 141(gp)
  sra a0, t0, a0
  slli s3, s3, 24
  .word 0xffffffff
  csrr t2, minstret
  divu t0, t2, a5
  csrr a2, 0x5c0
  srl a1, a0, a2
  addi s2, s2, 1258
  addi a0, t2, -1315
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

