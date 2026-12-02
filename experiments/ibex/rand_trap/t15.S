  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -369763773
  li a1, -2081936266
  li a2, -1932996650
  li a3, -1069114846
  li a4, 754551429
  li a5, -1299243754
  li t0, 642807504
  li t1, -463140914
  li t2, -386638323
  li s2, -1988265161
  li s3, -189546659
  li s4, 621783469
  li s9, 0x40000000
  sh a1, 62(gp)
  sll a4, a2, a2
  lb a0, 233(gp)
  j L1
  addi s4, t0, 1
L1:
  srli s2, t1, 0
  add a3, a3, a2
  blt a3, a5, L2
L2:
  bne s2, s2, L3
L3:
  divu a5, a0, t2
  sll s2, t1, a4
  blt s3, a3, L4
  addi a3, a5, -32
  addi a2, a2, 16
  addi t0, t1, -6
L4:
  add s3, a3, a4
  add s2, a4, a5
  slli a5, a4, 24
  slt t2, t0, a1
  bltu a3, t1, L5
  addi a5, a3, 3
  addi a0, t2, 43
  addi a3, s3, 5
L5:
  add a1, t0, s4
  xor t1, t2, a3
  and a0, a4, t2
  sb t1, 109(gp)
  sw t1, 148(gp)
  lw a4, 56(gp)
  .2byte 0x0000
  slt a2, t2, t2
  beq s4, a2, L6
  addi a1, a0, 23
  addi a2, s4, 29
  addi t1, a1, -40
L6:
  j L7
  addi a3, a0, 1
L7:
  sw t1, 120(gp)
  lw a1, 72(gp)
  xor t0, a0, a0
  sub a3, a0, t0
  rem s3, a2, t2
  srl t1, s3, t2
  sra t1, t2, s3
  mulh t1, s3, a5
  divu a3, s4, a3
  add a0, a0, a0
  xori a3, s2, 909
  sltu a3, t2, a0
  bgeu a1, s4, L8
  addi a2, s3, 18
  addi a0, t1, -2
  addi t2, a4, -11
L8:
  xori a4, a4, -113
  sw a1, 224(gp)
  lw s3, 136(gp)
  .2byte 0x0000
  addi t0, s2, 766
  lw s4, 52(s9)
  blt t2, s3, L9
  addi s2, s3, 46
  addi a0, s3, -25
L9:
  sltiu t2, t0, 1657
  j L10
  addi t2, a3, 1
L10:
  bgeu a5, a1, L11
  addi a3, a5, -53
  addi a2, a5, -14
L11:
  xori t2, a2, -648
  add s4, a1, s4
  bltu s4, s4, L12
L12:
  sltu a5, s2, s3
  addi a2, t0, -1537
  sub s2, t0, s4
  slti t1, s3, 795
  sra s2, s3, a3
  and s3, s3, a2
  addi a2, s4, 1483
  slt a4, a3, a1
  slli t0, s3, 18
  xor t0, t0, a1
  csrr t0, 0x5c0
  andi a2, s2, -217
  sltu t1, t0, a2
  sw a5, 152(gp)
  andi a5, t2, -687
  srl a0, a4, a1
  blt t0, a5, L13
L13:
  or s3, a4, t1
  slt t0, s2, a4
  sub a0, a0, s3
  or t2, a1, t1
  sw a1, 0(s9)
  beq a1, a0, L14
  addi a5, t0, -45
  addi a5, t0, 55
L14:
  sra a0, s4, s4
  sltiu t2, s4, -606
  lw t2, 20(s9)
  sll s4, a2, s3
  slti a4, t0, 1930
  sra a0, s3, s3
  sw t2, 172(gp)
  lw a5, 212(gp)
  lb a5, 1(gp)
  sll a1, s2, s2
  add t0, t0, t1
  sub a1, a4, t0
  sra t2, a1, s3
  lbu t2, 47(gp)
  bltu a3, t2, L15
L15:
  xori s2, s2, 711
  divu a2, t0, t2
  ori a0, a1, 783
  mul a4, a2, s2
  j L16
  addi s2, a1, 1
