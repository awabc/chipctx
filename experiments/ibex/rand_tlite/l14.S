  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -609253657
  li a1, -1253585569
  li a2, -375701499
  li a3, 631035130
  li a4, -297415610
  li a5, 303783243
  li t0, -756951631
  li t1, 1529220353
  li t2, 1431818359
  li s2, -574037000
  li s3, -536440848
  li s4, 2071904602
  li s9, 0x40000000
  li s10, 0x1ffffc
  lb t2, 46(gp)
  xori a2, a2, -1010
  srl s3, s4, a3
  beq a2, a1, L1
L1:
  sub a1, t1, t1
  .word 0xffffffff
  csrr a0, minstret
  sub t0, t1, a1
  srai t2, s2, 13
  ebreak
  slt a4, a5, s3
  slti t2, t0, 387
  sb s2, 15(gp)
  ecall
  ebreak
  slt s4, a3, s3
  sw a4, 128(gp)
  lw a2, 104(gp)
  sb t1, 210(gp)
  slli a3, a5, 4
  add a2, a4, a0
  or t1, a1, a3
  srl a2, a5, s3
  j L2
  addi a5, s2, 1
L2:
  sub a4, t2, s3
  bltu s2, a0, L3
  addi a1, t0, 47
  addi a4, a2, -64
L3:
  div s2, s3, t2
  blt s4, a1, L4
L4:
  xor a3, t2, a2
  xor s4, a4, t0
  blt a2, a2, L5
L5:
  ecall
  and a2, t2, s4
  xor a1, s3, a3
  srli a3, a2, 0
  xori a0, a0, -1831
  remu s3, t0, t2
  lb s4, 155(gp)
  srl s4, a5, t2
  bge a4, a3, L6
  addi s2, a4, -63
  addi t1, t1, 14
L6:
  lh s4, 238(gp)
  and s2, t0, a2
  csrr t1, minstret
  srai a3, s4, 17
  csrr s4, minstret
  and t1, a4, a4
  .word 0xffffffff
  sub t2, a3, t0
  ebreak
  csrr t0, 0x5c0
  or a1, t0, t0
  csrrw a0, mscratch, s2
  sll a2, a5, s3
  lbu a2, 210(gp)
  ecall
  ebreak
  srl a0, a3, a4
  sb s3, 87(gp)
  addi t2, a1, -463
  slti a3, a5, 1207
  sub a4, t0, a1
  add t2, a3, a0
  blt a2, s2, L7
  addi t2, a4, -43
L7:
  add t0, s3, t1
  sw t1, 56(gp)
  lw s2, 76(gp)
  lbu a4, 46(gp)
  bne a3, a0, L8
  addi t1, a3, 6
  addi s2, s2, -23
L8:
  sw t0, 172(gp)
  sb a1, 38(gp)
  sub a0, s3, a2
  slt a3, t2, a3
  add a2, a4, t2
  c.ebreak
  or a4, a3, a3
  xor s3, s2, a4
  srl t0, s4, s4
  and s4, t1, t0
  and s3, a2, s4
  ecall
  beq a2, s4, L9
  addi t0, a0, 27
  addi s2, t1, -62
L9:
  sltiu t0, t0, -989
  lbu a5, 251(gp)
  srai a1, a0, 24
  and a3, t0, t1
  csrr a2, minstret
  sltiu a5, t2, -639
  sll a5, a1, a0
  bne a3, s3, L10
  addi s2, s2, 52
L10:
  and a2, a0, a4
  or t0, s2, s3
  ecall
  and s4, a5, s2
  sra s3, s3, a5
  sw a5, 156(gp)
  lw a3, 20(gp)
  sw a2, 220(gp)
  lw t2, 8(gp)
  sb t2, 243(gp)
  sh t0, 138(gp)
  sb a0, 198(gp)
  sw a4, 164(gp)
  sub s3, t2, t0
  mulhsu a3, a5, s3
  ecall
  div a4, a1, a3
  and s4, a4, a5
  div s2, a3, a4
  remu s3, s3, t0
  sltu s4, a0, a4
  srl a3, s4, a3
  srli t1, a1, 30
  lb a1, 121(gp)
  bltu t0, a4, L11
L11:
  slt a4, a5, t0
  bltu a4, a2, L12
  addi a3, s2, -25
