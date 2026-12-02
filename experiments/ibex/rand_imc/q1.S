  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1820964774
  li a1, -141138291
  li a2, -908289228
  li a3, -1235332377
  li a4, 2023384643
  li a5, -1845309147
  li t0, -1317323898
  li t1, -1765817515
  li t2, -573313803
  li s2, -747202894
  li s3, -412770719
  li s4, -1252980662
  sltiu a4, a3, 643
  lb a4, 117(gp)
  add s4, s3, t0
  j L1
  addi a3, t2, 1
L1:
  xor s4, a5, a0
  mulhu a2, a0, t0
  sll a2, t0, s3
  sra s2, t1, a2
  j L2
  addi t2, a4, 1
L2:
  lbu a0, 16(gp)
  sltiu s4, t1, 1725
  bne s3, a2, L3
  addi a2, a1, -26
  addi a4, a5, 32
  addi a1, a0, 25
L3:
  srli a3, a4, 5
  or a2, a4, t1
  addi t2, a5, 250
  sw a0, 200(gp)
  slli s2, a0, 17
  srai a3, t2, 20
  sltiu a2, a4, 936
  or t0, s3, a0
  mulh a3, a2, s3
  sra a1, a5, a0
  j L4
  addi a3, s3, 1
L4:
  andi s3, s3, -1004
  srai t2, a5, 19
  lh a3, 232(gp)
  blt a0, s2, L5
  addi t1, s3, -51
  addi a4, t2, -12
  addi a0, t1, -50
L5:
  sltu t1, s3, a4
  add t1, s4, s3
  sub a4, s2, s3
  sb t1, 37(gp)
  slli t0, a1, 15
  andi s3, t2, -473
  sw s4, 96(gp)
  lw a2, 16(gp)
  slt t2, s4, s3
  add a1, s2, t2
  sltiu t2, a2, 1892
  sra a1, a1, a0
  sw s2, 44(gp)
  addi a2, s4, 313
  sb a1, 147(gp)
  srl t0, s3, t2
  sll s4, s4, s3
  lb a3, 123(gp)
  and t0, a2, s2
  slli t1, a3, 12
  slti a0, a3, 114
  sltu t0, a2, a4
  bltu s3, s3, L6
  addi t1, s2, 3
  addi a0, t1, 13
L6:
  sra s3, a0, a5
  j L7
  addi a0, t0, 1
L7:
  srl t0, a2, t1
  bgeu a2, t0, L8
  addi a4, a5, -10
  addi s3, s2, 8
  addi t0, a2, -22
L8:
  rem t1, a4, a3
  j L9
  addi t2, a0, 1
L9:
  lh a0, 146(gp)
  sw a4, 184(gp)
  sub a2, t1, s4
  slti s2, t1, -1547
  srl t1, a4, a5
  slt a1, t2, a3
  mulhu t0, s4, t0
  sltu a0, a5, s4
  and a2, a4, s4
  mulhsu t2, s4, a4
  mulhsu s4, s4, a1
  sub t2, a3, t1
  sw t1, 92(gp)
  lw t1, 80(gp)
  srli t1, a0, 4
  mul a2, s3, a0
  or a0, a2, a4
  srl s3, a2, s4
  sltu a3, a5, a2
  andi s4, t0, 423
  and a4, t2, t0
  sb s4, 193(gp)
  remu a2, a4, a3
  slli s2, a3, 5
  ori s3, t0, -611
  sw s2, 204(gp)
  lw t2, 180(gp)
  sw a2, 156(gp)
  slt a0, t0, a5
  sra s3, s4, t2
  lb a3, 6(gp)
  srli s3, s3, 28
  ori t0, s3, -1730
  lb a5, 37(gp)
  addi a5, a1, 1788
  andi a3, a4, -389
  xor a2, t2, t2
  and s2, a1, s4
  slti s2, a0, 1349
  lbu s2, 172(gp)
  or s3, t2, t2
  ori a0, a0, -446
  xor a5, a2, a1
  sll t2, a4, a2
  add a3, a3, s4
  rem a4, s3, s2
  srl a5, a1, t0
  addi a5, s4, -1163
  sub t2, t1, s4
  xori a2, a0, -742
  sltu t2, a2, t2
  sub s4, t0, t1
  and a4, a5, s3
  sltu a3, s3, s3
  bgeu a0, s4, L10
  addi a5, s2, -50
