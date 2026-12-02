  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1395494426
  li a1, 90928329
  li a2, 1700189031
  li a3, 968788961
  li a4, 1328926194
  li a5, 1918655329
  li t0, -655252748
  li t1, -1557789183
  li t2, -263329864
  li s2, 1097585747
  li s3, 1583644254
  li s4, -454088108
  li s9, 0x40000000
  li s10, 0x1ffffc
  mulh a2, a5, a3
  .2byte 0x0000
  div t0, s3, a3
  beq t0, a1, L1
L1:
  sw s2, 204(gp)
  lhu t1, 216(gp)
  sltu a0, t1, t0
  sub a4, a1, a3
  bne a2, a1, L2
  addi a3, a1, -53
L2:
  srl a5, a5, t0
  remu s2, s2, t2
  sltiu s2, s2, -435
  slti t2, s2, -1072
  srai t2, s4, 27
  and s2, a4, a4
  srli t0, t0, 6
  slt s2, s2, s4
  j L3
  addi s3, a4, 1
L3:
  srl s3, a2, s4
  and t1, t1, s3
  div s2, s4, a1
  slt s4, a0, a2
  or a3, t0, t2
  xori a1, a4, 1661
  add s2, t0, t0
  or a4, a1, t0
  sltu t2, t2, s3
  bge s4, a5, L4
  addi a0, a2, -5
  addi s3, s4, -42
  addi a4, a0, 3
L4:
  slli a2, a2, 24
  .word 0xffffffff
  csrr s3, minstret
  lbu a2, 225(gp)
  bge t1, a1, L5
  addi t0, a5, -8
  addi s2, s3, -63
L5:
  bltu a3, t1, L6
L6:
  slti s4, t1, -847
  sra a4, s3, s4
  sw s4, 56(gp)
  lw s4, 124(gp)
  mulh t1, a1, s3
  bne s3, s3, L7
  addi a3, t2, 62
  addi a2, t2, -7
  addi t2, a2, -44
L7:
  c.ebreak
  add s3, a5, s4
  lbu a4, 110(gp)
  slli s2, a0, 4
  xori t1, a0, -1827
  sltiu a1, t2, -526
  sw a5, 104(gp)
  lw a4, 36(gp)
  and a2, s4, s2
  slt t0, a2, s4
  mulhu a5, a5, a0
  lbu a1, 73(gp)
  srl t0, a5, a0
  .2byte 0x0000
  ecall
  ebreak
  sltu s4, a1, t2
  mulh a1, a5, s4
  sltu t0, a5, a5
  sltu t0, s4, t1
  mulh s4, a2, a5
  j L8
  addi a3, a0, 1
L8:
  sra s4, s2, a1
  sll s3, a1, a4
  ecall
  ebreak
  sw s3, 248(gp)
  slt t1, a3, s4
  andi s2, a0, 269
  sll a2, s4, t0
  sra a2, a0, s4
  add a3, s2, a0
  sltu a4, s4, s3
  srl a2, a0, s2
  j L9
  addi s4, t2, 1
L9:
  ori t0, a3, 1908
  sra a5, s2, a1
  add a5, s4, a4
  csrr s2, 0x5c0
  .2byte 0x0000
  add s4, s4, a5
  div s2, a2, a0
  srai s4, a5, 6
  srl a0, a5, a1
  lh a1, 236(gp)
  ecall
  bge a3, a0, L10
  addi a0, a2, -57
  addi a1, a0, -55
  addi a2, t0, 36
L10:
  andi a3, a3, 1578
  j L11
  addi s2, a5, 1
L11:
  bne t0, s2, L12
  addi t2, t0, 43
L12:
  sltiu t0, a0, -95
  bltu a2, s4, L13
  addi s4, t1, -27
  addi t1, t2, 26
L13:
  lhu t1, 106(gp)
  sw s4, 32(gp)
  sub a4, a4, t1
  ecall
  andi a4, a2, 204
  lbu a5, 3(gp)
  and a1, a5, t2
  and s4, s3, a3
  sub a3, a2, t2
  .word 0xffffffff
  csrr s3, minstret
  and a5, a4, a1
  lbu s4, 207(gp)
  sra a5, t2, a5
  csrr t1, minstret
  sll a0, t0, a3
  sra t0, t0, t0
  .2byte 0x0000
  srl t1, a3, a4
  srai t0, a2, 3
  beq a3, s2, L14
