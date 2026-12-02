  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1216787126
  li a1, 290305893
  li a2, -133443703
  li a3, 395005861
  li a4, -438805305
  li a5, -1311437060
  li t0, -1571580003
  li t1, -2047405151
  li t2, -1249268127
  li s2, -311029927
  li s3, -1169920912
  li s4, 1114334725
  li s9, 0x40000000
  li s10, 0x1ffffc
  bne s3, s2, L1
  addi a0, t1, 17
  addi a4, a3, 28
  addi a2, s2, 48
L1:
  add t2, t0, a1
  remu t0, a2, a5
  xor s3, a0, a1
  sltiu a5, a4, 487
  or a2, a4, a0
  slti a3, a0, -1826
  lb a4, 160(gp)
  and a2, a2, a0
  blt s3, t1, L2
L2:
  srl s4, t0, a2
  xori a2, t0, -1881
  sub a4, s4, a3
  sltu s3, a5, t2
  xori a1, s2, 1089
  sltu t2, t1, a4
  div a1, a4, t1
  beq t1, s3, L3
  addi s2, s4, -31
  addi s3, s3, 58
L3:
  csrr a1, 0x5c0
  srl a4, a5, t2
  addi a5, s3, 1761
  slti a2, s4, -1946
  sltu a1, s3, a4
  csrr a4, 0x5c0
  sll s2, t0, s2
  lbu a4, 111(gp)
  sra t2, a0, a5
  slli a4, a3, 8
  addi a1, t0, 1198
  beq t0, a5, L4
  addi a0, s4, 33
  addi s4, a4, -58
  addi t2, a5, -40
L4:
  mul t2, s4, a2
  sll t0, t2, s3
  j L5
  addi t1, t1, 1
L5:
  xor a4, t2, a3
  bltu t1, t0, L6
L6:
  sltu a3, s3, a1
  lb a5, 203(gp)
  sw t2, 20(gp)
  ebreak
  ebreak
  srl a1, a4, s3
  sra t0, a4, a0
  andi a2, a1, 184
  bgeu s4, t0, L7
  addi t2, s3, -9
  addi a2, s4, 47
  addi a0, a2, -30
L7:
  div a0, s2, t1
  ecall
  .2byte 0x0000
  bgeu a1, s4, L8
  addi a2, a3, -2
L8:
  srl a1, s3, s4
  srl t2, a1, t2
  xor s4, a3, a1
  sltiu a2, a2, -995
  .word 0xffffffff
  and a5, a4, a1
  slt s3, a1, a4
  bltu a0, t0, L9
  addi a1, s4, -43
L9:
  sll a5, a1, a0
  sra a2, a3, a5
  .word 0xffffffff
  and a4, a5, a3
  csrrw a1, mscratch, a4
  add a0, a3, s2
  sub t1, a0, a5
  mulhu a0, s3, a2
  slli a3, a3, 14
  or s4, s2, s3
  slti a0, s4, -534
  sub s3, a3, s2
  andi t1, t1, 954
  or a3, t0, a3
  sw a0, 100(gp)
  lw s4, 84(gp)
  mulhsu a3, s2, s2
  slt a1, t0, t0
  .2byte 0x0000
  add s4, s4, a5
  srli a2, s3, 20
  rem a0, s3, s4
  rem a2, s4, s4
  .word 0xffffffff
  csrr t0, minstret
  ori s2, a1, -2017
  slt s2, a0, t1
  mulh t1, s2, s3
  sb s4, 172(gp)
  or t0, t0, a2
  mul a0, t2, t0
  j L10
  addi t1, a5, 1
L10:
  .2byte 0x0000
  bgeu t1, a5, L11
  addi t1, a3, 21
  addi a1, a1, 49
L11:
  bgeu a3, a1, L12
  addi a4, s3, 63
L12:
  srl s3, t1, t2
  bne s4, a3, L13
L13:
  j L14
  addi a1, t1, 1
L14:
  and t1, a5, t0
  divu t0, s2, s3
  rem t0, a2, a2
  sll s3, s2, t1
  andi a4, t2, 345
  j L15
  addi s4, a0, 1
L15:
  bge a1, t0, L16
