  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1417073372
  li a1, -705835736
  li a2, -468511372
  li a3, 1239648365
  li a4, -79254049
  li a5, 103076971
  li t0, -1737212297
  li t1, 1642705044
  li t2, 2004414735
  li s2, -1279092484
  li s3, -1742529719
  li s4, -1623127972
  li s9, 0x40000000
  li s10, 0x1ffffc
  sll a2, s2, a3
  sra a5, t1, a2
  andi t2, a4, -1690
  sll a4, a0, a3
  lh s3, 220(gp)
  lh a1, 248(gp)
  or a1, a0, t1
  and a3, a1, a0
  sub t1, a0, a2
  j L1
  addi a3, a1, 1
L1:
  bgeu a1, a3, L2
  addi s2, a2, 31
L2:
  rem t0, a2, s3
  and a0, a3, a1
  srl t2, a1, a4
  srai t0, s2, 0
  sb a3, 160(gp)
  sw a1, 192(gp)
  lw a5, 12(gp)
  addi a0, a0, -495
  ori t2, a3, 61
  sh t1, 3(s10)
  addi s4, t2, -729
  sh a2, 174(gp)
  sw a4, 96(gp)
  lw a4, 124(gp)
  slli t0, a3, 0
  beq a0, s4, L3
  addi t2, a5, -52
  addi a5, t0, 8
  addi a5, a0, -7
L3:
  c.ebreak
  slti a4, a3, -1305
  bne a3, t0, L4
L4:
  andi a2, a4, 1595
  bltu a2, s2, L5
  addi a2, a0, -49
L5:
  srl t1, a1, a5
  divu s3, a3, a3
  lbu t2, 37(gp)
  sra a1, a1, t2
  j L6
  addi a4, t1, 1
L6:
  xor t2, s2, a3
  sll a1, a1, a5
  andi a3, s3, 1171
  ori t1, t2, -347
  slti t0, a2, 215
  slti a3, s2, 1820
  sll a5, a4, a3
  bltu a5, a0, L7
  addi a0, t1, -15
  addi a4, a0, 46
  addi a0, a4, 14
L7:
  xor a2, t2, a4
  addi a1, a3, -1854
  sw s4, 52(gp)
  lw a0, 92(gp)
  mulh s2, s3, a3
  add a5, a3, s4
  and a0, a2, t2
  sh a1, 114(gp)
  lh t1, 3(s9)
  sw s3, 180(gp)
  sll s2, s3, t0
  lhu a3, 232(gp)
  srai a5, a2, 12
  bgeu s4, a2, L8
L8:
  divu a5, t1, s4
  srl a1, a2, t2
  sw a2, 240(gp)
  ori t2, t1, -1370
  xori s3, a2, 1143
  bltu a4, t2, L9
  addi a2, a0, -15
L9:
  xor s4, a0, a1
  div a2, s4, t2
  lb a2, 177(gp)
  bltu t0, a3, L10
  addi t2, a0, 18
  addi s4, a4, 11
L10:
  srl s3, t1, a5
  .word 0xffffffff
  mulhsu a4, a5, t1
  srl a5, t2, s2
  and a2, a0, a2
  sub t2, a2, a2
  xor a0, t0, a0
  ori t2, a5, 418
  sll a2, a3, a3
  slti a0, a4, 239
  .word 0xffffffff
  sub t2, a0, t0
  .2byte 0x0000
  sltiu t0, s4, -277
  lhu t1, 202(gp)
  sra s2, s3, t1
  ori a3, s2, -536
  andi a4, a1, 761
  sll a1, s2, a5
  sltu s3, s3, a1
  sw s2, 36(s9)
  slli a2, a2, 5
  mulhu a2, a2, t2
  sll a3, s3, t0
  sltu t2, a3, s4
  sw s4, 104(gp)
  lw a0, 128(gp)
  xor t1, a1, s3
  xor a4, s3, s3
  srli s2, a5, 7
  j L11
  addi a5, t2, 1
L11:
  divu a3, t0, a5
  slt s4, s4, a4
  sw a2, 60(gp)
  lw t2, 32(gp)
  slt a1, a1, t1
  ori a5, s2, -1268
  csrr t0, minstret
  srai s4, a2, 25
  sra t1, s2, a4
  sll a3, s2, t0
  sltu a1, t1, t2
  sw s4, 64(gp)
  lw s2, 24(gp)
  sra s4, a4, a0
  mulhu t1, s2, s2
  lbu a0, 32(gp)
  and a5, a2, s2
  add t2, a3, a5
  slt a3, a5, a4
  slli a4, t2, 29
  xor a1, t2, a2
  and a4, a4, t2
  j L12
  addi s4, s2, 1