L14:
  mulhu t0, a4, a2
  mulh t2, a0, s4
  srli t0, s2, 20
  lh t2, 194(gp)
  .word 0xffffffff
  sub a5, a0, a2
  sub a3, a2, a5
  xori a2, s4, 226
  srai a1, t2, 22
  xor t2, a1, a4
  andi s2, a1, 1650
  sltu s3, t1, a2
  csrr t0, minstret
  add a5, a5, a2
  xor a3, t1, s2
  addi t0, a2, -1026
  srli t0, t1, 18
  and s3, s3, t1
  srl t0, a2, a5
  remu a3, a5, s4
  xor t0, a1, a3
  sub t1, a1, t1
  j L15
  addi t2, a2, 1
L15:
  bltu s4, s3, L16
  addi a4, a2, 37
  addi a2, t1, 16
  addi a3, t0, 30
L16:
  xor s3, t1, a0
  csrrw s2, mscratch, s4
  j L17
  addi a2, a0, 1
L17:
  sll a3, s3, a5
  or s2, t0, a1
  add a4, a1, a0
  or a3, a0, s4
  sw t2, 244(gp)
  lw t1, 212(gp)
  srl s2, t2, s2
  beq s3, a5, L18
L18:
  j L19
  addi a3, a1, 1
L19:
  bne s4, a4, L20
L20:
  slt t0, a4, s2
  bne t2, s4, L21
  addi a5, a0, 17
  addi t0, a4, -17
  addi a0, a1, -28
L21:
  remu s2, s2, s4
  beq t2, s4, L22
  addi a1, t1, 17
  addi a5, s2, -48
L22:
  andi s3, t2, 1929
  bge a0, a5, L23
  addi s4, s4, 14
L23:
  sll s2, s4, a5
  beq t0, t0, L24
L24:
  sw t1, 216(gp)
  sltiu a0, t1, -387
  mulh t2, a5, a0
  xori s4, t2, -1194
  sb a4, 136(gp)
  mulhu t1, a0, a4
  sltiu a5, a2, -1107
  beq s3, s4, L25
L25:
  add a1, a5, a4
  srai s2, a1, 6
  sh s2, 150(gp)
  sll t2, a0, a5
  andi t2, s4, 1654
  slti a3, s4, 1071
  bgeu t2, s3, L26
  addi a2, t1, -20
L26:
  .2byte 0x0000
  lhu a1, 130(gp)
  slli s4, a2, 24
  j L27
  addi a4, s4, 1
L27:
  bge s2, s3, L28
  addi t0, s4, 26
L28:
  blt t2, a0, L29
  addi s2, a0, 15
  addi s2, t2, 8
  addi a0, a1, -49
L29:
  lhu a2, 152(gp)
  slti s3, s3, -176
  csrrw s2, mscratch, a5
  div a2, a2, t2
  csrr a3, 0x5c0
  mulhu a3, s4, a3
  slti a1, s3, -527
  sltiu s2, a4, 1543
  sw a1, 124(gp)
  lw a1, 8(gp)
  slti s2, t0, -1571
  srai t2, s3, 6
  xor s4, t2, a0
  blt t0, s3, L30
  addi t2, s3, -30
L30:
  bgeu t1, s2, L31
L31:
  sra t2, a2, t2
  sll a2, a2, a2
  sltu a0, t2, a4
  and a2, s3, a1
  sra a4, a4, a1
  and s4, a1, a2
  slti t2, a0, 1819
  slli a3, t2, 10
  xor a2, t1, t0
  andi t0, a5, 30
  sra a4, s4, a3
  slli a3, t2, 31
  sll s3, t2, a3
  beq s3, t0, L32
  addi t1, a0, 52
L32:
  ori t0, a5, -1156
  slli a0, a0, 5
  sw t1, 40(gp)
  lw t1, 232(gp)
  xor a5, s2, t1
  .word 0xffffffff
  csrr a0, minstret
  csrr a2, 0x5c0
  blt a2, a0, L33
  addi t0, a2, -20
  addi t1, t1, -33
L33:
  bne a2, a5, L34
L34:
  sub a2, a5, s4
  blt s4, s4, L35
  addi s4, a2, 41
L35:
  ori s2, a1, 166
  sll a0, t0, t1
  xori a5, a5, 2003
  sw s3, 152(gp)
  lw s4, 72(gp)
  div a2, a3, a0
  or t2, t0, a4
  sll a3, a0, a0
  or t0, s2, a2
  slti a3, a1, -2029
  andi a1, s3, 896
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