L16:
  srl a0, a2, a5
  div s2, a0, t2
  xori a1, a2, 456
  andi a4, s2, 1778
  xor a3, s3, a5
  xor a0, a1, t1
  slli s3, s2, 10
  slti s2, a5, 1939
  xor t0, a4, a4
  slli s3, a5, 8
  slti a2, t2, 992
  divu t1, s4, s3
  srli a1, t0, 23
  srl s2, t1, a5
  andi a2, a4, -978
  sub s2, s3, a3
  and s3, s2, s2
  add a1, a5, a2
  remu t2, a0, t2
  sltiu t1, a4, 751
  .2byte 0x0000
  xor a0, s2, a2
  ori t0, t2, 21
  sltiu s2, a0, -668
  bne s3, t1, L17
  addi t2, a2, -46
  addi a5, a1, 37
L17:
  sltiu s4, s2, -1813
  slt a0, t2, a0
  srli a1, a5, 27
  ori a4, a0, -235
  add s2, a3, t2
  srl s4, a5, a4
  sra a3, s2, a2
  bltu a3, t0, L18
L18:
  sub t1, a1, t0
  ebreak
  xor a2, a0, s4
  or s2, a0, a3
  ori s3, t2, -1883
  slli a3, a0, 17
  c.ebreak
  xori t1, t2, 1931
  slti a3, a0, 1057
  sw s4, 120(gp)
  lw s2, 76(gp)
  sw a3, 192(gp)
  lhu a3, 198(gp)
  sra t1, t0, s2
  lhu a4, 190(gp)
  sb t2, 215(gp)
  csrr a1, 0x5c0
  ori t1, s2, 1207
  addi a4, a5, -889
  sw a2, 56(gp)
  lw a0, 20(gp)
  remu a4, a5, a5
  ebreak
  sw t2, 188(gp)
  srl a4, t0, s3
  bgeu a5, t1, L19
  addi t1, s4, 52
  addi a5, a2, 60
  addi a4, t1, 20
L19:
  c.ebreak
  sra t2, t2, t2
  bge s4, a3, L20
  addi a1, s4, 12
L20:
  beq a5, s2, L21
L21:
  .word 0xffffffff
  csrr a2, minstret
  c.ebreak
  add a4, a4, a2
  beq t1, a5, L22
  addi t2, t2, -46
  addi a3, a4, 39
L22:
  j L23
  addi s4, t1, 1
L23:
  sltiu s2, s4, 801
  blt t1, s2, L24
  addi t1, a4, 60
  addi s2, a5, -48
  addi t2, t0, 15
L24:
  andi t1, t2, -841
  slli t1, a3, 0
  csrrw t0, mscratch, a3
  sltiu s3, t0, 292
  mulh a3, s2, s4
  .2byte 0x0000
  sll t0, a2, t2
  slt t0, a4, s2
  blt s2, a0, L25
  addi a4, s4, 31
L25:
  slli a0, a1, 6
  bgeu t1, a3, L26
  addi a4, t0, 11
  addi a3, a2, -35
  addi a0, a5, 38
L26:
  lbu a1, 221(gp)
  divu s2, t0, a0
  mulhsu t1, a0, a2
  j L27
  addi a5, a5, 1
L27:
  sltu a2, t1, s2
  slti a2, t0, 169
  csrr a0, minstret
  sw a0, 212(gp)
  or a4, a4, a0
  srl a1, a2, a3
  andi s4, a2, -185
  mulh s4, a3, t0
  sltu a1, a1, a0
  slti t0, s2, -876
  sra s2, t0, t2
  j L28
  addi a4, t1, 1
L28:
  add s2, a2, t1
  csrr a2, 0x5c0
  srl t0, t0, a5
  and a1, s2, s3
  ebreak
  j L29
  addi a1, t0, 1
L29:
  beq t2, t2, L30
  addi a2, a2, 48
L30:
  srai s3, a3, 10
  sw a2, 232(gp)
  lw s2, 152(gp)
  add a5, s2, a1
  sub a2, s2, t0
  c.ebreak
  and a4, a0, t1
  xor s2, s2, a2
  bltu a3, t0, L31
  addi t1, a2, -16
  addi a4, s2, -24
L31:
  sra a3, t0, a4
  sll s2, t2, a3
  mulhsu a1, a5, s2
  bltu a2, s2, L32
  addi t0, t1, -52
  addi a5, s3, -52
L32:
  sltiu a5, t1, -396
  bne t2, a0, L33
  addi a3, a2, 31
L33:
  sw t2, 60(gp)
  rem t0, a3, s2
  .2byte 0x0000
  bgeu s2, a1, L34
  addi s3, a2, 56
L34:
  addi s3, a4, 1144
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

