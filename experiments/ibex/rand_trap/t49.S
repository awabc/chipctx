  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -308620943
  li a1, 1053292107
  li a2, 275908780
  li a3, 536709182
  li a4, 95536101
  li a5, -252757150
  li t0, -1584704376
  li t1, -874831138
  li t2, 457564839
  li s2, 997851748
  li s3, 133227363
  li s4, -78892866
  li s9, 0x40000000
  li s10, 0x1ffffc
  add t0, s3, a1
  bgeu t1, a0, L1
  addi a1, a4, 47
  addi a0, t1, -17
L1:
  ori a2, a2, -1960
  slt s4, a1, t1
  lw s2, 2(s10)
  beq a0, a1, L2
  addi a5, t0, 42
  addi a1, t1, -34
  addi t2, a4, -40
L2:
  sltu t2, a5, s2
  bgeu a4, a4, L3
  addi a3, t2, -40
  addi t2, a0, 60
  addi s4, a0, 62
L3:
  srli a4, t0, 3
  blt t1, a4, L4
L4:
  or a3, a1, a1
  and t2, a1, a3
  divu a2, t1, t2
  bge a3, a1, L5
L5:
  bge a4, a1, L6
L6:
  bne s2, s4, L7
  addi t2, s4, 19
  addi a2, t1, 15
L7:
  xor s4, t2, a1
  add a5, s4, t0
  srai s3, a1, 26
  sra a3, t0, t1
  sh a0, 198(gp)
  sltu s4, t2, t2
  remu t2, a0, a0
  sll t1, s2, s4
  sltu s3, t0, a2
  andi t2, s4, 1886
  sll t0, a4, s3
  sub a4, a2, s4
  bltu a4, a4, L8
  addi a0, a4, -11
  addi t1, t1, 48
L8:
  blt s2, t0, L9
  addi t2, s2, 47
  addi t2, a4, -52
L9:
  sub a1, a1, t0
  srai a3, t2, 28
  andi s2, s3, 776
  sh s3, 3(s10)
  add t1, t2, a5
  bgeu t2, a2, L10
  addi a3, s2, 33
  addi t2, s4, 49
  addi a0, a3, 0
L10:
  slli a0, s3, 21
  sltu t0, a0, t0
  sra a4, a3, s2
  slti s2, s3, 418
  .word 0xffffffff
  slti t0, a2, 370
  add a4, t2, a3
  lh s3, 138(gp)
  or t1, a2, a5
  bne t1, t1, L11
  addi a3, a1, 30
  addi s3, a2, 52
  addi a0, a4, 63
L11:
  mulh t0, a3, t2
  sub s3, t2, a4
  remu s3, a0, a4
  sw a4, 88(gp)
  and a1, a2, t1
  j L12
  addi s3, a5, 1
L12:
  and a4, a2, a2
  j L13
  addi t1, a0, 1
L13:
  beq t2, a3, L14
  addi t1, s3, -20
  addi s4, a4, -7
  addi s2, t0, 40
L14:
  andi a3, t1, -731
  bne t0, a2, L15
  addi t0, s3, 56
  addi a0, t1, -19
  addi a3, a1, -49
L15:
  sw t1, 156(gp)
  lw t0, 56(gp)
  lhu a4, 178(gp)
  or a0, a2, a3
  slti s3, s3, 1676
  sltu a2, s3, a2
  csrr a4, minstret
  sb t1, 245(gp)
  bltu s2, t2, L16
L16:
  sra t1, a3, t0
  mulh s4, a3, a2
  sw s3, 100(gp)
  lw a2, 60(gp)
  sub a5, a0, s4
  sw t0, 132(gp)
  lw s4, 148(gp)
  addi s4, a5, 152
  srl a5, a4, a1
  lb s3, 202(gp)
  or a0, a0, a4
  bgeu a3, s2, L17
  addi a5, a2, 15
L17:
  slt a3, s2, a4
  srli s3, t1, 28
  sltu a0, a3, s2
  mulhu s3, t1, t1
  sw a3, 96(gp)
  lw s3, 80(gp)
  sub a2, a3, a5
  sltu a2, s3, a4
  sub a4, s3, a5
  xor a1, s3, s2
  and s4, a3, s3
  slti s3, a5, -1870
  sltu a1, a4, t1
  srli a3, a4, 5
  sub s4, s2, a5
  lhu a0, 192(gp)
  sb t0, 123(gp)
  lh a2, 3(s9)
  or a4, a0, a2
  ori s4, a2, -879
  sra t1, s2, s3
  sra s2, a3, a3
  srl s4, a0, a4
  slt s3, a5, a4
  sb t0, 125(gp)
  j L18
  addi t0, a2, 1
