  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 277468795
  li a1, -314637358
  li a2, 1598903775
  li a3, -1545239526
  li a4, -651210869
  li a5, -2063095330
  li t0, -417635386
  li t1, 339158559
  li t2, -1594871742
  li s2, -1191372297
  li s3, 7994022
  li s4, 94685772
  li s9, 0x40000000
  sra a5, a3, a0
  j L1
  addi s4, t0, 1
L1:
  sra a2, t2, a3
  .2byte 0x0000
  sltu s2, a2, s2
  j L2
  addi t1, s4, 1
L2:
  slli t2, s4, 11
  slti s4, a0, -1504
  sb s4, 226(gp)
  div s3, t2, a1
  sh t2, 118(gp)
  sltu a2, t2, t1
  and t0, t0, a1
  xor a1, a4, s3
  addi a0, a1, 490
  sw a4, 128(gp)
  sw a1, 24(s9)
  or t1, s2, a5
  srl a1, a5, s3
  sra a1, s4, a1
  divu a0, s3, a2
  or a0, a3, t0
  sw s2, 0(gp)
  lw s4, 244(gp)
  xor a3, a4, a1
  remu t2, s4, a5
  slli a1, s2, 4
  bltu t1, t1, L3
  addi t0, a1, 14
  addi a2, a1, -15
  addi a3, t2, 30
L3:
  andi a3, a3, -714
  xor a4, s3, a5
  sltu a1, s2, a0
  xor a2, s3, t0
  bltu t0, a4, L4
  addi t1, t2, -23
  addi a3, s4, -6
L4:
  sltu s4, t1, a4
  or s4, s3, a1
  add t1, t1, t0
  addi a4, t2, 772
  bgeu a1, a4, L5
  addi a5, a4, -51
  addi t0, a3, 13
L5:
  csrr a3, minstret
  remu s4, s3, a3
  srli a0, a5, 3
  slti s4, a3, 841
  ori a2, t0, -1597
  addi a2, a1, -1568
  sw a5, 48(s9)
  slti a1, a5, -1416
  sltiu s2, a2, -913
  div s3, s3, a3
  add a0, t1, s4
  j L6
  addi t0, a0, 1
L6:
  sw a2, 20(gp)
  sra a5, s4, t0
  and t2, a5, a3
  sw t2, 84(gp)
  lw a0, 56(gp)
  srai s3, s2, 2
  bltu s3, s4, L7
L7:
  slt a2, a0, s2
  slli a4, a3, 14
  sub s4, a3, s3
  bgeu a1, s3, L8
L8:
  sw s3, 56(gp)
  and s3, a2, a4
  mulhu t0, a2, a5
  sub t0, s4, a4
  div a0, t0, a4
  sltiu t0, t2, -1404
  sltiu t1, a3, 1634
  j L9
  addi t2, a0, 1
L9:
  sw t0, 116(gp)
  lw s2, 72(gp)
  slti a1, a5, -1352
  csrrw a2, mscratch, s4
  xor a4, t1, a5
  addi t1, a3, 633
  sra a2, s3, t1
  slt a2, a3, a4
  and a3, t1, a2
  slt t0, s3, s4
  xori s4, s3, -341
  ori a0, s4, 1190
  bgeu a3, s2, L10
L10:
  xor t2, a0, a5
  lh s3, 18(gp)
  sw t1, 200(gp)
  ebreak
  sw a4, 236(gp)
  lw s2, 60(gp)
  sra a2, s3, a5
  slti a0, a3, -906
  sw a5, 160(gp)
  sw t1, 4(gp)
  lw a2, 104(gp)
  slt t0, t2, a5
  bgeu a2, s2, L11
  addi a4, a4, -58
L11:
  sltu a3, a2, s3
  xori a0, a1, 907
  srai s4, a0, 3
  xor t0, s2, t0
  csrr a3, 0x5c0
  xori a1, s4, 1515
  or a0, t2, t2
  sw t1, 20(gp)
  lw t0, 144(gp)
  slti a1, a2, -1458
  sw s4, 96(gp)
  and s3, a0, t2
  lbu a3, 170(gp)
  slt s2, s2, t0
  srai a0, t1, 12
  add a1, a5, s4
  sltu a5, t2, a4
  j L12
  addi a2, s2, 1
L12:
  j L13
  addi a1, a4, 1
L13:
  and t0, s3, a2
  sll a1, a4, a2
  sltu s2, a5, a4
  slti t0, s3, -614
  xor a1, s2, t1
  sw t0, 252(gp)
  sw a2, 200(gp)
  lw a0, 140(gp)
  sw a4, 44(gp)
  sltiu a4, a5, -280
  lhu s3, 218(gp)
  andi t2, s4, 389
  addi t0, a2, 231
  j L14
  addi a3, a3, 1
L14:
  lw a1, 28(s9)
  sw a1, 168(gp)
  sub a4, a2, s3
  ebreak
  csrr a5, minstret
  slti s3, s4, -700
  addi t0, a2, 25
  sra a4, s2, a5
  srl a3, a5, a0
  sub s4, s3, a1
  bltu a2, a1, L15
  addi a2, t1, 46
L15:
  sw t0, 144(gp)
  lw s2, 28(gp)
  addi a4, s2, 1131
  srli s4, a5, 14
  .2byte 0x0000
  sra a2, t0, a5
  add a5, t2, a5
  sll t1, s4, a4
  bgeu a1, a4, L16
  addi a1, s4, 58
  addi t1, a5, -42
L16:
  divu t1, a1, s3
  j L17
  addi s4, a3, 1
L17:
  sub a5, a2, s4
  mulhsu a5, a2, a5
  sub s4, s3, a4
  sll t1, a2, t0
  xori a0, a4, -408
  xor a0, s4, s4
  add a0, a0, t1
  csrr a5, minstret
  slli s4, t1, 1
  div t2, s2, t2
  add a4, a2, s2
  xori t1, a4, -776
  srl t2, a2, s3
  divu s3, t2, s4
  addi s2, a5, -352
  or a4, a2, a1
  divu a5, s4, a1
  sw t2, 20(s9)
  or a3, a1, t0
  ori t2, a5, -1831
  slli s4, s2, 17
  sw a1, 108(gp)
  lw a2, 164(gp)
  sub s4, a4, t1
  add a4, t2, s4
  sw t2, 204(gp)
  lbu a1, 81(gp)
  lbu a1, 187(gp)
  sll s4, a0, s3
  srli a2, a3, 22
  sh a2, 242(gp)
  andi a0, a1, 1918
  sw t1, 92(gp)
  mulhu t1, t0, t1
  sltiu a0, t0, 2017
  sw a0, 128(gp)
  lw s3, 84(gp)
  blt a0, a5, L18
  addi a3, t2, -41
L18:
  blt a5, s2, L19
  addi t2, a2, -21
L19:
  sw s4, 84(gp)
  sra a1, a5, a0
  slli t1, s3, 19
  and a3, a4, t0
  srl s3, s4, t1
  .word 0xffffffff
  mul a1, t2, a0
  sw s4, 136(gp)
  lw t0, 120(gp)
  sltiu a1, a4, -1121
  xor s4, a1, t1
  addi s4, a0, -922
  sw s3, 120(gp)
  lw t1, 96(gp)
  and s3, t2, t0
  lb s4, 213(gp)
  remu a3, a3, s4
  j L20
  addi s3, a4, 1
L20:
  and t2, t2, a3
  bge t0, t2, L21
  addi s3, a1, -61
  addi a2, a0, 38
  addi s2, s2, -1
L21:
  addi s4, t2, -1737
  sra a1, a0, a0
  or s4, a3, a3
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

