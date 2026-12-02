  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1052811500
  li a1, 1983387654
  li a2, -815931850
  li a3, -1396021055
  li a4, 1341396147
  li a5, 1994170478
  li t0, 1956729778
  li t1, 1900454292
  li t2, 1390517574
  li s2, -928486461
  li s3, 1995523110
  li s4, -788526609
  li s9, 0x40000000
  .2byte 0x0000
  blt a0, s4, L1
  addi a1, s2, 14
  addi s2, a3, 7
  addi t2, t0, 15
L1:
  sw a2, 192(gp)
  add a1, a1, s2
  add a4, s4, s2
  and s2, t0, t2
  xori a2, a5, -703
  sltiu s3, s4, -1186
  lbu a0, 124(gp)
  srl t0, t2, s4
  sll t2, s3, a2
  mul t0, a1, t2
  slt t2, t0, a4
  sw a4, 232(gp)
  sltiu s3, a0, -375
  beq a2, a5, L2
  addi a0, a4, -5
  addi a5, a4, -19
L2:
  slt a3, t1, a1
  andi t2, a2, -1279
  lhu a3, 204(gp)
  slt a5, s3, t2
  xor a1, t2, t1
  sltu t1, a4, s2
  sll a2, s3, a2
  bltu t2, s2, L3
  addi s2, a0, -51
  addi s3, a2, 44
  addi t1, a2, -11
L3:
  slt s2, a5, t2
  lb a1, 78(gp)
  j L4
  addi a5, t2, 1
L4:
  and a4, s3, a1
  xor s3, s3, t1
  srl t0, t1, a0
  bltu a5, t0, L5
  addi s3, a0, -60
L5:
  sltu t2, s4, a0
  srl a2, a2, s2
  xori s4, t2, -202
  slli a5, t1, 18
  sw s2, 24(s9)
  add s4, s2, t0
  add a0, s3, a4
  beq s3, a0, L6
  addi s3, s2, -28
  addi s4, a2, -62
L6:
  mulhu t1, s3, a2
  add s3, t0, a2
  and t1, a0, a0
  beq a3, s4, L7
L7:
  or s3, s3, s2
  c.ebreak
  srai a4, t0, 8
  sra t2, a1, a0
  ecall
  j L8
  addi a0, a0, 1
L8:
  lh s2, 136(gp)
  remu a4, a0, t0
  sll t1, a2, s2
  j L9
  addi t2, t2, 1
L9:
  xor a3, s3, t0
  sltiu s3, t2, -2042
  sltu a0, a4, t2
  .word 0xffffffff
  slt a0, s3, a1
  mulhsu t1, a3, t1
  slt a5, a5, t0
  xor a3, t0, a5
  and a3, a2, a0
  srli s3, t1, 8
  and s4, t1, a3
  slt a0, s2, s4
  and a0, a2, s4
  csrr t1, 0x5c0
  andi a4, a2, 1548
  slt s2, a0, t0
  add a5, a5, t1
  addi a1, s2, -449
  sw s4, 0(gp)
  lw t0, 64(gp)
  slti t1, s3, 717
  sb s3, 233(gp)
  xor s3, a3, a0
  sw s2, 104(gp)
  andi a5, a3, 1731
  sw s2, 12(gp)
  lw s2, 108(gp)
  sra a1, a3, t2
  lb t2, 92(gp)
  add s4, s3, a5
  sra t1, s3, t0
  bgeu s3, a1, L10
L10:
  sltiu t1, a5, 1131
  sub a5, a4, t2
  rem t0, t0, s3
  divu a4, a2, t0
  srl s2, s2, a4
  sb a0, 147(gp)
  divu s2, s2, t0
  sw a2, 24(gp)
  lw a4, 48(gp)
  lw s2, 48(s9)
  sub s2, a3, a1
  or a5, a1, a2
  sw a0, 152(gp)
  lw t1, 140(gp)
  srl a2, s3, s4
  slt a4, t1, s4
  sll a0, t2, a2
  or a2, s4, a0
  or t1, t1, s2
  csrrw t1, mscratch, t2
  sub t2, a1, a3
  beq a1, a1, L11
  addi a2, a0, 1
  addi a4, a2, -16