L12:
  lw s3, 2(s10)
  sh a5, 3(s10)
  sub a0, s4, a3
  sub t1, a0, s4
  srli a3, a1, 1
  sw t2, 20(s9)
  and a5, t2, t0
  ori a4, s2, 660
  and s2, t1, s2
  sltiu a1, s2, 1345
  addi t2, a0, -741
  sb s2, 136(gp)
  bne a2, t0, L13
  addi s3, a0, 10
  addi t1, s4, -21
  addi t0, a3, 51
L13:
  sltu t0, t1, t0
  j L14
  addi a2, a4, 1
L14:
  bge s3, s3, L15
  addi s2, a3, -29
  addi s3, a1, 41
  addi s3, a3, 44
L15:
  rem a3, t2, a5
  xor a4, s4, t1
  beq s3, a1, L16
  addi a5, a4, -45
  addi a1, a1, 30
  addi t1, s2, -37
L16:
  lh s4, 50(gp)
  ebreak
  sll a5, s3, t2
  sltiu a0, a0, -154
  slt t0, s2, t1
  bne a1, s3, L17
  addi t0, t2, -18
  addi s4, a0, 10
L17:
  or s2, t1, t0
  srl s4, a5, a0
  addi t1, a1, 1004
  blt a1, a1, L18
  addi a4, a5, -19
  addi a1, a0, -31
  addi a0, a2, -15
L18:
  sw s2, 156(gp)
  lw t1, 0(s9)
  ecall
  sra a2, a2, a3
  sra a1, a3, a3
  srl a4, a0, a4
  bltu a2, s3, L19
  addi a0, t2, -6
  addi t1, a3, 37
  addi a0, t0, 63
L19:
  xor a5, t2, a3
  slti a2, t0, -896
  csrrw a3, mscratch, s3
  ori t0, a2, 1777
  .2byte 0x0000
  bgeu a4, a0, L20
  addi a1, s3, -8
  addi a3, a1, 3
L20:
  divu a1, a4, s4
  lw t2, 0(s9)
  ecall
  add s4, a1, a2
  sh t1, 68(gp)
  sub s4, t2, a5
  srl a2, a1, t2
  sw s4, 160(gp)
  slti a2, s4, 1471
  mulh a5, a1, t0
  and a2, a2, a5
  slt t0, t0, s3
  mul a4, a2, t2
  or a3, s4, a4
  slt a2, a2, s3
  or a0, t1, s4
  sll a5, a5, a1
  xori a1, a2, 28
  sll a5, t1, a0
  srl a2, t0, t0
  beq a2, a2, L21
  addi t1, s3, -43
  addi t2, a1, -43
  addi s3, s2, -4
L21:
  sltu s4, a5, t2
  add t1, s4, a1
  sw t0, 3(s10)
  xori s3, a5, -1672
  sltu s4, a3, a1
  add t1, t0, a2
  divu a0, t0, a5
  divu a4, a1, a3
  xor a4, s2, a1
  sll a3, a3, a1
  mulhu t0, a2, s3
  rem a2, t1, t0
  srl s2, t2, t1
  j L22
  addi a3, a5, 1
L22:
  andi t2, a2, 1354
  csrr s3, 0x5c0
  xor a2, t2, a0
  srai a5, a4, 25
  or a3, t1, a3
  srl a1, a1, s4
  addi t1, a2, 1142
  srl a2, a3, s2
  lbu s2, 94(gp)
  and t0, t1, a1
  ecall
  srl a3, t1, t0
  sltu a3, a4, s4
  add s3, a2, a0
  andi t1, a2, 1303
  lw s4, 2(s10)
  sh a3, 148(gp)
  and a5, a0, a3
  lw t2, 1(s9)
  slt a0, a1, s4
  sw a5, 48(gp)
  lw s3, 64(gp)
  remu s3, s4, a4
  slti s3, a1, 1131
  mulhsu a2, s3, a3
  c.ebreak
  slt a4, t2, t1
  lh s2, 124(gp)
  sw a4, 140(gp)
  lw s4, 180(gp)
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

