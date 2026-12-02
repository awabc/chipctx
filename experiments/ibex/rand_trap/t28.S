  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1087760663
  li a1, -147073819
  li a2, 1090831834
  li a3, 1066473628
  li a4, 548744107
  li a5, 1333344506
  li t0, 1811097455
  li t1, 1449177975
  li t2, 905637718
  li s2, 1541142160
  li s3, -1615843628
  li s4, 777713110
  li s9, 0x40000000
  li s10, 0x1ffffc
  ebreak
  srl s2, a5, t2
  ori s4, a1, 85
  and t0, t1, a2
  mulh a1, a5, t1
  or t2, t1, a3
  and a5, s4, s4
  j L1
  addi a3, a1, 1
L1:
  and a3, a2, a5
  beq t1, a0, L2
  addi s4, t1, 50
  addi s2, a0, -41
  addi a1, a0, -50
L2:
  blt t0, s2, L3
  addi s4, s3, -57
  addi a4, a5, 35
  addi a4, t1, 52
L3:
  add a1, a0, a4
  lbu a4, 119(gp)
  sh s2, 20(gp)
  xor a2, t2, a5
  or t2, s3, s2
  xor a4, a3, s4
  remu s4, s4, s3
  srli a4, a0, 23
  lbu t2, 28(gp)
  .word 0xffffffff
  lw a1, 2(s10)
  or a0, t0, a5
  xor s4, a4, a4
  slt s3, t1, t0
  xor a1, a2, a2
  add a5, a0, a4
  ebreak
  sw a5, 0(s9)
  sll t1, a5, a1
  sltu a3, t0, a3
  sw a4, 248(gp)
  lw a4, 56(gp)
  beq a4, a0, L4
  addi s2, a0, 30
  addi a2, t2, -3
  addi a2, a1, 6
L4:
  lh a0, 178(gp)
  sw t2, 36(s9)
  xori a5, a1, -1455
  add t2, a3, t1
  j L5
  addi t0, a0, 1
L5:
  add s3, a5, a5
  ori a3, s3, 1240
  sw a1, 228(gp)
  or a1, t0, a1
  or a4, a3, t1
  xor s3, a4, t2
  ebreak
  and a2, s4, t1
  addi t2, t0, 446
  divu t1, a0, t2
  or t0, t0, t1
  sra t0, s2, t2
  xor t0, a5, a2
  or t2, a0, a0
  xor t1, s3, t1
  slt a5, a3, a3
  lw a5, 2(s10)
  .word 0xffffffff
  lw s4, 2(s10)
  xor t1, a1, a5
  addi s3, s4, -129
  sw s3, 60(gp)
  or s3, s2, t1
  and s3, t1, a3
  bne t0, a2, L6
L6:
  .word 0xffffffff
  lw a3, 2(s10)
  slt a5, t0, s2
  sub t1, t2, t2
  remu a2, t0, a3
  j L7
  addi s4, a0, 1
L7:
  or t1, a0, t0
  div a1, t2, t0
  sub s3, a2, s2
  bne s4, a1, L8
  addi a0, a5, 34
L8:
  xor a5, a5, a3
  sra a0, a2, a2
  slli a5, a4, 13
  srai a1, a1, 8
  mulh s2, a3, a1
  sub t0, s2, s4
  sw t0, 176(gp)
  lw a3, 148(gp)
  slti s2, a4, 354
  sw a3, 48(gp)
  beq t2, s2, L9
  addi a4, a4, 60
L9:
  sw a1, 16(gp)
  bltu a0, a2, L10
  addi a2, a2, 45
  addi t2, s3, 51
L10:
  lh s2, 108(gp)
  slti a2, a3, -542
  srl s3, t0, t0
  sb a4, 117(gp)
  sw a0, 220(gp)
  lw t1, 248(gp)
  sltu t1, a3, a2
  div a0, t2, a2
  slli a1, s4, 19
  add a4, s4, s3
  bge a1, s4, L11
  addi a3, a5, -16
  addi t2, s4, -12
L11:
  sb s4, 27(gp)
  sw t2, 152(gp)
  lw a3, 28(gp)
  sb a4, 104(gp)
  sw t2, 168(gp)
  lw t0, 24(gp)
  .2byte 0x0000
  slt t2, a5, t2
  xor t1, s4, t0
  j L12
  addi a4, s4, 1
