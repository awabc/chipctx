  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 229578168
  li a1, -1986248658
  li a2, -439308874
  li a3, 1181783629
  li a4, 2053354739
  li a5, 231944975
  li t0, 1556691509
  li t1, 1553972549
  li t2, 1410124437
  li s2, 670245399
  li s3, 986669979
  li s4, -1767874746
  li s9, 0x40000000
  blt t0, a4, L1
  addi s3, a3, -29
  addi a0, a3, -60
  addi a0, t1, 38
L1:
  xor t2, s4, s4
  and a3, s2, s4
  bltu a1, a3, L2
  addi t1, s3, -23
L2:
  lw a0, 36(s9)
  sra s2, s4, s4
  and a2, a4, t0
  slli a3, t1, 23
  csrr a2, minstret
  srl t2, a5, t1
  srl s3, a1, s4
  slt a0, a0, s2
  bge a1, a0, L3
  addi t2, s2, -14
  addi a5, t2, -30
  addi a5, s4, 53
L3:
  sltu t1, a1, a2
  csrr a5, 0x5c0
  sra s4, a0, a4
  srl s4, a2, s2
  j L4
  addi t0, s4, 1
L4:
  lh t1, 200(gp)
  divu a3, a3, t2
  srl a4, a5, a1
  .2byte 0x0000
  sw a3, 128(gp)
  lw s2, 40(gp)
  sub s3, s3, a5
  andi a3, t0, -1539
  slti s4, a2, -1251
  mulhu s3, s4, a1
  ori a0, t2, 583
  beq a2, s4, L5
  addi a3, a5, 15
  addi t1, a5, 48
  addi s2, s2, 14
L5:
  or a3, s3, s2
  sw t1, 88(gp)
  lw a2, 36(gp)
  sra s4, a5, a4
  lhu a3, 202(gp)
  srl s2, a4, t1
  sw t2, 148(gp)
  lw s4, 92(gp)
  sw a5, 92(gp)
  lw a1, 252(gp)
  sltu s2, s4, a3
  addi t1, s3, -1969
  remu s2, a2, a3
  slti a3, t0, 1702
  srl a5, s2, a5
  slti a0, a3, 1900
  slli a4, s3, 21
  bge a3, a1, L6
  addi s4, a4, -48
  addi a4, a4, 22
L6:
  srai a3, a0, 24
  sll t1, a5, t2
  beq a5, t0, L7
L7:
  or t2, t2, t0
  srl a0, a5, t2
  lbu s3, 124(gp)
  sw t1, 16(gp)
  xor s2, a1, a4
  rem t1, s2, a1
  lbu s2, 237(gp)
  addi t1, s2, -1971
  lh t0, 18(gp)
  addi a0, a5, -2030
  ebreak
  bltu s4, a1, L8
  addi s2, t1, 56
  addi t2, a1, 19
  addi t2, a5, -18
L8:
  divu t0, s3, a2
  add s4, a5, s3
  addi a5, a1, -952
  and s2, a0, t2
  sub s2, a0, a4
  bltu t2, s4, L9
  addi a1, a0, -28
  addi t1, t1, -28
  addi s4, s2, -53
L9:
  sra a2, a4, s2
  sh a2, 170(gp)
  and a0, t1, a5
  xor t2, s2, a0
  j L10
  addi a4, t0, 1
L10:
  sw t2, 0(s9)
  sra a2, a5, a0
  sw a2, 156(gp)
  lw t1, 240(gp)
  csrrw a0, mscratch, a5
  sra t0, a5, s2
  csrr a4, 0x5c0
  sll a0, s3, a0
  .2byte 0x0000
  sw t0, 40(gp)
  lw a5, 108(gp)
  lb s3, 18(gp)
  srli a2, t1, 24
  mulh a1, a1, a5
  xor a3, t2, a3
  ecall
  srli a1, a2, 3
  csrr t1, minstret
  sh t1, 176(gp)
  and s2, a3, t2
  addi s4, t0, -375
  sw a5, 20(s9)
  remu t0, t2, t0
  add a3, t0, t1
  .2byte 0x0000
  mulhsu t1, a1, a1
  mulhu a0, t0, t1
  sw a4, 208(gp)
  lw t1, 164(gp)
  xor a1, s3, a2
  bgeu a2, a4, L11
  addi s2, s4, -59
  addi t0, s4, -56
  addi a2, t2, 42