L10:
  sltiu s3, a2, -1684
  sra a3, a2, a3
  and t0, a2, t0
  slti t2, s2, -1408
  bne a0, t0, L11
  addi s3, s3, -24
  addi s3, s4, 1
  addi t2, s2, 52
L11:
  sh a1, 230(gp)
  slt s4, a3, a0
  add s4, s3, s2
  sra a3, a5, a3
  sltu a0, s3, a3
  bge t1, t2, L12
L12:
  or s4, a5, a1
  xori a2, a0, -569
  add s2, a1, a0
  sltu a1, a1, a2
  bgeu s3, a0, L13
L13:
  sub a2, s3, t2
  srli s3, a4, 21
  bltu a5, t1, L14
  addi a5, s2, -27
L14:
  xor t1, t0, s4
  sb s3, 100(gp)
  slt t1, a5, t2
  xor t1, a4, a5
  or a3, t0, a5
  sw a0, 92(gp)
  lw a5, 52(gp)
  slti s2, t2, 1990
  or s3, a5, a4
  blt a0, s4, L15
  addi t0, t2, -37
L15:
  xor a2, t1, a0
  xor t2, t0, s2
  xor a1, t2, a1
  sh t2, 2(gp)
  sll a1, a3, a0
  sub a4, s4, t1
  and t1, s3, t0
  srl a4, t2, s2
  sw s4, 172(gp)
  sub t0, t1, s3
  sra a5, t0, t2
  bge a0, a4, L16
  addi a5, a5, 61
  addi s4, a2, 18
  addi a2, s4, -33
L16:
  sltiu s2, t2, 1382
  bltu a4, a4, L17
L17:
  divu t1, a0, a3
  ori s4, a3, 146
  xori a5, s4, -1570
  mulhu t2, s2, t0
  slti a5, a2, 1174
  srai t1, t2, 25
  sub s4, a1, a0
  sll a3, t1, a3
  bne a0, s4, L18
L18:
  sltu a4, t1, a4
  add t1, a1, a5
  and t2, a0, t1
  bge t0, t1, L19
  addi s2, t2, -53
L19:
  bgeu a2, a1, L20
  addi t2, a4, -14
L20:
  bne t0, s3, L21
  addi a1, t0, -8
L21:
  sw s3, 244(gp)
  lw s2, 188(gp)
  sltiu a4, t2, 241
  ori s3, t1, -430
  srl t2, t1, a3
  sub s3, a1, t1
  sll a5, s3, t1
  ori a3, a4, -185
  sra a5, a3, a3
  sw s2, 112(gp)
  lw s4, 32(gp)
  or t2, a5, t1
  sw a2, 24(gp)
  lw a2, 20(gp)
  mulh a5, a5, a1
  or s3, s2, a2
  mul a2, t0, t0
  lb s3, 8(gp)
  slt s4, t0, t2
  or s2, t0, t1
  bgeu s4, t1, L22
L22:
  sll a2, t1, s4
  sub a2, s2, a5
  slti a4, s2, -1190
  lbu a0, 47(gp)
  lhu a2, 202(gp)
  sll a1, s4, a1
  beq s2, a1, L23
  addi t2, s4, 23
  addi s4, t0, -18
L23:
  add a0, t2, s4
  mul a2, t0, s3
  xor s3, s4, a3
  or s4, a1, s2
  lb s2, 6(gp)
  sub a3, a2, a3
  rem t1, a0, t2
  sb s3, 131(gp)
  sw a1, 168(gp)
  srai s2, t0, 18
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

