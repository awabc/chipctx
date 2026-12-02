  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1782045404
  li a1, 1572766831
  li a2, 1592210499
  li a3, 945963046
  li a4, -676094458
  li a5, 1118368696
  li t0, -1777791271
  li t1, 1268685395
  li t2, 2096342418
  li s2, -1302566957
  li s3, 541796845
  li s4, 2076374381
  li s9, 0x40000000
  li s10, 0x1ffffc
  addi t1, t1, 1174
  andi s4, s2, 1788
  bne t2, s4, L1
  addi t1, a3, 53
  addi a3, s4, 42
  addi a5, a2, 53
L1:
  srl a1, t2, a5
  srli s3, t1, 10
  lh a2, 3(s9)
  rem t1, t1, a2
  lhu a4, 170(gp)
  sh s4, 236(gp)
  andi t2, a0, -1315
  sll a4, a4, t2
  or a4, t2, t1
  and a3, t2, t0
  slti a4, s3, -963
  csrrw t1, mscratch, t0
  bge a0, a1, L2
  addi s2, a2, 40
  addi t0, t2, -29
L2:
  mulh a5, a4, s3
  sw t0, 56(gp)
  lw a3, 60(gp)
  srl a4, s4, t1
  sw a0, 36(gp)
  lw t0, 128(gp)
  lw s2, 44(s9)
  csrr t0, 0x5c0
  srl s4, s3, a2
  sltu s3, s4, s2
  srl t0, a4, s2
  csrrw a0, mscratch, a1
  sra s2, a5, a4
  div a1, t2, a0
  divu t2, a5, s4
  sra a4, t0, t2
  sw t2, 104(gp)
  lw s2, 60(gp)
  sltu s4, a2, s4
  j L3
  addi a1, s3, 1
L3:
  sw a0, 0(s9)
  sll a4, a3, s3
  bne a0, s4, L4
  addi t0, t1, -36
  addi a0, s2, -32
  addi a2, s4, 55
L4:
  add t1, t2, a3
  add a0, a4, s3
  csrrw s3, mscratch, a2
  xor t1, a5, a5
  slt a0, a1, a4
  slt t0, t2, a2
  sh a4, 178(gp)
  sll a0, t1, t2
  sh t2, 174(gp)
  xori a1, s3, -567
  bgeu a5, s3, L5
  addi a0, a2, 14
  addi a2, s3, 14
L5:
  addi a4, t1, -1842
  sra s2, a2, a2
  sw s2, 16(gp)
  lw s2, 52(gp)
  sub a4, s3, t2
  j L6
  addi t2, s3, 1
L6:
  slt a3, s2, a3
  srl a1, a5, t0
  sltiu s4, a4, 1085
  or t1, a1, t0
  srl t2, t1, a3
  xori t0, t1, 1609
  beq s2, t0, L7
L7:
  lh t1, 76(gp)
  lh s3, 3(s10)
  sll a2, t2, a3
  bge t0, t0, L8
  addi a3, a1, -55
L8:
  sw a4, 32(gp)
  xori s3, t1, 153
  sltu s2, s4, a4
  lh s3, 44(gp)
  addi s4, a3, -1689
  slt a4, a2, s2
  sll t1, s2, a4
  sll a3, s2, a1
  xor a3, a0, s4
  add a5, s4, t0
  sltiu a1, a1, -664
  sll s4, a4, t2
  .word 0xffffffff
  lw t2, 2(s10)
  sra a4, a5, a4
  csrr s4, minstret
  lw a3, 8(s9)
  sltu t0, s2, a4
  c.ebreak
  ebreak
  sltiu a4, t1, -1743
  divu a2, a5, t2
  srli a1, a0, 20
  and t2, a0, a5
  add t2, a2, a3
  srai a5, a0, 4
  srli a5, t1, 5
  sh a2, 120(gp)
  xori a4, s3, 1759
  j L9
  addi s4, a5, 1
L9:
  slli a5, s3, 8
  sra s2, t0, a4
  sw s4, 16(gp)
  lw a4, 160(gp)
  ebreak
  lhu s3, 126(gp)
  or t1, a2, t1
  srl t0, s4, t2
  add a2, a1, a3
  slt t2, s4, s3
  bltu a3, a3, L10
  addi s2, a2, 33
  addi s2, t2, -47
