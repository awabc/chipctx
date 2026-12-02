  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1722743868
  li a1, 1378699433
  li a2, 1315666862
  li a3, 1307801222
  li a4, 2024352076
  li a5, -584395124
  li t0, 660392935
  li t1, 816915792
  li t2, 1058868129
  li s2, -1557264972
  li s3, -967182111
  li s4, -39809304
  and a5, a5, a2
  ori a0, a1, -1228
  lhu s4, 158(gp)
  and t1, t0, a3
  or t1, a3, a2
  and s2, t2, a3
  ori a2, s2, 1662
  mulhsu a3, s3, t0
  sw t0, 196(gp)
  sw a2, 16(gp)
  remu a1, s4, a1
  slli s4, a3, 13
  sub a1, s4, t0
  sltiu a4, a3, -1869
  xor s4, a4, s3
  srl a5, t1, a0
  div a3, a1, a4
  bne a0, t1, L1
  addi s3, a2, -56
  addi s2, a5, -63
L1:
  divu s3, s3, t2
  lhu a5, 136(gp)
  sltu a0, a1, a3
  srl a5, s2, t2
  bgeu a5, a3, L2
  addi a3, s2, 16
  addi t2, a5, 35
  addi s2, a0, 42
L2:
  andi a0, t2, 1855
  xor a4, s3, a1
  bgeu a3, a5, L3
  addi t2, a0, 12
  addi a2, a5, -25
L3:
  sra s3, t1, t1
  mul a2, t1, a1
  sw a1, 228(gp)
  lw s4, 44(gp)
  or a5, t0, a3
  xor a3, a0, s3
  sw a0, 172(gp)
  lw t0, 252(gp)
  sub a0, s4, a1
  sra a4, t2, a5
  or s2, s2, a4
  bltu t2, s3, L4
L4:
  sra a2, s2, a5
  mulhsu s3, a0, a0
  xor s4, a5, a4
  addi s2, a0, -1233
  j L5
  addi s2, a0, 1
L5:
  slti a1, s2, 1973
  andi s3, a2, -600
  ori t1, a5, 1979
  or s3, a1, a1
  or t1, a2, t0
  sub a2, s2, a0
  remu s2, t0, a5
  or a5, t2, a3
  addi s3, t1, 1627
  sra s2, a3, t2
  mul a4, a3, a0
  sw s3, 76(gp)
  andi a1, a0, -629
  slti s3, t2, -673
  beq a3, t1, L6
  addi t2, t2, 27
L6:
  and s4, s2, s4
  ori a2, s3, 131
  rem a2, a5, a1
  mulh s4, s3, t2
  sltiu a4, a0, 828
  xor s4, a3, t0
  srai t0, a4, 14
  sw s4, 224(gp)
  lw t1, 100(gp)
  bltu t0, a1, L7
  addi t0, t2, -8
L7:
  sh a0, 122(gp)
  sltu a5, a1, t1
  slt s2, t0, s4
  sll a1, a0, a4
  sw a1, 164(gp)
  lw a2, 164(gp)
  addi t0, s4, -1543
  blt t2, t2, L8
  addi a1, a0, 13
L8:
  xor a2, a1, s3
  sub s2, a3, t1
  srli a0, t0, 16
  srl s4, a2, a2
  add a2, a2, a2
  or s4, t0, s4
  mulhsu t0, t2, a3
  bltu t0, t0, L9
  addi s2, s4, -2
L9:
  srli t2, t1, 8
  blt t1, s3, L10
L10:
  lh a2, 56(gp)
  sub a4, a1, s3
  or a0, t1, a1
  srl a0, t0, s2
  lh a0, 214(gp)
  xor a3, s3, t1
  sltu s2, t1, a4
  divu a1, a1, a0
  slt t2, s4, t2
  sw a0, 12(gp)
  lw a2, 200(gp)
  sw a0, 52(gp)
  sll a3, a5, a4
  srl t1, a4, s3
  sll t2, t2, a3
  sltu a3, a3, s2
  sll s3, t1, a0
  beq t2, a3, L11
L11:
  slti s2, a3, 1418
  srai s3, a1, 0
  ori a5, a4, -919
  sll s3, a1, a0
  j L12
  addi a5, s2, 1
L12:
  sltu s2, s2, t0
  sw t1, 252(gp)
  lw a5, 80(gp)
  lhu a4, 236(gp)
  lb a2, 99(gp)
  sltu s4, t2, s4
  add t0, a0, a1
  addi a3, a2, 1088
  sra s4, a1, s2
  and a4, a1, s4
  div a1, s2, s2
  xor a2, a5, s2
  sw a5, 224(gp)
  and a1, t1, s2
  sw s2, 212(gp)
  lw s3, 96(gp)
  srli a0, a0, 21
  sw a4, 88(gp)
  and s2, a3, a4
  sb t1, 139(gp)
  bgeu a5, s3, L13
L13:
  mulhu a3, s2, a4
  xori s2, s4, 919
  mulhu s4, a5, a2
  and a4, s2, a1
  slti a2, s2, 848
  mulhu a1, s3, a2
  addi s3, t0, 572
  and t2, s3, a1
  bgeu a1, a4, L14
L14:
  remu t1, a5, s2
  sub t1, a1, a4
  xor a1, a3, a4
  andi a4, a1, 1168
  lhu a2, 178(gp)
  sw t1, 160(gp)
  lb s2, 145(gp)
  andi a2, a4, 769
  bge s2, t0, L15
  addi s2, a5, -8
  addi t0, t0, 30
  addi s3, s3, 46
L15:
  sub s2, a1, s3
  or a0, s2, t2
  sub s2, s2, t1
  ori s4, t0, 395
  addi a2, s3, 1916
  ori s3, a3, 837
  sub t0, s4, a2
  and a2, a5, a1
  xor a2, t1, s2
  slt a5, s3, a0
  remu a5, a3, t2
  ori a4, a0, 1982
  sll s3, a3, s4
  ori a2, a3, -1337
  xori a3, a5, -172
  mulhsu a5, s4, a0
  sll a4, a1, s3
  divu a0, a5, a0
  sw a3, 200(gp)
  lw a5, 88(gp)
  or t0, t1, s4
  divu a2, a3, a0
  srl s3, a4, a0
  sll a1, t2, t0
  srl a0, s2, t1
  remu s2, a1, a2
  bne s2, a4, L16
  addi s3, s4, 52
  addi t1, a4, 20
  addi a1, a2, -16
L16:
  srl a2, s3, a4
  sltu a4, t0, t2
  lbu s4, 94(gp)
  sw a4, 216(gp)
  lbu a3, 49(gp)
  and a3, a2, t1
  remu a1, s4, a5
  xor a2, a4, s3
  xor t2, a0, s4
  srl s3, t2, s4
  xor t0, s3, a0
  bltu a4, a2, L17
  addi a5, s3, 16
  addi a0, t2, 23
L17:
  srai a0, a5, 4
  srl s2, t1, a2
  slti s2, a1, 1320
  bne s4, a2, L18
L18:
  sub s3, s2, a0
  sra a0, s4, a0
  sw a5, 156(gp)
  lw t1, 4(gp)
  and a3, a5, a5
  sll a1, a3, s2
  bne s4, a2, L19
L19:
  and t0, s2, s4
  sub t2, s2, a2
  add a2, a3, a2
  blt a3, s4, L20
  addi s2, a5, 36
L20:
  slt s3, a4, s4
  j L21
  addi t1, t2, 1
L21:
  lbu s4, 252(gp)
  sltu t1, t2, s3
  andi a5, s3, -1786
  slli t1, t0, 31
  sub a5, a5, a4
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

