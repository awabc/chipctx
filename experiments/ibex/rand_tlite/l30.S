  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1626486325
  li a1, 1436855408
  li a2, -45281936
  li a3, 222596653
  li a4, -475247856
  li a5, -2003160698
  li t0, 1727259085
  li t1, -2040849461
  li t2, -1967927988
  li s2, -1613613040
  li s3, 1571752162
  li s4, 994909299
  li s9, 0x40000000
  li s10, 0x1ffffc
  and a0, a4, a4
  sra a0, s2, t2
  and a3, t0, a5
  blt t1, s4, L1
  addi t2, t2, 44
  addi a4, s2, -35
L1:
  and s3, t2, a5
  sra s3, t2, s3
  mulhu a4, a0, t1
  sh a4, 126(gp)
  sltiu a5, a2, -209
  add t0, t0, t2
  sll a5, a3, a5
  csrr a2, 0x5c0
  sub a0, t0, t2
  sh s2, 222(gp)
  or a2, t0, a4
  srli a1, t2, 22
  slti s2, a0, -1132
  sw a4, 124(gp)
  sub s3, a3, a4
  bge a1, a2, L2
  addi a1, s4, 56
  addi t1, a1, -54
L2:
  beq s2, a0, L3
  addi t0, s4, 3
  addi a3, t2, 32
L3:
  ori a4, a0, -72
  slt t0, s3, s2
  sra a0, t2, a1
  sltu t0, a5, t1
  j L4
  addi s3, a1, 1
L4:
  j L5
  addi a5, s3, 1
L5:
  mul t0, t0, s2
  sll a3, a2, s2
  xor s4, a4, a2
  ori s3, s3, -432
  xor t2, a0, a0
  sltu t0, a2, t1
  rem a0, s4, t0
  and s4, s2, a0
  beq a5, s2, L6
L6:
  sw t1, 108(gp)
  lw a1, 108(gp)
  mulhsu a1, a4, t1
  sw s4, 40(gp)
  lw s2, 40(gp)
  slli s2, a0, 13
  ori t2, t1, -1847
  slti t0, s2, 952
  blt s3, s2, L7
L7:
  remu a0, a0, a3
  sub a2, a3, a0
  ecall
  sll s3, a0, a3
  csrr s3, minstret
  sub a4, a2, s4
  lh a1, 64(gp)
  sub a5, a0, s4
  sltu s4, s2, a5
  sll t0, t1, t1
  sll a0, s3, a2
  csrr a1, minstret
  lhu t1, 178(gp)
  bgeu a5, a3, L8
  addi t2, s4, -33
  addi a1, s4, -43
L8:
  beq t1, a2, L9
  addi a1, t1, -7
L9:
  xor a4, s2, a5
  or s2, t2, a2
  add t2, a1, a2
  andi s2, s4, 2029
  srl a2, t2, a1
  andi s2, s4, -1569
  sll a5, a5, a5
  or a4, a1, a0
  sw t0, 52(gp)
  lw a3, 176(gp)
  and t2, a4, t0
  ori a0, s2, -666
  andi s3, a5, -954
  sb a5, 201(gp)
  sltu a4, t2, t0
  sll a0, a1, s4
  sw a2, 60(gp)
  lw t1, 212(gp)
  csrr a4, 0x5c0
  csrr s4, minstret
  add a0, t2, a2
  rem t1, t0, t0
  xori t0, a0, -1135
  csrrw a4, mscratch, s3
  ebreak
  sll t0, t2, t0
  and a2, a3, a2
  bgeu a0, s2, L10
L10:
  sll s2, t1, a0
  bltu a3, t2, L11
  addi s4, t0, 12
  addi a2, a4, -46
  addi s2, a2, 19
L11:
  xor t1, a4, s2
  sltu t0, a2, a1
  xor a4, a1, s2
  and a1, s2, a3
  .2byte 0x0000
  sll t0, a1, a1
  sra s3, t1, s4
  xori a5, t1, 1672
  andi t2, s3, -625
  srai t1, a0, 14
  bltu s3, s4, L12
  addi a5, s3, -8
  addi s4, s3, 25
