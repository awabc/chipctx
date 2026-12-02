  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -988211484
  li a1, -701013949
  li a2, -827825899
  li a3, -1834498521
  li a4, -1107835986
  li a5, -873867387
  li t0, 2127835418
  li t1, -327876638
  li t2, -1394677888
  li s2, 388079393
  li s3, 222456285
  li s4, -632773044
  li s9, 0x40000000
  li s10, 0x1ffffc
  c.ebreak
  or a0, t0, a5
  ori s3, s3, 958
  sw a4, 104(gp)
  sh s3, 54(gp)
  j L1
  addi a1, a4, 1
L1:
  srl a1, a1, t2
  slti a0, s2, 1087
  or a3, a5, a0
  srl t2, s4, s2
  c.ebreak
  slti a5, t1, 1383
  sb t2, 69(gp)
  .word 0xffffffff
  csrr a2, minstret
  sw a2, 208(gp)
  sub a2, s4, t0
  sw a2, 100(gp)
  lw a5, 164(gp)
  or s2, t0, t0
  sw t0, 60(gp)
  lw t0, 0(gp)
  addi a3, a1, 462
  remu s2, a0, a1
  sltiu a3, s4, 1343
  bltu t0, a0, L2
  addi s3, a3, 36
  addi s4, a5, 60
  addi s3, s3, -60
L2:
  bge s2, a4, L3
  addi a4, t0, 59
  addi a0, s3, -32
  addi a1, t2, -7
L3:
  slt a2, s2, t1
  sw s4, 76(gp)
  lw a0, 252(gp)
  add t0, t1, a4
  sra s4, t0, s2
  ecall
  ebreak
  sb a4, 123(gp)
  mulhu s3, a2, a4
  mul a3, a5, t1
  and a0, s2, t1
  and a0, t1, a5
  add a4, s3, s2
  srai s4, s2, 20
  c.ebreak
  srai a5, s2, 1
  xori s3, t2, -1971
  beq t2, s2, L4
L4:
  slt t2, s3, s4
  sra a1, a2, t0
  lhu s2, 18(gp)
  or a2, t1, a3
  mul t0, a3, a3
  add s2, t1, a1
  slt t1, t2, a1
  lh s3, 90(gp)
  j L5
  addi t2, s4, 1
L5:
  addi t0, a5, 1189
  xor s3, t1, s3
  mulhu t1, t0, t2
  sltu a0, s2, t2
  sltu s3, a0, s4
  srl a1, t1, t0
  or t2, a5, a5
  bltu s2, a0, L6
  addi a0, a0, -7
L6:
  sub a0, s3, a2
  mulh s4, a0, a3
  ori a2, a1, 1633
  bltu a3, a0, L7
  addi t0, s3, 24
  addi a5, s4, 15
L7:
  bltu a3, a5, L8
  addi a5, a5, -47
L8:
  srli t1, t2, 4
  slt a4, t1, a4
  lb s3, 77(gp)
  lh t0, 166(gp)
  sltiu a4, a5, 1442
  and a5, t1, t2
  addi t0, a4, 1574
  c.ebreak
  add s4, t0, s2
  csrrw a5, mscratch, t2
  xor a0, a3, a3
  sw s4, 204(gp)
  csrrw s2, mscratch, a3
  ori t1, s3, -412
  sra a5, a5, s2
  .word 0xffffffff
  sb s2, 138(gp)
  sub a4, t0, a2
  sltiu a2, t2, 1214
  j L9
  addi t1, t2, 1
L9:
  remu a3, a0, a2
  sltiu s3, t2, 1709
  xor a4, a1, s4
  slti a2, a3, -1459
  sw s4, 36(gp)
  .2byte 0x0000
  and t0, a5, t2
  ori t0, a1, 210
  sw t1, 252(gp)
  add a3, s2, a1
  ebreak
  sw s2, 192(gp)
  lw t0, 180(gp)
  lb t2, 250(gp)
  xor a2, a0, s4
  sltiu a1, s3, 849
  addi a0, s3, -1308
  and a0, a5, s2
  srli a5, a2, 27
  andi s3, a4, -1704
  sw a0, 236(gp)
  lw s4, 212(gp)
  and t1, a4, t1
  srl a5, t1, a2
  bge a5, s4, L10
  addi t0, s4, -47
  addi a5, a0, 62
