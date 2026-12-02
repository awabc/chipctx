  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 503546058
  li a1, 1866828555
  li a2, -2077729229
  li a3, 1392240476
  li a4, -1628593006
  li a5, 1322710650
  li t0, 314963702
  li t1, -1898660583
  li t2, 1777026106
  li s2, -1172438577
  li s3, 311822104
  li s4, 1863066779
  li s9, 0x40000000
  li s10, 0x1ffffc
  div a2, t1, s2
  slti a0, a4, 618
  div t2, a2, a3
  lh t0, 3(s9)
  slt s3, s3, a1
  mulhsu a1, a4, a0
  sw a3, 144(gp)
  and s3, t1, t1
  slli s4, a1, 12
  mulhsu t0, t0, s3
  sltiu a0, a3, 2031
  sll a3, t0, a3
  sw a5, 144(gp)
  lw s4, 20(gp)
  sw a1, 244(gp)
  lw t1, 92(gp)
  sltiu s2, a1, 1491
  sll a0, a0, t0
  andi t0, a2, -1480
  slt s2, s4, a1
  srl a3, s4, a5
  sub a0, s3, a0
  ori a3, t0, 1155
  sltu t1, a4, s4
  blt s2, t2, L1
L1:
  slti t2, t1, -447
  sll s4, t1, a3
  sh a4, 126(gp)
  sltu a5, s2, a0
  sra a2, t2, a4
  lbu t2, 55(gp)
  sw a3, 16(gp)
  lw t1, 60(gp)
  andi s4, t2, -1942
  sub s3, a4, a5
  ori a4, a3, -323
  lw a4, 0(s9)
  ecall
  j L2
  addi a5, s3, 1
L2:
  and a0, a4, a5
  lb s3, 164(gp)
  sltu a4, a1, s4
  add a0, t2, a0
  srl a0, s4, a4
  rem a2, t1, t2
  sw s2, 248(gp)
  .2byte 0x0000
  xori a3, a0, -149
  remu a5, a1, t0
  or a1, a4, t1
  sltu a0, a2, a2
  xor a0, a5, a1
  rem t0, a3, a5
  slt t0, a0, t0
  ori a2, a0, -1425
  sw s2, 36(gp)
  lw s3, 172(gp)
  .2byte 0x0000
  xor a0, t1, s3
  slti t2, t2, -2010
  xor t0, a2, a3
  sw a4, 76(gp)
  lw s3, 252(gp)
  andi a0, t0, 1104
  sra t1, t2, a2
  bne t2, s4, L3
  addi t1, a3, 54
  addi s2, s4, 4
  addi s3, t2, -21
L3:
  ori s3, s3, -631
  lb a2, 106(gp)
  sw a1, 68(gp)
  xor a5, a5, a2
  sw s4, 44(gp)
  lw s2, 144(gp)
  lh t1, 238(gp)
  remu t2, t1, a5
  lh s4, 218(gp)
  bge a1, t2, L4
L4:
  srl s4, a3, a5
  srai a2, a0, 2
  blt t1, a2, L5
L5:
  csrrw s3, mscratch, t1
  sll t1, s4, t2
  sltiu t1, s4, 389
  sub s3, a3, t2
  sltu s4, t2, a5
  mulh s3, a0, a4
  bgeu a3, s2, L6
L6:
  rem a2, t2, a1
  srl s4, t0, a2
  or a3, a0, s2
  lh s2, 120(gp)
  mulh a0, s3, a3
  mulh a4, a2, a4
  divu s2, a5, a3
  slti s2, a3, 1791
  .word 0xffffffff
  j L7
  addi t1, s2, 1
L7:
  srl a5, a3, t0
  slt t1, a4, s2
  or t0, a4, a0
  bge a3, s3, L8
  addi t1, a3, 9
  addi t2, t1, -37
  addi a2, s2, -21
L8:
  bgeu s3, t2, L9
  addi t1, a5, -12
  addi s3, a5, -23
L9:
  blt s4, a5, L10
  addi a2, s2, -22
L10:
  sub s3, a0, s4
  divu a0, t0, t0
  srl a4, a4, a3
  add s2, a3, s3
  rem s3, a2, a0
  addi s4, s4, -1638
  xori a3, a3, 954
  csrr a0, minstret
  lh a2, 202(gp)
  bltu a3, t0, L11
  addi t2, t1, 27
