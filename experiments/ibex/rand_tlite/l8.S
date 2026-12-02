  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 702821839
  li a1, -22158198
  li a2, -1714657371
  li a3, 1789006352
  li a4, -653192759
  li a5, 1627935313
  li t0, 1950024152
  li t1, -749322638
  li t2, 1916550623
  li s2, 1148140857
  li s3, -2070445326
  li s4, 659224206
  li s9, 0x40000000
  li s10, 0x1ffffc
  xor t2, t2, t2
  xor a0, s3, a4
  sub a1, a5, a5
  xori s2, a2, -974
  csrrw t1, mscratch, a3
  sra a3, a1, t0
  sltiu a0, a0, -1222
  srli t1, a1, 12
  div a5, a5, a3
  sra a4, t0, t0
  sh a2, 198(gp)
  bltu a2, a0, L1
L1:
  sw t0, 140(gp)
  add a5, a4, a4
  andi a1, a1, -945
  lb s2, 9(gp)
  sll a3, s2, a2
  bge a3, a5, L2
  addi a5, s4, -19
  addi a3, a3, -57
  addi t2, t1, -37
L2:
  ecall
  ebreak
  andi s3, a3, -435
  xori a0, a5, -1283
  xor t1, a4, t1
  rem s2, t2, a5
  sra t2, s4, t1
  sltiu t1, t1, -1702
  sub a5, a2, s3
  srai a2, s4, 11
  xori t2, s4, -1081
  c.ebreak
  sw a2, 112(gp)
  lw s3, 168(gp)
  j L3
  addi a1, a1, 1
L3:
  j L4
  addi s2, t1, 1
L4:
  .2byte 0x0000
  sw a5, 196(gp)
  lw s2, 164(gp)
  add a5, a5, t0
  .2byte 0x0000
  csrr t1, 0x5c0
  sw a4, 232(gp)
  lbu t2, 127(gp)
  addi a4, a2, -1831
  srli a5, a3, 26
  mulh s4, s2, s2
  ori a3, t1, 162
  andi a0, s3, 1907
  lb a3, 175(gp)
  slt t1, s4, a4
  and a2, t0, a1
  and s2, a0, s3
  sub a5, s4, s2
  bltu t1, s2, L5
  addi t0, a4, -23
  addi a2, s2, -51
  addi t1, a4, -56
L5:
  ecall
  ebreak
  beq s4, t2, L6
  addi a3, a3, -29
  addi t0, a0, -46
L6:
  ecall
  ebreak
  beq a3, s4, L7
L7:
  .word 0xffffffff
  sltiu a0, t0, 867
  slti a1, s2, -820
  sll a3, a0, t1
  and t2, s2, s3
  csrrw a4, mscratch, a3
  mulh s4, s2, a1
  sw s4, 8(gp)
  lw t0, 44(gp)
  ecall
  ebreak
  slli t1, a1, 22
  srl a3, s2, s3
  sw a4, 40(gp)
  mulhsu a4, t2, s4
  sub a5, s2, s2
  j L8
  addi a5, s4, 1
L8:
  xor a4, a0, a2
  sltu a4, a1, s3
  or s2, t0, t2
  bltu a4, a5, L9
  addi a0, t0, -3
L9:
  sw a0, 128(gp)
  lw s4, 76(gp)
  sh t2, 2(gp)
  or a4, t1, t1
  srl s2, a3, a4
  srai s4, s3, 1
  slt a5, a4, t2
  .word 0xffffffff
  xori a0, t2, 861
  div a2, s2, a3
  xor t2, a0, s3
  ecall
  add a1, a3, t1
  sw s3, 140(gp)
  lw t0, 120(gp)
  and s3, a2, t1
  sltu t1, t0, a1
  sltu t0, a0, t2
  j L10
  addi s3, s2, 1
L10:
  beq t2, a1, L11
  addi t0, t0, -9