L12:
  sltu t0, s4, a3
  add a3, s4, a0
  slli a3, s4, 25
  sw t1, 36(gp)
  lw a3, 12(gp)
  csrr t2, minstret
  j L13
  addi a4, a5, 1
L13:
  bge a5, a5, L14
L14:
  sra a4, s2, s2
  div a4, a5, a2
  slli t1, t2, 16
  xor t1, a1, a4
  sh t1, 142(gp)
  xor a2, a2, t1
  sh s2, 68(gp)
  srl s2, t2, s2
  sltu a0, s4, a0
  srl t2, s2, t1
  srl a2, t1, s2
  div s2, a5, a5
  rem a2, t1, a3
  addi s3, t0, 1751
  add t0, a5, t2
  add a3, a4, a5
  sub s4, a4, a2
  sub t1, t1, t1
  sw a2, 148(gp)
  sra t2, t2, a0
  sltu t2, s4, t1
  sb s2, 154(gp)
  slt a0, s3, a5
  sw a4, 160(gp)
  lw t1, 236(gp)
  slli a0, t1, 0
  sub t0, s3, s2
  sw t0, 0(gp)
  lw s4, 200(gp)
  lhu t2, 122(gp)
  slt a3, t0, a1
  xor a3, a3, a5
  sltu t2, a0, a0
  lhu a5, 150(gp)
  j L15
  addi a1, a1, 1
L15:
  divu s4, t2, a3
  ori s2, s4, -1204
  csrrw a3, mscratch, a1
  sub s2, a3, s2
  slt a0, t2, a0
  slt a5, s2, a4
  srl s3, t0, a4
  remu t0, s4, a4
  sw s2, 60(gp)
  bne t0, a3, L16
  addi a3, a3, 37
L16:
  sw t2, 132(gp)
  lw t1, 204(gp)
  divu a0, s3, a5
  divu a4, t2, t2
  srai a0, t1, 24
  csrr t2, minstret
  sw t1, 76(gp)
  ebreak
  sw t2, 0(s9)
  or a3, t1, a3
  ecall
  andi a0, s3, 213
  j L17
  addi a1, a5, 1
L17:
  sra s4, a4, a1
  and a3, t2, a3
  rem t1, t1, t2
  j L18
  addi t1, s4, 1
L18:
  addi a4, a3, -218
  sub a0, t1, t2
  j L19
  addi a4, a4, 1
L19:
  srli t0, t0, 27
  sltiu a4, a4, 408
  divu t1, a0, s3
  and s2, a4, a0
  ori a2, a1, -61
  sra a5, a4, a4
  bge a5, s2, L20
  addi a5, a0, 54
  addi a2, a2, 58
  addi s4, a1, -42
L20:
  sh t2, 3(s10)
  srli a1, s3, 22
  mulhsu t1, a3, s3
  srl a2, a1, a4
  sltiu a0, a5, -518
  sw a2, 224(gp)
  lw s2, 80(gp)
  lw a3, 24(s9)
  srl a1, a3, a0
  rem s4, a5, a3
  xori t0, s4, 385
  sltiu a4, t1, 153
  sw s2, 136(gp)
  lw t1, 20(gp)
  ori a2, t2, -805
  slli a4, a3, 1
  add a1, t0, s2
  add a3, s3, t2
  mulhu a3, s3, t0
  lw s4, 2(s10)
  slt t2, s4, a2
  ebreak
  and a1, s4, a1
  sra a4, a2, t0
  mul a0, a0, t0
  sltu a5, a5, a3
  slt s2, a1, a1
  sltiu s4, a4, 1487
  sll t1, a0, t2
  slti s3, a5, 138
  bltu a1, s2, L21
  addi a4, t1, 37
  addi t2, a1, 48
L21:
  sltu t1, a3, a0
  or a4, a2, t2
  slti t2, a2, -134
  and t0, s2, t1
  j L22
  addi t1, s3, 1
L22:
  sltiu a1, s2, 98
  lbu a4, 199(gp)
  and a1, s3, s4
  and a0, t1, a2
  bne a2, a0, L23
L23:
  j L24
  addi a5, t1, 1
L24:
  div a4, t0, s3
  bge a4, s4, L25
  addi t1, s3, -55
  addi t1, a3, -25
  addi s3, a4, -57
L25:
  andi a0, a4, -1073
  ori a0, a4, -1659
  srl a0, a4, a2
  sw a2, 120(gp)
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

