  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1727061209
  li a1, 533714293
  li a2, 1708223683
  li a3, 2051644689
  li a4, -161192633
  li a5, 1790350689
  li t0, 523572136
  li t1, -1155756559
  li t2, 1331315384
  li s2, -1070016122
  li s3, 1988567048
  li s4, -88140980
  sll a2, a1, a4
  sll t0, a1, a4
  sub a3, a3, t1
  sll t1, t0, a5
  and t0, s2, a1
  sltu t2, t2, a0
  srli a0, a5, 2
  srai a4, a4, 28
  addi a4, a5, -792
  remu t0, a1, s3
  rem t1, s3, s4
  mulhu a3, t1, s2
  add s2, t0, a1
  bgeu s2, s2, L1
  addi s4, t0, -34
  addi a5, a5, 25
  addi a5, a1, -53
L1:
  slt a0, s3, t0
  addi a2, a0, 1779
  sw a5, 32(gp)
  sw s3, 192(gp)
  lw a3, 232(gp)
  remu a4, t2, a4
  add t0, s3, s2
  xori s3, a3, -403
  sll a1, a1, a2
  xor a4, s3, t2
  lb s2, 122(gp)
  beq s3, t0, L2
  addi t1, a5, -53
L2:
  slt s4, a4, a1
  j L3
  addi t0, t1, 1
L3:
  add s3, t2, s3
  j L4
  addi a4, a3, 1
L4:
  add a3, s2, t0
  and t0, s3, t0
  addi a4, a2, -1854
  blt a2, s4, L5
  addi a1, a4, 54
  addi s4, a0, -38
L5:
  sub t0, t1, a1
  sltu s2, s2, a0
  slti s3, t2, 703
  slti s4, a4, 605
  srl a1, s2, t2
  ori a4, a3, 2042
  sra t1, a3, s2
  xori t2, t1, -1816
  xori a2, s4, 198
  slli s3, a2, 4
  xor s4, a4, s4
  ori a1, t2, 1720
  beq a5, a5, L6
  addi t1, a0, -6
  addi s3, a1, 23
  addi a2, s4, -28
L6:
  lbu s3, 180(gp)
  or t2, s3, a0
  xori a3, a3, -1792
  remu a2, s4, a5
  srl t1, a2, s4
  xori a1, t2, -1669
  and t1, t2, s2
  sw t2, 180(gp)
  lw a1, 164(gp)
  xori a5, t0, 1371
  slti t2, s2, -571
  sub a4, t1, t1
  sw t2, 92(gp)
  blt a0, a3, L7
L7:
  slt a2, a1, a3
  andi a0, a3, -1532
  xori a5, a5, -432
  xor a3, a2, s4
  xor t0, a0, a4
  bge a2, t1, L8
L8:
  or a0, a4, s2
  sw s3, 28(gp)
  lw a3, 112(gp)
  xor t0, a1, s4
  xor a1, a4, a2
  or s3, t1, t1
  sb a2, 2(gp)
  xori a3, a3, 1510
  lb t2, 12(gp)
  bne a4, t1, L9
  addi t0, t2, -46
  addi a2, a1, 27
  addi a1, a1, -10
L9:
  sra s2, a2, t0
  and s2, t2, t0
  sll a2, a2, a5
  srai a2, a3, 29
  blt t2, a0, L10
  addi s3, t2, 12
  addi a0, a4, -5
L10:
  xor a1, s3, a5
  sltiu t0, s3, 653
  ori s4, a0, 1057
  andi s2, a3, -1541
  and t2, a2, s3
  slli a4, s4, 1
  j L11
  addi t1, t2, 1
L11:
  sltu t2, a0, a4
  bge a1, t1, L12
  addi t0, a2, 13
  addi a3, s2, -35
