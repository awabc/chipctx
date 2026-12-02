  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 514681822
  li a1, 856602035
  li a2, 1727704700
  li a3, -1449221611
  li a4, -194159874
  li a5, 1988431585
  li t0, 982353798
  li t1, -135809529
  li t2, -637626656
  li s2, -666953538
  li s3, 470311280
  li s4, -1055601287
  srl s3, a3, a4
  sw s2, 32(gp)
  xor t2, t1, a0
  sw t2, 148(gp)
  lw t0, 72(gp)
  div s2, a1, a3
  srl s4, s2, a2
  sltiu s2, s4, -1483
  slti s3, s2, -1275
  remu a1, t1, a1
  sub t2, a2, a4
  sll s4, s4, a0
  sra a5, a4, t0
  ori t2, a3, -1364
  srl s2, a2, s4
  xori a1, a2, -265
  addi t0, a5, 1495
  slt a5, t1, a0
  bltu a4, a0, L1
  addi t1, a4, 18
  addi a0, s3, 12
  addi a2, s4, 15
L1:
  srl t1, t1, s2
  bne a2, t0, L2
  addi a2, t2, 8
  addi a4, a4, -2
  addi a3, s3, -22
L2:
  srai a5, a5, 28
  xor a4, t2, a0
  or a3, a0, t2
  and s4, a5, s2
  sw s4, 208(gp)
  lbu t0, 96(gp)
  srai a2, t2, 5
  addi a3, t0, -1532
  srl s3, a5, a0
  sll t2, a5, a1
  slli a5, a1, 12
  andi t2, a1, -1701
  srl a2, s3, a3
  xor a1, a3, s2
  slt t1, a2, a0
  j L3
  addi s2, s4, 1
L3:
  slti a1, a1, 311
  j L4
  addi t2, s4, 1
L4:
  add a1, a5, a1
  mulhsu s4, s2, s3
  sll a2, s3, a5
  sltiu a2, s2, -1707
  sltiu s2, a1, 2036
  sw a3, 40(gp)
  lw s3, 164(gp)
  sw s3, 252(gp)
  j L5
  addi a5, a3, 1
L5:
  lhu s3, 224(gp)
  sra s4, t2, a1
  sra s2, a3, t0
  srli s4, a0, 2
  sll a1, s2, a5
  slti t2, s2, 1764
  j L6
  addi a2, a5, 1
L6:
  sb a0, 11(gp)
  remu a2, a2, a5
  sub a4, a4, a1
  div s3, s3, s4
  sltiu s4, t1, 1699
  andi t0, a1, -86
  sh a2, 30(gp)
  andi a1, a0, 818
  slti a5, t2, 512
  and a5, t1, s2
  sra t0, a4, t2
  sw t2, 20(gp)
  lw s3, 64(gp)
  j L7
  addi s3, a1, 1
L7:
  sra a0, t1, a0
  lbu a1, 47(gp)
  rem t1, a5, a0
  add a2, s3, a5
  xor a3, s2, t0
  srl s2, a3, a4
  lhu a5, 18(gp)
  mulhu a2, a4, t0
  and t2, t0, s4
  sw a3, 160(gp)
  lw s2, 48(gp)
  andi a0, s4, 276
  and s3, t2, a1
  sltiu s3, a1, 1165
  remu a5, a3, a2
  add t2, s4, s2
  slt a5, a5, s3
  srl s4, t1, t0
  xor t2, t1, a3
  xor a3, a3, a4
  sw s4, 32(gp)
  lw t0, 4(gp)
  j L8
  addi t0, a3, 1
L8:
  srli s2, a3, 27
  bne a1, t0, L9
  addi s2, a2, -57
L9:
  j L10
  addi t2, t2, 1
L10:
  sw s2, 24(gp)
  and s2, a1, t0
  mulhsu a4, t2, a3
  sltu s4, a5, a4
  sll a3, s4, t0
  slli t2, t0, 12
  sw a0, 176(gp)
  lw a3, 132(gp)
  bgeu a4, t2, L11
