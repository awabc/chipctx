  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 221026378
  li a1, 1132622653
  li a2, -397856010
  li a3, 1211991506
  li a4, 1547436709
  li a5, 576901958
  li t0, -1470502478
  li t1, 1612220888
  li t2, -1111580352
  li s2, 1308956345
  li s3, 35207883
  li s4, -270295688
  li s9, 0x40000000
  li s10, 0x1ffffc
  sw a1, 120(gp)
  bltu a2, t2, L1
  addi s4, a5, 8
  addi s2, a0, 16
  addi a2, a5, -11
L1:
  addi s4, a3, 1468
  addi s4, a4, 2019
  beq t0, a0, L2
  addi a2, a0, 30
  addi s2, t2, -41
L2:
  srl t2, a1, t0
  sw s2, 64(gp)
  blt a3, a0, L3
  addi a4, t0, -38
L3:
  sub s2, s3, a4
  sw t2, 92(gp)
  and a1, t1, t0
  andi t2, a0, -1990
  ori a0, s4, 1002
  xori s3, s3, -1099
  j L4
  addi t0, a5, 1
L4:
  sb a0, 113(gp)
  srli a3, t0, 2
  and s3, t1, a1
  sub s4, a1, t2
  or s2, t1, a3
  sll t2, s3, a3
  mul s2, t1, s3
  divu s3, a1, t1
  srl a0, a1, a3
  and s3, a1, a3
  and t1, s3, s4
  slti a4, a5, -1974
  sw s4, 108(gp)
  bltu a2, a1, L5
  addi t0, a2, 48
  addi a4, a0, -29
L5:
  sll t2, a1, s3
  mul t2, s3, a2
  ori s2, a5, -1549
  or a1, s4, a5
  add s3, t0, t2
  lh a2, 112(gp)
  srli s3, a0, 20
  sll s4, a5, t0
  lh a0, 136(gp)
  sltu a1, a2, t0
  remu a0, a4, s3
  and a4, a5, s2
  and t2, a1, t1
  sub a5, s3, a2
  bge s4, s3, L6
L6:
  lbu a2, 51(gp)
  xor s4, t0, t2
  mulh a4, a4, t2
  and t1, s4, t2
  sub s4, t1, s2
  sltiu t2, t1, 76
  bge a0, t2, L7
  addi s4, a1, 6
  addi s2, s2, -57
L7:
  sub a1, a3, t0
  sw s3, 112(gp)
  lw a1, 44(gp)
  add s2, t1, s4
  j L8
  addi a1, a1, 1
L8:
  slt s4, t1, a2
  srli a0, t2, 23
  andi a0, s2, 814
  andi a3, a2, 22
  mulhsu a3, a3, s2
  andi t0, t1, -1835
  srl t1, t0, a4
  add a3, a2, a0
  csrrw s4, mscratch, a2
  sra a0, a4, t0
  srl a1, a4, a2
  mulh a0, a2, a0
  or t0, a3, s4
  add a3, s2, a5
  xori a4, a3, 1887
  mulh t0, t0, t2
  j L9
  addi a0, s3, 1
L9:
  lh a2, 180(gp)
  j L10
  addi t0, a5, 1
L10:
  mulhsu a2, a3, t0
  csrr t0, 0x5c0
  add t0, t2, s3
  and a5, a5, a1
  mulhsu a4, a0, a4
  bne s3, s4, L11
  addi s4, s4, -52
  addi a4, a4, 49
L11:
  or a3, a0, a2
  add a2, s3, s4
  sw a2, 68(gp)
  add s3, t0, a3
  bltu s4, s4, L12
  addi a5, t1, -58
  addi a1, a4, -30
L12:
  srl t0, a3, a0
  ebreak
  srl t1, a0, a0
  sh t2, 18(gp)
  sub a3, s3, a1
  sb a3, 8(gp)
  bge a5, s4, L13
  addi a2, a0, 5
L13:
  j L14
  addi a1, t0, 1
L14:
  and a3, a1, a1
  slt t2, a1, t0
  sra t0, a4, a3
  srl a0, s2, s2
  sw s3, 112(gp)
  lw s3, 132(gp)
  andi a4, t2, -743
  .word 0xffffffff
  csrr a1, minstret
  slti a4, t2, 488
  ecall
  ebreak
  beq s2, a3, L15
  addi t2, a2, 12
  addi t2, a3, -42
  addi a2, t1, 23