L16:
  ebreak
  ecall
  mulhsu a2, t1, a5
  addi s2, s3, -774
  addi t1, a5, -507
  srl a4, a5, a1
  ori s2, s2, -1039
  slli a5, t1, 29
  xor a4, s2, a0
  lb a4, 164(gp)
  srl t1, a0, a5
  ebreak
  sb s4, 63(gp)
  sltiu t2, t2, 1816
  rem a3, a1, t2
  sw a5, 228(gp)
  add t0, t2, t2
  srai a1, t1, 14
  bge s2, a4, L17
  addi a4, s3, -50
  addi a3, a3, 42
L17:
  sltiu s3, s3, 925
  rem a3, a4, a3
  or t0, a0, t1
  divu t0, a5, t0
  .word 0xffffffff
  csrr t0, minstret
  andi s2, s3, -541
  sra t2, a2, s2
  sub a3, a4, t1
  lw a2, 16(s9)
  sw a5, 172(gp)
  lw a1, 224(gp)
  sra s3, a1, a3
  sw s4, 188(gp)
  lw a2, 36(gp)
  sltu t1, a3, s4
  srl a4, s3, t2
  csrrw t2, mscratch, a5
  xor s3, t0, a0
  bgeu s4, t0, L18
  addi t0, a0, 22
  addi a3, t0, 14
L18:
  .2byte 0x0000
  bltu s3, a2, L19
  addi t1, s4, 33
  addi t1, s2, 53
  addi s2, a5, -49
L19:
  addi a5, a2, -1077
  sub a5, a1, s2
  sltu t0, s2, t2
  sltiu a4, a1, 1916
  blt s2, a0, L20
  addi a2, t2, -57
  addi t0, a3, 41
  addi t0, t0, 57
L20:
  sh t2, 218(gp)
  add a0, t2, t2
  mulhsu a3, s3, s4
  addi t1, a5, 1499
  sra a1, t0, t2
  ebreak
  ori t1, t1, -575
  bge a0, a0, L21
  addi t1, a2, 43
  addi s4, s2, 52
  addi a3, a0, 46
L21:
  and s4, s2, t0
  slti a5, a3, 970
  or a5, a5, s4
  c.ebreak
  sw a0, 0(s9)
  bltu t0, a5, L22
  addi a1, t2, 27
  addi a3, a5, 54
L22:
  beq a2, a0, L23
  addi t2, a2, 11
  addi s3, a3, -40
L23:
  slt s2, t1, a2
  or t0, a4, t2
  slt a4, t0, s2
  srl t1, t1, t0
  .2byte 0x0000
  andi a4, a3, -1303
  sb a2, 125(gp)
  lw t1, 48(s9)
  .word 0xffffffff
  sub a3, a1, s2
  j L24
  addi t1, a1, 1
L24:
  beq a5, a0, L25
  addi t1, t2, -21
  addi a2, t0, -39
  addi a4, t2, 27
L25:
  mulh t1, s2, t2
  csrrw s4, mscratch, a5
  and t1, a4, a0
  sll t0, s3, s2
  sra a4, t0, t0
  mulh s2, a1, t0
  xori a2, t2, 1499
  sra a3, t2, a3
  remu t1, t2, a5
  srl s3, a0, t1
  srl s4, t1, t1
  bne a4, a5, L26
L26:
  sw t2, 240(gp)
  add t2, t0, a0
  j L27
  addi t0, a3, 1
L27:
  sh t0, 120(gp)
  sub t0, s3, a5
  mulhu a4, a5, s2
  c.ebreak
  xori a5, a3, -1567
  srl a5, a3, a0
  xori t1, a2, -1539
  bgeu a0, a5, L28
  addi a1, a5, -30
  addi a5, a5, -36
L28:
  or t1, s4, s3
  sltu a1, a2, a4
  bltu s4, t1, L29
  addi a5, a3, 22
  addi a2, s4, -48
L29:
  andi a4, s4, -1774
  slt a1, a5, t2
  mulhsu t0, a3, a3
  srai t1, a5, 14
  sw t1, 148(gp)
  lw t1, 156(gp)
  andi s2, a3, -1860
  xori a4, t2, 1825
  mulhsu s3, s2, a2
  and s2, t1, a1
  bltu s2, a4, L30
  addi t0, a1, -32
  addi a5, a4, 0
L30:
  add a4, a1, a0
  or a1, t1, s2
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