L12:
  sll a4, s4, t0
  lb s2, 219(gp)
  sll a1, s3, a1
  or s2, t0, s2
  ecall
  blt a2, a5, L13
L13:
  sh t1, 254(gp)
  csrrw a3, mscratch, a5
  sw t2, 176(gp)
  lw t1, 248(gp)
  sra s3, a4, a1
  sub s3, a4, a2
  ecall
  ebreak
  bgeu a0, a5, L14
  addi t2, a0, -38
  addi a3, s4, -14
L14:
  beq s3, s4, L15
  addi a2, t2, 33
  addi a3, a1, -9
  addi t2, s4, -1
L15:
  srl a3, a1, a5
  .word 0xffffffff
  csrr a4, minstret
  sll s2, a5, a2
  bltu a3, t2, L16
  addi a1, t2, -22
  addi s2, a1, 1
L16:
  xor t1, t0, a4
  slt t2, a4, s2
  bgeu a4, a2, L17
  addi s3, a1, 15
  addi s3, a0, -37
L17:
  srl a5, a5, t0
  addi t0, a0, -440
  sh s3, 164(gp)
  ori a5, a0, 346
  slt s2, a0, t2
  sra a5, t1, s4
  mulhu a2, s4, a3
  sub t2, a1, a0
  lb a3, 252(gp)
  .word 0xffffffff
  csrr a2, minstret
  blt a2, s2, L18
  addi a3, t1, -50
L18:
  sll a1, a0, a1
  sw t2, 188(gp)
  lw a3, 56(gp)
  add t0, t0, a2
  sh t1, 222(gp)
  blt s2, t1, L19
  addi t1, a3, -22
L19:
  sw t1, 220(gp)
  lw a5, 16(gp)
  sltu a0, t1, a4
  srl t2, a5, s2
  sw a4, 60(gp)
  lw t0, 180(gp)
  lh a5, 246(gp)
  sltiu a3, a4, 55
  andi a0, a0, -768
  ori t0, s2, 689
  lh t2, 22(gp)
  sltiu a5, a5, -833
  sw s3, 208(gp)
  lw a5, 168(gp)
  div t1, t1, a2
  lbu t1, 24(gp)
  or a4, a1, a0
  addi a5, a2, -1438
  add a3, t2, a3
  and s4, a2, t2
  mul s4, t0, s3
  beq t2, t0, L20
  addi s3, s3, -49
  addi a0, s3, 52
L20:
  ori a1, s4, 1565
  sll s4, t1, a1
  ebreak
  .word 0xffffffff
  csrr s2, minstret
  bltu a5, a5, L21
  addi s3, a3, -35
  addi s3, a4, -33
  addi t1, a2, -8
L21:
  srli a0, s4, 13
  srli a0, a2, 4
  srl a1, s3, a2
  sll a0, a1, a5
  lbu a1, 208(gp)
  sw t2, 164(gp)
  lw a5, 200(gp)
  srl t1, a1, a4
  mulhu t1, t1, s2
  sb s4, 77(gp)
  sw t1, 176(gp)
  ori a5, a2, 942
  .2byte 0x0000
  ori a0, a1, 507
  or t1, s3, s3
  sh s2, 108(gp)
  xori a3, a4, 708
  mul a2, a3, t2
  and a0, t1, s3
  ecall
  sub a2, t0, t1
  xori a2, a0, -877
  srl a0, s3, s4
  sltu a3, s3, t1
  add s4, s3, a1
  sw a2, 212(gp)
  csrr a2, minstret
  or a0, a0, a1
  lhu s4, 226(gp)
  mulhsu s4, s4, t1
  ecall
  andi a4, s4, 751
  sh t1, 116(gp)
  mulhu a3, t2, a3
  and t1, a5, s2
  xori a1, t2, -818
  .2byte 0x0000
  xor t0, a0, t0
  csrr a4, 0x5c0
  srl t2, a1, t2
  slt s4, t2, a4
  or t1, a0, a3
  sw a4, 100(gp)
  lw s3, 184(gp)
  xor a0, a0, s3
  xor a0, a4, s2
  and a4, s2, a0
  and t2, a2, a2
  sra a2, t2, t2
  lbu a2, 126(gp)
  bge s4, a1, L22
  addi a4, s4, 62
L22:
  lbu s4, 80(gp)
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

