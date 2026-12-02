  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1162472506
  li a1, -2122686279
  li a2, 2145550224
  li a3, -1710173227
  li a4, -939087208
  li a5, -884692057
  li t0, 736869960
  li t1, -1529495097
  li t2, -672627816
  li s2, -685893773
  li s3, 1205997589
  li s4, 1560091091
  li s9, 0x40000000
  li s10, 0x1ffffc
  sw a2, 136(gp)
  lw s3, 20(gp)
  slli a2, a0, 4
  sw a0, 88(gp)
  xor s4, a4, s3
  mulhsu s4, a5, t2
  div a3, t1, a1
  and a4, s4, t2
  xor s2, a2, a0
  addi s3, s2, -95
  sltu a0, s3, s3
  sb a3, 56(gp)
  ori t2, a2, -1703
  blt a5, a1, L1
  addi t1, s2, -38
  addi a3, a3, -38
  addi t1, s3, 59
L1:
  sll a5, a0, s3
  divu a1, s2, t0
  sw t0, 56(gp)
  lw a5, 24(gp)
  srl t1, a5, s4
  sw a1, 192(gp)
  lw a2, 148(gp)
  sw t2, 208(gp)
  lw a2, 232(gp)
  sw a2, 16(gp)
  lw s4, 96(gp)
  sub t1, s4, a3
  slt t2, a3, s4
  sh t1, 104(gp)
  sh a3, 3(s10)
  sltiu t1, a5, -1811
  .word 0xffffffff
  lw s4, 2(s10)
  andi t0, t1, -762
  sub a5, a4, s4
  bge s3, t0, L2
L2:
  addi s2, a5, -386
  sll a4, t0, t2
  ecall
  bne a1, a0, L3
  addi t2, t0, -42
  addi a5, a5, 45
L3:
  srl a0, s2, t2
  lhu a0, 76(gp)
  slt t1, a4, t1
  ori s3, s2, 1742
  sra a1, a4, t0
  sw a3, 180(gp)
  lw t2, 232(gp)
  rem t0, a1, a5
  lw s2, 0(s9)
  ecall
  srl s4, a2, t2
  sltu a3, t0, a0
  beq a4, s4, L4
L4:
  slt s4, a4, t0
  remu a1, s2, a4
  sw a2, 84(gp)
  sw t2, 196(gp)
  lw a3, 240(gp)
  mulhsu t1, s3, a0
  sw t2, 56(gp)
  lw a4, 196(gp)
  beq a1, s4, L5
L5:
  sra s3, s2, a1
  bne a2, s2, L6
  addi a1, s3, 38
  addi t2, a5, 8
  addi t2, s3, 39
L6:
  csrrw s4, mscratch, t0
  divu a1, a3, s2
  j L7
  addi t0, s4, 1
L7:
  ori a4, s2, -1939
  bge a5, t0, L8
  addi a2, s2, 28
  addi a3, s2, 13
  addi t2, a4, 0
L8:
  csrr s2, minstret
  andi a1, s2, -1127
  sh a1, 3(s10)
  sw a0, 176(gp)
  lw s2, 52(gp)
  rem t0, a0, a3
  sra a3, a5, a3
  sh a1, 74(gp)
  and a5, t1, a3
  or t0, s2, s3
  sw s2, 40(gp)
  mulh s2, s4, t2
  sltu t2, a5, s2
  bne t2, s3, L9
L9:
  rem s2, a5, a4
  remu t2, t1, s4
  bltu a3, a4, L10
  addi t0, s4, 6
  addi a4, a3, 8
  addi s4, s2, 35
L10:
  mulhu t0, a1, a3
  srli s4, a1, 8
  j L11
  addi t1, t2, 1
L11:
  sltiu a2, a2, 279
  mulhu a1, a0, s4
  sltiu a1, a3, -1208
  lhu a5, 228(gp)
  addi t2, t2, 966
  sw t0, 224(gp)
  lw a4, 4(gp)
  mulhu a0, a4, a1
  sub a2, t0, t0
  andi a1, a2, -1610
  csrr a3, minstret
  .2byte 0x0000
  sw s3, 36(gp)
  sh s3, 142(gp)
  beq s3, a3, L12
  addi t1, s4, -30
  addi a4, a1, -24
  addi t1, t0, -7
L12:
  .word 0xffffffff
  lw a2, 2(s10)
  add a2, a0, a5
  sra s2, a3, t2
  or s2, a0, a0
  j L13
  addi a1, a0, 1
L13:
  div t1, a3, t1
  slti s3, t2, 422
  blt t0, a1, L14
  addi a1, a2, -10
  addi t0, a5, 24
  addi a3, s4, 43