L11:
  xor s2, s3, t2
  srl a5, a4, a1
  bge s3, s3, L12
L12:
  beq s3, t2, L13
  addi t0, s3, -27
  addi t2, t2, -36
  addi t1, s4, 26
L13:
  sltu s3, a1, a4
  ori s4, a0, -707
  sw a4, 60(gp)
  sw t1, 144(gp)
  srli a2, a3, 31
  and s2, a0, t1
  and a0, a3, a2
  lw s2, 4(s9)
  sub a1, t0, t2
  xor a5, a3, s4
  .word 0xffffffff
  sltiu a5, t2, 2045
  mulhu a2, a0, s3
  srai a2, t1, 16
  ori t1, a3, -399
  j L14
  addi a3, s4, 1
L14:
  remu a0, t0, s4
  andi a3, s3, 1029
  add s3, a2, a4
  srl s2, s4, a0
  sw a5, 180(gp)
  slt s3, a2, a1
  ecall
  xori a1, t0, 973
  bgeu a2, a5, L15
  addi s2, a5, 54
  addi t0, s3, 11
L15:
  xor t2, s3, a4
  sw a3, 148(gp)
  lw a5, 108(gp)
  andi a3, a1, 766
  sltiu t1, a3, -580
  j L16
  addi t2, s3, 1
L16:
  and a4, t0, t1
  sra t2, a0, t2
  bgeu t0, a0, L17
  addi a1, s2, -50
  addi s2, a5, 35
  addi a0, a0, -10
L17:
  xor t0, s3, t1
  or s3, a0, t0
  and a3, t1, a1
  and s4, a1, t2
  sltu a1, t1, a5
  sra t0, a1, s3
  lhu t0, 40(gp)
  csrr t2, minstret
  ori a3, a5, -1131
  xor s2, a5, a5
  sra s4, a0, a2
  bne s2, a5, L18
  addi a4, a5, -58
  addi a4, s2, -15
L18:
  bgeu t0, t1, L19
L19:
  xori a4, t1, 1569
  srl a4, a0, a5
  sll a2, a0, s4
  ori a4, a1, -1784
  xori a1, a2, -1192
  xori a4, a5, 69
  ori a4, t2, 927
  srli a5, a5, 23
  sltu t2, s2, a1
  mulhsu t1, a5, a2
  srai a0, a4, 3
  srli a2, a1, 25
  and a4, t1, t1
  ecall
  addi a2, s2, -1568
  sltu s3, a4, a5
  add s4, a4, s3
  sw t2, 16(gp)
  slt a3, a1, a1
  xori t2, s2, -1050
  or t0, s3, t2
  lhu t0, 192(gp)
  sub t1, a5, s2
  lhu a3, 206(gp)
  mulhsu a4, a0, a0
  sra s3, a3, t1
  slti a0, s3, 1013
  lh a0, 168(gp)
  sll t0, t0, a5
  add t1, s3, a0
  slti a2, t0, 869
  mulhsu t1, a3, s2
  j L20
  addi a0, s3, 1
L20:
  xori a3, a4, 1498
  sra s4, t0, s2
  and a3, a4, a5
  bge t2, a3, L21
  addi a5, a2, -7
  addi t1, a1, -25
  addi t2, t1, -22
L21:
  j L22
  addi s4, s4, 1
L22:
  sltu t1, s4, s4
  sw s3, 208(gp)
  and a5, a1, t1
  sw s3, 196(gp)
  lw a4, 184(gp)
  srli a5, a4, 2
  mulhsu a4, a1, t2
  mulhsu a5, a1, a4
  lhu a5, 238(gp)
  csrr a2, 0x5c0
  srai a0, s2, 23
  sw a2, 172(gp)
  lw a0, 184(gp)
  sltu s2, a0, a2
  mulhsu a4, s4, a0
  or a3, a2, a1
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