L11:
  add s4, a2, s4
  mulh t1, a3, t0
  srai s3, a2, 13
  lhu t2, 60(gp)
  lw t2, 2(s10)
  sw t1, 8(gp)
  lw t1, 236(gp)
  slli a0, t2, 29
  csrr t2, minstret
  blt a1, a3, L12
  addi a5, a5, -14
  addi t2, t1, 29
  addi s4, a5, 44
L12:
  sltu s2, s4, t0
  mul s4, a2, a0
  mulhu t0, t0, a0
  rem s4, a0, a2
  slt s2, s3, a0
  srl a4, s4, a4
  sw a5, 3(s10)
  addi t1, a1, 1435
  sb s2, 131(gp)
  sub s4, a4, s3
  add a5, t1, a5
  remu s3, t0, a4
  sh a2, 242(gp)
  srli t1, s2, 18
  sltu s4, a4, t0
  mulhu s2, a5, t2
  csrr t0, 0x5c0
  sb a3, 204(gp)
  sra s2, a2, t1
  lw a2, 2(s10)
  ori a1, t1, 846
  sb t0, 186(gp)
  or t1, a5, a1
  srl a2, a3, t2
  add s2, a3, a5
  lhu a3, 60(gp)
  lw s2, 1(s9)
  lb t0, 31(gp)
  lh t0, 3(s10)
  j L13
  addi a3, s4, 1
L13:
  slti a4, a5, -890
  csrrw a1, mscratch, t0
  add t1, a0, a5
  ori t2, a2, 648
  sw a0, 72(gp)
  lw t0, 224(gp)
  j L14
  addi t2, a3, 1
L14:
  sb s4, 162(gp)
  srai s4, a4, 23
  sw t1, 232(gp)
  lw s4, 120(gp)
  srl t2, t0, t2
  srl a5, s2, a2
  slt s3, s3, t2
  csrrw s2, mscratch, a1
  or a3, s3, t0
  bge t0, a0, L15
  addi a0, s4, 53
  addi a3, a1, -57
  addi a1, t0, -37
L15:
  ebreak
  slli s4, a0, 14
  sll t2, a1, t1
  sw s4, 44(s9)
  slli s3, t2, 14
  slli s2, a5, 26
  slt a0, a3, t0
  rem t0, t2, a1
  or t2, s2, s2
  sub a5, s4, a1
  bgeu s2, s2, L16
  addi a0, a5, -51
  addi s4, a1, 21
  addi t0, a5, 30
L16:
  sw a5, 3(s10)
  lhu a2, 148(gp)
  j L17
  addi s2, a2, 1
L17:
  andi s2, a4, 593
  csrrw s4, mscratch, a3
  bge a5, t1, L18
  addi a3, s3, 45
  addi t1, a2, 47
L18:
  add s3, s3, t1
  sltiu t2, a0, 511
  bge a3, t1, L19
  addi t2, a4, -50
  addi a4, a4, -48
  addi t2, s4, 62
L19:
  srl t2, s3, s4
  bge a1, s4, L20
L20:
  sw a0, 44(s9)
  bgeu a3, t2, L21
L21:
  and t1, a3, t0
  addi t2, t2, 217
  sub a0, t1, a3
  srl t0, a5, a1
  rem a5, a1, a4
  sltu s4, a5, t0
  add a0, t1, s3
  sltu s3, a0, t1
  andi s4, t2, -1985
  and t0, s3, t0
  beq a5, a0, L22
  addi t0, a0, 4
  addi t2, s3, -39
L22:
  sh a0, 230(gp)
  sub s3, s4, a0
  xor t2, a3, a4
  sltiu a2, a2, -1538
  bne s2, a3, L23
  addi t1, t1, -36
L23:
  add s4, s3, a0
  .word 0xffffffff
  lw a0, 2(s10)
  lb t2, 122(gp)
  lb a2, 112(gp)
  sw s4, 176(gp)
  lw t0, 248(gp)
  sub a5, t0, s3
  sw a1, 96(gp)
  sra s4, t1, s3
  mul t2, a4, s2
  srai t0, a1, 18
  sltu a5, t2, t2
  slli s2, s4, 17
  sll s4, t2, s4
  bne s2, t2, L24
  addi a0, a0, -21
L24:
  .word 0xffffffff
  sw a0, 16(gp)
  bge s2, a5, L25
L25:
  xor a5, a4, a1
  remu a5, s3, a2
  addi s3, t0, -44
  sra s4, a1, t1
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