L14:
  div s2, a0, t1
  add s2, s2, a4
  mul a4, s4, s4
  bgeu a2, t0, L15
  addi a3, a2, 17
  addi a1, a0, 57
L15:
  sra s3, s2, t2
  sltu s3, a3, a4
  sltiu t0, s2, -1813
  sw a5, 8(gp)
  lw a4, 124(gp)
  j L16
  addi a4, s2, 1
L16:
  bge s3, a4, L17
  addi a2, a4, 54
L17:
  xor a3, a4, t0
  lw t2, 2(s10)
  sll s4, s2, a2
  j L18
  addi t1, t1, 1
L18:
  sw t2, 60(gp)
  lw t1, 0(gp)
  remu s3, s3, t0
  xor t1, s3, a4
  or t2, s2, s2
  lw a3, 1(s9)
  addi t2, a0, -1537
  bgeu a2, t0, L19
  addi a5, a5, 3
  addi s4, a1, -41
  addi a1, t1, -36
L19:
  bltu a1, a1, L20
L20:
  and s3, t0, s3
  bge a0, s4, L21
  addi s3, a4, -10
  addi t2, s4, 20
L21:
  sb t1, 162(gp)
  ori a2, s3, 474
  slt a3, t2, a2
  slt a2, a5, s4
  slt a3, s4, t2
  lh t1, 3(s10)
  slti t2, s3, -207
  slt a2, a0, t1
  sltiu t2, s3, 561
  andi t1, a4, -1281
  sll t2, a3, s3
  or s3, a3, t1
  add a3, s2, a4
  lh t0, 2(gp)
  srli a0, s3, 1
  j L22
  addi a3, t0, 1
L22:
  lbu a0, 123(gp)
  ori a1, t2, 1310
  ori a1, t1, 1165
  slt t1, s3, t2
  and s2, s3, t2
  and a1, t1, a2
  srli a4, a1, 10
  lhu t0, 230(gp)
  sw a2, 244(gp)
  lw a1, 76(gp)
  add s4, t0, a1
  slli t0, t1, 24
  sub s4, a0, s3
  add a3, t0, s3
  and a0, a5, a0
  and t2, a5, t2
  .word 0xffffffff
  sh a0, 34(gp)
  sra t2, t1, a1
  .word 0xffffffff
  sltu t1, s4, a3
  sltu a1, a2, a5
  j L23
  addi s2, t2, 1
L23:
  csrr a5, minstret
  sra s4, a5, s2
  beq a1, a1, L24
  addi a4, a0, 9
  addi a2, t1, -59
  addi a5, t0, 53
L24:
  sltu s4, a1, s2
  lw a5, 2(s10)
  srl t1, a3, a4
  xor a2, s4, a3
  xor a4, s4, a1
  sltiu s4, a3, -610
  ori a2, a1, 233
  xori s3, t2, -509
  j L25
  addi a4, a5, 1
L25:
  lw a0, 2(s10)
  sw t1, 192(gp)
  sw t1, 188(gp)
  srl t1, s3, a1
  and a0, s2, a0
  j L26
  addi a3, a2, 1
L26:
  blt a5, a5, L27
  addi s3, a0, 11
  addi s2, s3, -52
L27:
  andi a3, a0, 45
  slt a0, a4, s2
  sw a0, 56(gp)
  lw s3, 192(gp)
  sll t0, a5, a3
  sltu a4, a0, t1
  xor a4, a2, t0
  mulhu s3, a3, a5
  srl a5, t0, s4
  xor a0, a1, a3
  j L28
  addi s4, a0, 1
L28:
  bgeu a5, s4, L29
  addi a3, a5, 39
  addi t1, a3, 8
  addi s2, s2, -21
L29:
  bne a5, a3, L30
  addi a2, t0, 63
L30:
  sw a2, 8(gp)
  sltu a5, s3, a1
  andi a4, a0, -1948
  lbu t0, 167(gp)
  slt t2, s4, a2
  and a3, s3, a1
  rem a2, a3, a2
  sw t0, 36(gp)
  lw s2, 176(gp)
  sw s4, 144(gp)
  ecall
  sw t0, 40(gp)
  lw s3, 80(gp)
  bge a3, a1, L31
  addi a4, a4, 28
L31:
  j L32
  addi t1, s3, 1
L32:
  lbu t1, 12(gp)
  srli a0, a1, 22
  slli a0, s3, 30
  mulhu s3, s3, a0
  j L33
  addi a3, s4, 1
L33:
  sw s3, 32(gp)
  lw s3, 44(gp)
  slt a0, s4, a2
  add s4, s3, a3
  srl t1, s4, s3
  sltu s3, a3, t0
  sltiu s4, t0, -275
  slti a3, a1, 164
  sh t1, 3(s10)
  lb s4, 147(gp)
  xori t0, s4, 59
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