L12:
  or s3, s3, t0
  ori a0, t0, -1473
  sltu s3, a0, t0
  sub s2, t0, t1
  and a5, t1, a2
  sw t2, 68(gp)
  lw s2, 12(gp)
  addi a3, a3, -2012
  .2byte 0x0000
  xor s3, s2, t0
  add a1, a4, a2
  sltiu a3, t2, -394
  .2byte 0x0000
  ori t1, s4, 1703
  slti s2, a3, -1543
  .word 0xffffffff
  csrr a3, minstret
  sll s4, s4, s3
  sltiu s2, a2, 1820
  lh a4, 68(gp)
  bge a0, s2, L13
  addi a3, a4, 0
L13:
  srl a2, t2, s4
  .2byte 0x0000
  sw a4, 92(gp)
  lw a0, 0(gp)
  addi s4, a5, -1967
  and a4, t2, t2
  bge t1, s2, L14
  addi s3, s3, -5
  addi a5, s4, -33
  addi a2, a5, 15
L14:
  or t2, t1, a4
  xori a2, a3, 23
  j L15
  addi s4, a1, 1
L15:
  xori s2, a5, 240
  lb t2, 25(gp)
  slt a1, a5, a5
  sltiu a2, s2, 103
  .word 0xffffffff
  bge s2, t1, L16
L16:
  sll a4, a5, a3
  sltu a2, t0, a0
  and a3, t0, a3
  lhu t0, 222(gp)
  srl a2, a2, a5
  add s3, t2, s4
  sub a0, t2, a3
  ebreak
  slt a4, s3, a5
  xor a3, a5, t0
  slt a1, a2, s4
  srai a4, s4, 19
  add s4, s4, t1
  and a3, a3, s2
  .word 0xffffffff
  csrr a3, minstret
  andi t1, s2, -777
  and s2, a2, a3
  xor a1, t2, t2
  or s2, s3, a3
  add a3, a1, a1
  add a3, a3, t0
  addi s2, a5, 1860
  sll a3, s2, s3
  xori a1, s2, 1479
  srai s3, a4, 16
  lbu a1, 67(gp)
  csrr a2, 0x5c0
  add a2, t0, a4
  xor s3, a1, a1
  srai t1, a0, 2
  mulhu t2, a4, a0
  and s3, a0, t1
  xor t0, s3, a2
  sw t1, 60(gp)
  or s4, a4, a1
  srl t0, a4, s2
  slti a5, s2, 191
  sra t0, a3, s4
  slt a0, t2, a1
  ecall
  srl s4, a0, t1
  j L17
  addi t0, t0, 1
L17:
  andi a4, s4, 102
  mul a1, a3, s3
  bne a1, a1, L18
L18:
  ecall
  xori a1, s4, 206
  sltu t1, a2, a1
  sll t2, t0, t2
  c.ebreak
  bne t1, s3, L19
  addi a0, a5, 31
  addi a4, s4, -43
L19:
  csrrw a5, mscratch, a3
  or a0, a3, s3
  csrrw t2, mscratch, a1
  sw t2, 52(gp)
  lw a5, 224(gp)
  add t1, a4, a3
  srl s4, a1, t2
  or a2, s3, a4
  ebreak
  xori a4, a3, 352
  remu t2, t2, t2
  mulhsu t0, s2, s3
  sra s2, s2, t2
  bltu t2, t2, L20
L20:
  xori a4, s4, -764
  addi a1, a4, 1648
  sw a2, 236(gp)
  slt t2, a5, a0
  slti a1, t1, 1220
  sub a5, s2, t2
  ori s2, a5, 921
  sra a2, t0, t1
  sw a1, 172(gp)
  lw t1, 64(gp)
  mul a3, a3, a5
  sub a1, s2, a2
  sltiu a5, a0, 1210
  slti t0, a2, -424
  or a1, t1, a2
  sub a4, a4, a2
  bge a1, a0, L21
  addi a5, t2, -28
L21:
  sltu t2, t0, t2
  beq t1, a5, L22
  addi s2, a0, 28
  addi a3, a4, 47
L22:
  beq a3, a4, L23
  addi a4, a4, -6
  addi t1, s3, -32
  addi s2, t2, 43
L23:
  xor a2, a2, t2
  ecall
  ebreak
  slti s3, a3, 181
  srl a3, t2, s2
  .word 0xffffffff
  csrr a3, minstret
  sltiu t1, s4, 839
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