L15:
  mulhsu s3, s4, s3
  sw t2, 228(gp)
  lw a4, 204(gp)
  or s4, t0, a0
  sw a4, 144(gp)
  lw s2, 172(gp)
  bltu s3, a2, L16
  addi t2, a0, -14
  addi t0, s4, -38
  addi a2, s2, 58
L16:
  bge t2, a2, L17
L17:
  sra s2, a3, t2
  and a3, a1, t1
  sltiu a4, a2, -2007
  srl t1, a1, a4
  sltiu s3, t2, 160
  sll a4, a1, t1
  .word 0xffffffff
  sw s2, 152(gp)
  lw a1, 44(gp)
  slt a4, t0, a0
  srl s3, t2, a3
  sw a2, 132(gp)
  and t0, t0, t2
  .2byte 0x0000
  srl a4, s2, s4
  bge t0, t2, L18
  addi a3, a2, -8
L18:
  sub a5, a5, t1
  and s2, t1, s2
  add t0, s3, a0
  srl a0, a1, a3
  sub s3, t2, a0
  bne a5, a1, L19
L19:
  andi t1, a4, -1521
  add a0, a2, s4
  .word 0xffffffff
  bltu a4, a4, L20
L20:
  .2byte 0x0000
  slt a3, s4, a2
  mulh a5, a5, s4
  slt t0, a3, t0
  addi a1, t2, 686
  ori a1, s2, 1424
  c.ebreak
  mulh a5, s4, t0
  slli s2, s3, 31
  xor a2, a0, t0
  sra t1, a5, t2
  addi s2, s3, 733
  csrr t2, 0x5c0
  srl t0, a2, a3
  srai a4, t2, 10
  sltiu a2, a1, -1789
  sltu a4, s2, t2
  slti s3, s3, 1715
  lh s4, 156(gp)
  srl a2, a1, s3
  or a5, a5, t2
  sw s3, 120(gp)
  lw a4, 100(gp)
  sub t2, a4, s3
  bne a0, a3, L21
  addi a4, a3, 61
  addi a0, a1, 19
L21:
  slti a0, t0, 1035
  sw t2, 244(gp)
  .2byte 0x0000
  sra t1, s3, a2
  and a1, t1, s2
  slti a1, s3, 1939
  j L22
  addi s3, s4, 1
L22:
  sw s4, 132(gp)
  mulhu s4, a2, t1
  sub t1, a4, s3
  sra a4, s3, s2
  .2byte 0x0000
  slti t0, s4, 1177
  .2byte 0x0000
  divu a2, t2, a1
  lbu t1, 152(gp)
  andi a5, t2, -1465
  sra a5, a4, a5
  add a5, t1, a0
  andi a1, t2, -1773
  lb t1, 159(gp)
  bltu a2, s4, L23
  addi a4, a5, -32
  addi a5, t1, -21
L23:
  bgeu a5, a0, L24
L24:
  div s3, a3, s2
  ori a0, a0, -1085
  j L25
  addi s3, a0, 1
L25:
  xori t0, a3, -98
  ori s4, t0, -644
  andi a2, t1, -1072
  bgeu s4, a0, L26
  addi a5, s3, 18
  addi a4, s2, -8
  addi a1, s3, 39
L26:
  slti s4, s4, 1010
  lbu a1, 48(gp)
  mulhu a3, a1, t2
  slt a2, t2, s4
  sw t1, 184(gp)
  lw s4, 228(gp)
  xor s2, a4, t2
  .word 0xffffffff
  csrr t1, minstret
  sw a4, 144(gp)
  lw s4, 204(gp)
  ori a3, a3, 1719
  slti a5, a2, 1406
  srl a4, a0, a0
  sub a5, a1, a2
  sub s3, s4, s3
  csrr a1, minstret
  sll a3, s3, s2
  .word 0xffffffff
  csrr a3, minstret
  slli a0, s4, 7
  xori a2, a1, -1653
  andi a0, a1, 131
  mul a2, a0, a0
  and t1, a2, a0
  lbu t0, 48(gp)
  .2byte 0x0000
  sub t0, a0, t1
  lbu t1, 248(gp)
  srl a2, t1, t0
  lh a4, 172(gp)
  andi s3, t1, -418
  bne a1, a4, L27
  addi t2, a2, 51
L27:
  srl s4, t0, a1
  srli s3, a0, 21
  slt t2, a2, t1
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