L11:
  srl a3, t0, a0
  sll s3, s2, t1
  add s4, t2, a0
  sub s4, a4, a4
  or s4, t1, a2
  and a1, s4, s4
  sra a0, a3, t1
  bgeu s3, t0, L12
  addi s3, s3, 57
L12:
  mulhu a2, t1, t0
  addi a1, a0, 23
  .word 0xffffffff
  j L13
  addi s4, s4, 1
L13:
  rem t0, a5, t0
  rem t2, t1, a1
  sw a1, 172(gp)
  lw a0, 244(gp)
  sb t1, 181(gp)
  srl t1, a0, a3
  slli a2, a2, 22
  slli s2, a1, 16
  sub a5, a0, t1
  remu t0, s4, a1
  slt s2, a0, s3
  sw a4, 140(gp)
  lw s3, 92(gp)
  sltu a0, t1, s2
  .word 0xffffffff
  blt t2, a5, L14
  addi a0, t2, -39
  addi a5, a1, -46
  addi a1, t2, 0
L14:
  add t0, a0, s4
  sra a1, a1, t1
  sltu a3, t2, s2
  or a0, t0, s3
  sw t2, 20(gp)
  lw a5, 4(gp)
  slt a5, s2, a4
  j L15
  addi a2, a3, 1
L15:
  srai s3, a1, 17
  lbu a5, 65(gp)
  ori a5, t0, 1282
  bne a3, t1, L16
L16:
  slti a4, s4, 67
  csrrw a0, mscratch, t0
  div s3, s2, a4
  bltu s3, t1, L17
  addi t1, a5, 23
  addi t2, a0, 22
L17:
  ebreak
  sub a4, t2, s3
  srl t1, s4, t0
  sb a3, 85(gp)
  slt a2, t1, a0
  csrrw a4, mscratch, t0
  sub s2, s2, s4
  sw a3, 248(gp)
  lw s3, 80(gp)
  srl t2, a3, a0
  .word 0xffffffff
  sw a4, 76(gp)
  lw a2, 192(gp)
  remu a2, a4, a1
  csrrw t2, mscratch, t0
  sw a5, 56(gp)
  bge s3, s3, L18
  addi s3, a3, -40
  addi t1, a0, -47
  addi a3, a2, -52
L18:
  xori t2, a4, -1237
  csrrw a4, mscratch, s2
  beq a3, a1, L19
  addi s2, a5, 7
  addi t0, t0, 2
  addi s4, s4, -32
L19:
  sll t0, t0, s2
  slt t2, a1, s2
  or a3, t2, a5
  mulhu t0, a0, s2
  srai a2, a1, 28
  srai a3, s4, 31
  srl t0, s4, a0
  sll s2, a5, a3
  xor s2, s2, s2
  slt a4, t0, a1
  bne a2, t0, L20
  addi a4, a4, 13
L20:
  lbu a1, 179(gp)
  addi s4, a3, 1262
  add t1, s2, a5
  lbu a1, 85(gp)
  rem a2, t1, a2
  lh a5, 240(gp)
  sra s2, s3, a3
  addi t1, s3, 750
  srli a5, s4, 9
  xor t1, t0, a1
  xor a2, a1, a5
  bltu s4, t0, L21
  addi a1, t2, -50
L21:
  or s2, a5, s4
  lh t1, 84(gp)
  sw s2, 196(gp)
  lbu a4, 50(gp)
  sub a0, a1, s3
  ori a5, s2, -1573
  or t2, a2, a5
  slt s3, s4, a3
  sub a2, t0, a2
  j L22
  addi a3, t0, 1
L22:
  sll a2, a2, s2
  and s4, t2, a5
  srai t2, a5, 7
  bltu a4, t0, L23
  addi a5, t0, -57
  addi a2, a1, 62
L23:
  sra a1, s3, t0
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