L11:
  sw s3, 64(gp)
  lw t2, 76(gp)
  add s3, s3, t2
  xor s4, t1, a5
  slti s2, s2, 295
  sub a0, t2, t0
  or a3, t2, t1
  ori s4, a0, -920
  slt t1, s2, a0
  mulh a5, a5, a4
  sltu a2, a4, s3
  sub a3, a1, a0
  sub t2, a1, a0
  rem a2, s2, a1
  sll a3, s3, t2
  sw a5, 0(gp)
  lw a5, 44(gp)
  srli t2, t0, 7
  j L12
  addi a0, a0, 1
L12:
  andi a4, a2, -1080
  sltu s3, t1, s3
  sw a1, 24(gp)
  addi t0, s4, 1388
  sw t0, 248(gp)
  lw t2, 188(gp)
  bgeu a1, a3, L13
L13:
  sltiu a4, a1, -1116
  lh a1, 132(gp)
  sltu a4, a2, s2
  or s3, t0, a0
  xor t2, a3, a4
  rem s2, a5, a4
  or a3, a2, a5
  or a4, a3, t2
  mulhsu a0, t2, s2
  add a1, a0, a3
  addi a4, a5, -1900
  sra t2, a2, a5
  divu t2, s3, s2
  sub s2, a4, a3
  sw s2, 84(gp)
  lw a4, 188(gp)
  xor a2, t2, s3
  bltu t0, t0, L14
  addi a0, a0, 22
  addi a5, a3, 60
  addi a2, s2, 29
L14:
  bltu s2, t0, L15
  addi s3, a1, 51
  addi t0, a2, -41
L15:
  beq s2, a5, L16
  addi t2, a1, 17
L16:
  beq t2, t2, L17
  addi s4, a1, -49
  addi a2, t1, 40
  addi a3, a2, 11
L17:
  slli s2, s3, 28
  or a3, t0, s4
  or a0, t2, t0
  addi s3, t1, 535
  srl a0, a2, s2
  ori a4, s4, 772
  mulhu t0, s3, a2
  srli t1, t1, 20
  bge a5, t1, L18
  addi t0, a1, 34
L18:
  or t0, a0, a4
  rem s2, a0, a3
  div t1, a0, t2
  sh s4, 208(gp)
  add t0, a5, t0
  sltu s2, a5, t1
  sw t2, 148(gp)
  lw t0, 160(gp)
  and a0, a4, s2
  srli s3, s4, 14
  lbu a0, 202(gp)
  sll t2, t0, a5
  sb a1, 33(gp)
  beq t2, a0, L19
  addi s3, a1, 21
  addi s4, a0, -48
L19:
  srl s2, s4, s4
  andi t2, a2, -1272
  lb t2, 96(gp)
  srai t1, t1, 15
  sw a2, 196(gp)
  sll s2, s4, t2
  addi a1, s3, 1133
  slti t0, s4, -549
  srl t0, s4, s2
  and a4, s2, s2
  or t0, s4, a4
  lbu s3, 75(gp)
  add t2, a0, s3
  sra s4, s3, s3
  slt a1, a5, a1
  sll t0, a2, t2
  add t0, a4, s3
  add s2, a5, s3
  sw t0, 44(gp)
  lw a1, 252(gp)
  bne a4, t0, L20
  addi t1, s2, -29
  addi s2, a5, 32
L20:
  sltu s4, s2, s4
  or t2, a0, t1
  sw s4, 32(gp)
  xor a5, t1, a3
  xor a1, a1, a1
  srl a4, a2, a2
  sw s3, 56(gp)
  lw a4, 240(gp)
  slli a3, t1, 16
  srl a2, s4, a3
  sll a0, s4, a0
  beq a5, s2, L21
  addi a4, a1, -29
  addi a2, a3, 19
L21:
  lb a3, 236(gp)
  bge a5, a3, L22
  addi a0, t0, 1
  addi s2, s3, 58
L22:
  sw t1, 164(gp)
  ori s2, t1, 455
  sub s2, a1, a2
  slti a0, s2, 2039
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