L18:
  sub s2, t1, a0
  srl a5, a1, t0
  xor a4, a0, a1
  bgeu a5, a4, L19
L19:
  divu s4, s4, a2
  .word 0xffffffff
  lw t0, 2(s10)
  divu t0, a4, a0
  slli t2, a4, 13
  lh s2, 110(gp)
  bge s4, a0, L20
  addi a2, a2, 56
  addi a2, t1, -30
L20:
  sltu t0, t2, a3
  and s4, a3, t2
  srli a1, a4, 13
  add a3, a0, a5
  bgeu t2, t1, L21
  addi a2, t2, -21
  addi a5, s2, 4
L21:
  bltu a2, a3, L22
  addi a4, a2, 11
  addi t1, a1, -49
L22:
  divu s4, a1, t2
  mulh a0, a0, a5
  andi a3, a2, -662
  and t0, t2, t1
  sra a4, t2, s3
  sw s2, 3(s10)
  sb s3, 196(gp)
  andi t0, a2, -1953
  sub a1, a3, t0
  srai t1, t2, 8
  bgeu s2, t2, L23
  addi t2, a2, 19
  addi t0, s2, -31
  addi a3, a1, -34
L23:
  sw s4, 208(gp)
  lw a4, 8(gp)
  ori a4, a4, 260
  sw a3, 136(gp)
  lhu s3, 70(gp)
  srl t0, a1, a0
  sw a2, 76(gp)
  lw a5, 224(gp)
  lh s3, 218(gp)
  j L24
  addi a4, a1, 1
L24:
  add a4, s4, t2
  sw t2, 172(gp)
  sll s3, t0, a4
  blt t1, t0, L25
  addi t0, s3, -59
  addi a4, a4, 63
L25:
  sb s4, 105(gp)
  add s4, a5, t0
  sltu a4, a4, a5
  lhu t2, 254(gp)
  slt s3, a1, a2
  sll a5, a2, a2
  sltu t2, s2, s2
  beq t0, a3, L26
  addi a3, s2, -29
L26:
  bge s4, a2, L27
L27:
  ori t1, s2, 626
  xori t2, a1, -368
  or a5, a3, a5
  xor s3, s3, a4
  ori a5, a0, 682
  bge t2, s2, L28
  addi t0, t1, 38
  addi a2, t2, -16
L28:
  xori t1, a1, -1501
  srl a5, t0, t0
  and a3, a0, a5
  slt a1, s3, a1
  sra t0, s3, t1
  add t0, a4, s4
  sw a2, 176(gp)
  lw t2, 220(gp)
  csrrw a4, mscratch, a0
  and a0, a0, s3
  xor a2, s3, a3
  or a5, s3, s3
  .word 0xffffffff
  lw a4, 2(s10)
  rem a5, s3, a4
  j L29
  addi t2, a5, 1
L29:
  beq t2, a3, L30
  addi t0, a5, -23
L30:
  sw a0, 168(gp)
  lw a1, 1(s9)
  sll s3, s3, a4
  sltu t1, a0, t0
  and s4, s4, s4
  sub t0, a1, t2
  xor a4, a0, s4
  srai a2, t1, 14
  add a1, s3, a1
  lbu a4, 144(gp)
  sw s2, 48(gp)
  sh t0, 138(gp)
  mulh a3, s3, s2
  sltiu t0, a4, 1020
  .word 0xffffffff
  lw s2, 2(s10)
  j L31
  addi t0, s3, 1
L31:
  csrr a5, 0x5c0
  add a5, a5, a2
  sw t2, 8(s9)
  j L32
  addi s4, a2, 1
L32:
  or s3, s4, t1
  sltu a5, a5, a2
  add a3, a3, t0
  mulh t1, s3, s2
  j L33
  addi s4, s3, 1
L33:
  xori a5, a4, 1430
  j L34
  addi t2, a2, 1
L34:
  lbu a4, 240(gp)
  slti s4, s4, 2032
  slt s3, t0, a1
  add s4, a2, t1
  sll s3, s3, s4
  sltu a2, a5, s4
  sltu a4, a4, s4
  sw s4, 8(gp)
  lw a3, 248(gp)
  mulhu s3, a2, a4
  slti a5, a3, 322
  blt a0, t2, L35
L35:
  csrr a5, 0x5c0
  j L36
  addi s4, s2, 1
L36:
  and a4, s2, s2
  sra a0, t2, a5
  mulhsu a4, a1, a5
  slt a3, t2, a5
  bltu s4, a5, L37
L37:
  j L38
  addi t2, a3, 1
L38:
  xori t0, t0, -1791
  srli t2, a0, 16
  or t1, s4, t0
  j L39
  addi s4, t2, 1
L39:
  lh t1, 218(gp)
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