L12:
  lb s2, 146(gp)
  sltu a4, a2, a3
  sll a1, a2, s3
  slli t1, a5, 0
  sw a5, 32(gp)
  sw t0, 48(gp)
  add a1, a5, a3
  andi a3, a5, 1691
  xor a4, a3, a2
  lbu s3, 129(gp)
  xor s4, a0, t2
  sub a1, s4, t0
  sltu s4, a0, t1
  beq s2, s2, L13
  addi s3, t0, 10
  addi t1, a5, -39
L13:
  srl s3, s2, a4
  divu t1, a4, t0
  xor t1, t1, a5
  sw a2, 108(gp)
  lw t2, 108(gp)
  sh a3, 68(gp)
  sub t1, t2, t2
  sw a2, 0(gp)
  lw a3, 44(gp)
  j L14
  addi a5, a1, 1
L14:
  or s3, t0, a5
  rem s4, t0, s4
  slt a4, a4, t2
  bltu s4, a5, L15
L15:
  srai a5, a5, 20
  sra t2, a2, s2
  sub t1, a0, a1
  srl a3, s3, t1
  add s3, a3, a0
  slli a1, s2, 22
  sw t1, 148(gp)
  mulhsu a2, t1, s3
  sltiu a0, a0, 1161
  sltu a0, a0, a1
  ori a0, a0, -1440
  blt a1, a4, L16
L16:
  rem s3, a5, a5
  add t0, a1, s4
  srai t1, a2, 23
  sll t0, a2, s3
  slt a2, a2, s2
  andi t2, s2, -909
  sh t0, 236(gp)
  add a0, a1, s3
  sw a5, 4(gp)
  lw a5, 24(gp)
  sltiu s2, t1, -1596
  xor t2, t1, a2
  lbu s4, 154(gp)
  sltiu s4, a0, 1262
  sub a5, a4, s2
  slt a4, t2, a1
  srai s3, s4, 30
  mulhsu s2, t2, a5
  xori t1, t1, 263
  blt a3, a2, L17
L17:
  sll a0, a2, a2
  slt a1, a5, s3
  mul s2, t1, a3
  sll a1, a5, a4
  sw s2, 248(gp)
  sw t1, 192(gp)
  lw s2, 112(gp)
  srl s3, a0, a5
  j L18
  addi t0, a2, 1
L18:
  andi a2, s2, -393
  and s2, a4, t1
  mulhu a0, s2, a0
  or a2, a3, s4
  ori s4, t0, 1142
  srl t0, s3, s2
  slt s3, a0, a2
  srl s2, t0, s4
  sll a4, a5, a3
  j L19
  addi t0, s3, 1
L19:
  bltu t2, s3, L20
L20:
  slti a0, a0, -806
  sra t2, t1, t0
  sw a4, 212(gp)
  srai a4, a3, 6
  slt t0, t0, s3
  or t1, t1, s4
  xor s4, t0, a5
  lh s4, 240(gp)
  and s4, t2, s4
  mulhu s4, a4, s4
  blt a5, a5, L21
  addi a5, t0, -48
  addi a1, a1, -25
  addi a2, t2, -45
L21:
  sltiu a1, a4, 849
  bne a3, s4, L22
  addi a5, s4, 6
L22:
  lbu t0, 198(gp)
  lb t2, 59(gp)
  or a3, s4, s4
  ori t2, t0, -1124
  and a0, a5, t1
  slti t1, a2, -1076
  sll a2, s2, t0
  bgeu t1, a3, L23
  addi a3, s2, 47
  addi a4, a0, 10
L23:
  andi s4, a0, -651
  lh a3, 114(gp)
  sw a5, 248(gp)
  j L24
  addi s3, t2, 1
L24:
  sw a0, 168(gp)
  lw a3, 4(gp)
  ori t2, t0, 50
  sltu a4, s4, a3
  ori t0, a3, -1927
  sb a5, 69(gp)
  and a3, t1, s4
  xor a0, a5, a5
  sub s2, t2, s4
  xori a1, a5, -893
  mulhu a2, s2, t1
  slt s3, a4, s4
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