L10:
  sll a1, s4, a3
  sb a0, 202(gp)
  slti t1, t0, -609
  lh t0, 238(gp)
  sltiu a1, a2, 860
  srl a5, t0, a2
  andi a4, a4, -849
  srl t0, s3, a1
  lh a4, 158(gp)
  j L11
  addi a0, t1, 1
L11:
  sw t2, 204(gp)
  lw t2, 128(gp)
  or t1, a3, s4
  xor t2, s3, a1
  andi s4, t2, 622
  sltu s2, s4, t2
  j L12
  addi t1, s2, 1
L12:
  remu t2, a2, t0
  divu a1, s2, t0
  sra a0, a0, s3
  divu t0, s4, a3
  srl a3, s4, t1
  j L13
  addi a5, t1, 1
L13:
  sll a1, s4, t1
  sub a3, a3, t1
  sw s3, 208(gp)
  sll s4, s2, s4
  sh a5, 212(gp)
  bne a1, t1, L14
  addi s2, t0, -48
  addi a5, s2, -64
  addi a4, a1, 5
L14:
  and a1, s3, s4
  ori s2, a4, -385
  j L15
  addi t1, a3, 1
L15:
  sw t0, 4(gp)
  lw a1, 120(gp)
  slli a3, s3, 5
  and a3, s3, a1
  xor a5, a0, a4
  srl a5, s4, a1
  sw a0, 240(gp)
  lw t1, 80(gp)
  srai t1, t0, 26
  xori t1, s3, -1847
  and t1, s3, a0
  bne t0, s2, L16
  addi t1, t2, -21
  addi s4, a2, -18
L16:
  csrr a4, 0x5c0
  sra t1, s4, t2
  csrrw t1, mscratch, t0
  sub t1, a5, a5
  divu s3, a3, s3
  sw a2, 0(gp)
  lw a4, 108(gp)
  sub s4, t1, t0
  c.ebreak
  sra a1, a4, t2
  ecall
  ebreak
  sb a0, 62(gp)
  slt a3, a0, s2
  sltiu a1, t2, -800
  xor a5, t2, a0
  sra t0, a4, s2
  blt s4, s3, L17
  addi a0, t1, 41
L17:
  xor t2, t0, t0
  bltu a4, t2, L18
  addi s3, t1, -52
L18:
  sltu t0, s3, a0
  lb s3, 98(gp)
  slt a5, t2, s4
  xor a5, a5, t2
  sltiu t2, a1, 1568
  ecall
  andi t2, t2, -64
  sltiu t2, a1, 586
  srli s4, s3, 25
  sll a0, t0, t2
  csrr s4, minstret
  divu a5, t0, t1
  and t2, a0, a4
  sh s3, 224(gp)
  and t2, s4, t1
  sw t2, 64(gp)
  lw a3, 240(gp)
  sw a4, 156(gp)
  bltu s4, t0, L19
  addi a0, s3, -27
  addi a1, s3, 48
  addi t2, a2, 1
L19:
  ori a2, s3, -324
  add s2, a2, s4
  or t0, s2, t2
  sltu t1, t1, a3
  xori a1, s4, -2022
  sh a3, 0(gp)
  bne a5, a0, L20
L20:
  beq t0, a5, L21
  addi a5, a4, 38
L21:
  slt a2, a5, t0
  xor s3, t2, a0
  lb t0, 162(gp)
  sra s3, s4, s2
  srai a5, s4, 15
  .word 0xffffffff
  xor t0, s3, a2
  or a2, s2, a2
  andi a4, s2, 216
  slt a5, a3, s3
  j L22
  addi s4, a5, 1
L22:
  sra a4, s3, a1
  sw s3, 84(gp)
  lw t1, 20(gp)
  lb a4, 125(gp)
  sw t1, 96(gp)
  bltu a3, a0, L23
  addi t1, a3, 40
L23:
  ecall
  and a3, t1, a2
  add t0, a5, t0
  andi s4, s2, 654
  sltiu s3, a3, 968
  srli t2, t2, 3
  srai a4, t2, 26
  mulhu a1, a4, t1
  lb t1, 96(gp)
  sh a0, 78(gp)
  bne s3, a2, L24
  addi t1, t2, 42
  addi t1, t1, -19
  addi a5, s3, -3
L24:
  add a4, t1, s3
  mulh t1, a0, a1
  xori t0, t0, 1565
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