L11:
  add s2, a3, t1
  add s4, a3, a5
  slt a1, s4, s4
  srl a0, t0, a0
  csrrw t1, mscratch, a5
  xor a3, a0, a1
  add a1, a5, s3
  lh a1, 170(gp)
  addi t0, a1, 488
  slt s4, a1, a1
  sra t0, a5, a0
  sw s2, 32(gp)
  lw a3, 252(gp)
  sltu t0, t0, a2
  sra a0, a3, s3
  sw s3, 188(gp)
  lw s2, 108(gp)
  andi s2, s2, -741
  ecall
  xor a2, a5, t2
  add a5, s4, s3
  add a3, t0, a3
  srl s3, a2, a4
  sll a2, a4, s2
  xori a4, t2, -328
  csrr a5, minstret
  rem a5, a1, s4
  addi a3, s3, -1383
  sw a4, 224(gp)
  lw a3, 228(gp)
  sub t1, t0, a0
  sltu a4, t1, s4
  srai t2, s2, 23
  sub a3, s4, a0
  lhu a3, 184(gp)
  andi a3, a2, 1746
  lhu a3, 44(gp)
  sh t1, 40(gp)
  srl a1, a0, a1
  sw t1, 236(gp)
  lw a1, 120(gp)
  sltu s4, a4, a0
  sll t2, a1, a0
  div t2, a2, t0
  mulhsu a0, a5, a1
  sw a1, 160(gp)
  bne a0, s3, L12
L12:
  rem s2, a0, t0
  xori t1, s4, 833
  beq a4, a4, L13
  addi a1, a3, -13
  addi t0, a0, -11
  addi t1, t2, 41
L13:
  slti t0, a1, -1742
  bltu a4, s3, L14
  addi t1, t0, -35
  addi t1, s3, -22
  addi s4, t1, 50
L14:
  rem a4, a3, a5
  .2byte 0x0000
  addi a2, s4, 708
  csrrw t1, mscratch, t2
  sub s4, t0, s2
  bne a1, t2, L15
  addi t1, a2, 18
L15:
  sw a3, 76(gp)
  lw t1, 40(gp)
  ebreak
  xor a1, a1, a1
  slti a4, s2, 1342
  bne a4, t2, L16
  addi t0, t0, 49
L16:
  lh s2, 162(gp)
  and a5, s3, a1
  c.ebreak
  bgeu a2, s2, L17
L17:
  and t1, a3, a4
  sb a1, 17(gp)
  lbu a4, 35(gp)
  and a4, t1, a0
  lhu s3, 56(gp)
  sll t1, t1, a0
  srai a3, s3, 26
  add a1, a5, a5
  sltu a4, a0, s2
  sw a3, 44(gp)
  lw s4, 184(gp)
  srl a0, a3, a3
  xori t2, s2, 30
  sltu s4, s4, a5
  remu a2, s2, a5
  mulhsu a5, a2, a5
  bne a2, t1, L18
L18:
  sll s4, t0, a1
  srl s4, a3, t1
  sra s4, a3, t0
  srli t2, a5, 18
  sra t1, s3, a4
  slli s4, s4, 10
  sltu s2, a5, s4
  remu t1, t0, s4
  sh t2, 58(gp)
  lh a0, 112(gp)
  sra a2, t2, s2
  andi t0, t1, -585
  sll a0, t2, a4
  lhu t1, 10(gp)
  srli a0, s4, 24
  slt t2, a5, a2
  addi a4, t1, -263
  sub a0, a1, s2
  or a0, a5, s2
  or s2, s3, s4
  add a5, a5, t2
  or t1, s2, s3
  and a3, a1, t0
  lhu t2, 72(gp)
  sll s4, a2, t0
  lh s2, 230(gp)
  srl a1, a4, t0
  sw t0, 56(gp)
  lw s4, 196(gp)
  sra s2, a1, s2
  slti a4, a5, -817
  srai a1, a5, 1
  j L19
  addi s3, a5, 1
L19:
  xori a0, a5, 1305
  ebreak
  sub t1, s3, a2
  csrr t1, 0x5c0
  srli a4, s4, 6
  c.ebreak
  or t2, a1, a5
  srl a5, s2, t0
  srli s4, t2, 28
  slt a4, a0, a5
  slt s3, a0, a3
  divu t2, a4, a2
  divu s4, s3, t2
  c.ebreak
  sltu a2, t0, t0
  bge t2, s4, L20
L20:
  sub t1, s3, a3
  and a2, a4, t0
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