L10:
  ori t2, a5, -1496
  add a5, t0, a5
  blt t2, t1, L11
  addi t1, t0, -9
  addi a2, a4, -38
L11:
  j L12
  addi a0, t1, 1
L12:
  or s4, s3, a1
  sw a2, 128(gp)
  lw t2, 236(gp)
  mulhu s3, s3, a3
  sltu a2, a5, t1
  addi s2, s3, -1041
  sub a2, s4, t0
  and a0, a5, s2
  xor t0, s3, s4
  xori a2, a0, -1436
  ori a3, a1, -379
  bne a4, t2, L13
  addi s4, a2, 44
  addi t2, t2, -40
  addi a1, a2, 4
L13:
  divu s4, a5, s2
  andi a2, t0, -370
  sltiu t1, a1, -1945
  div a4, t2, s2
  lbu a4, 150(gp)
  sra s4, a4, a2
  sltu t2, a2, s3
  and a3, a5, a0
  add t1, s4, t1
  xor a3, t2, t2
  add a2, s3, a2
  sub s2, a3, t0
  add a3, s4, a1
  c.ebreak
  ori s4, a0, -722
  andi t0, s4, 211
  rem a4, t2, a2
  sb s3, 119(gp)
  slt s3, a2, t0
  mulh a0, a5, s4
  slti s2, a5, 929
  ebreak
  ori t1, s3, 1387
  blt a4, s3, L14
  addi s3, s2, -37
  addi t1, s2, -40
L14:
  sub a1, t2, a1
  j L15
  addi a5, a0, 1
L15:
  lh a2, 3(s10)
  addi s2, s2, -352
  slti a1, a2, 1054
  bgeu t2, a3, L16
  addi a5, a0, -10
  addi a4, t1, -59
  addi a2, a4, -11
L16:
  slli a0, a0, 21
  j L17
  addi a4, s3, 1
L17:
  mulh a5, s2, a5
  and t2, s3, s4
  add a2, a5, t2
  mulhu s4, a5, s4
  add a1, a0, a3
  sra s4, s2, s3
  j L18
  addi t1, t0, 1
L18:
  ori a4, a4, 1484
  slt s3, s3, t0
  srl a1, a0, a3
  srai t1, a1, 22
  xor s4, s2, t1
  andi a4, a1, -216
  sra s3, s2, s4
  sll a1, a2, a2
  lh t1, 252(gp)
  j L19
  addi a4, a3, 1
L19:
  sub a4, t0, t1
  c.ebreak
  xori a1, s4, -1587
  beq s3, s3, L20
  addi s4, s3, 33
  addi s2, a1, 50
  addi t0, t0, -47
L20:
  or s3, t1, t1
  sltu t1, a4, s3
  sra t2, a4, a4
  mulh a2, s4, a0
  slt a5, a4, a1
  addi s2, a5, 1884
  sw a5, 244(gp)
  sw s4, 236(gp)
  sltu s4, t1, a4
  j L21
  addi a5, a0, 1
L21:
  sh t1, 100(gp)
  slt s3, s4, a5
  lhu a2, 130(gp)
  bge a2, t2, L22
L22:
  add s2, a1, s2
  xori s4, a3, 1089
  sltu s4, a1, s2
  bgeu t2, a2, L23
  addi a3, a0, 20
L23:
  slt a3, t2, t0
  or s3, a5, a5
  rem a2, t1, a5
  sub t1, a5, t1
  j L24
  addi t1, t1, 1
L24:
  or a5, s2, s2
  slli s2, a3, 20
  sub t2, s3, t1
  sra a1, a2, a1
  sltiu t0, s2, 1670
  rem a0, s2, t0
  sh s2, 18(gp)
  sltu s2, t2, t1
  lb s2, 8(gp)
  lb t0, 162(gp)
  slt a4, s2, a0
  add a2, a2, a2
  andi a2, s3, -1443
  j L25
  addi s2, t1, 1
L25:
  or a3, a1, a3
  sb a4, 7(gp)
  srl a2, a2, a4
  sltiu a0, s4, -1227
  slti a5, s3, 1465
  srli a4, a2, 2
  sra a2, t1, a0
  slt a3, a1, s4
  sh s4, 3(s10)
  csrrw s4, mscratch, a0
  andi a0, a3, -140
  add t0, s4, a0
  sra a3, s4, a4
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

