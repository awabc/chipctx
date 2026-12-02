  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1463895668
  li a1, 498827643
  li a2, -1929305090
  li a3, -1699655415
  li a4, 1958898535
  li a5, -767049038
  li t0, 2050980316
  li t1, -622202904
  li t2, 1248945169
  li s2, -718521581
  li s3, -1861925607
  li s4, -1968804166
  li s9, 0x40000000
  li s10, 0x1ffffc
  and a0, s2, s3
  xor a2, a4, a0
  sh a3, 206(gp)
  lbu s2, 220(gp)
  sw s3, 4(s9)
  srl t2, a4, a1
  sub a5, s2, a1
  sll a4, s4, s2
  sltu t2, a2, a1
  bne a0, t0, L1
  addi t0, a3, 1
  addi t2, t1, 60
L1:
  or a4, s4, a2
  xor a5, a4, t2
  lw a4, 2(s10)
  bne a0, t2, L2
  addi s3, t1, -10
L2:
  sub s3, t2, s3
  srl a0, t2, a3
  divu t1, a2, a3
  j L3
  addi a5, a1, 1
L3:
  xori t0, a3, 386
  srai s4, a5, 17
  sw a1, 48(gp)
  lw s2, 188(gp)
  lbu a2, 252(gp)
  or a0, a1, t1
  add s3, t0, t2
  beq s4, a1, L4
  addi t0, a5, 61
  addi a2, t1, -45
  addi s2, a4, -50
L4:
  xori s3, a3, -1626
  sra t1, a3, a5
  lbu t1, 19(gp)
  and s2, a2, a2
  addi a5, t2, -1536
  mulh s2, a5, a2
  srl a3, s2, a0
  add a1, t0, a5
  sll a0, a3, s3
  and a5, s3, a1
  xor t0, t2, a5
  xori a4, a3, 355
  lhu s4, 150(gp)
  slti s4, a5, 1342
  and s3, s4, a0
  sw a1, 200(gp)
  lw a2, 32(gp)
  add a4, t0, s2
  sw a3, 12(s9)
  and t2, t1, a0
  j L5
  addi a4, t0, 1
L5:
  slt a1, s4, s3
  mulh s2, a2, t0
  lbu t0, 253(gp)
  ori t0, a0, -818
  sra s3, t0, t1
  ebreak
  blt s2, a0, L6
  addi t1, t0, 52
  addi t0, s2, -31
  addi s4, a1, -5
L6:
  lh s4, 130(gp)
  sltu a0, t2, s2
  and a5, t1, a5
  bne s3, t1, L7
L7:
  sh t1, 8(gp)
  addi t2, t1, -2035
  sw s2, 128(gp)
  srl s3, t1, t2
  lw a3, 60(s9)
  bgeu t2, a3, L8
L8:
  slt a3, a2, t2
  addi a0, a2, -551
  sll a1, t0, a2
  sll s3, a2, t2
  ecall
  xor t1, s4, a3
  slti s3, a2, 971
  lhu t1, 220(gp)
  or a2, s4, s2
  add a2, s4, t2
  lhu t1, 152(gp)
  lb a1, 245(gp)
  sw a4, 3(s10)
  sll a0, s4, a5
  sw a5, 152(gp)
  lw a0, 248(gp)
  srai a1, a2, 4
  bgeu s2, s2, L9
  addi t2, t2, 16
  addi a3, t1, 38
L9:
  andi a0, a0, -1384
  xor s3, s3, a3
  sltiu t2, s2, -1042
  sra t1, s3, s4
  blt a4, a3, L10
  addi a3, s3, 31
  addi t0, t2, -37
  addi a5, s3, 47
L10:
  div a5, a4, a2
  xor t2, t0, a3
  xori t2, t1, 1505
  or s2, a1, a5
  sub a1, t2, a1
  ori t1, s4, -1833
  j L11
  addi a1, a2, 1
L11:
  or t0, s3, s3
  mulhsu a2, a2, a4
  srli t0, s4, 9
  bgeu a0, s3, L12
  addi a2, t1, -15
L12:
  or t1, a2, s2
  bltu a5, a2, L13
  addi s3, a5, 43
  addi a3, s3, -41
L13:
  .2byte 0x0000
  add a2, a2, a2
  sub t0, t0, s2
  sll s4, t2, t2
  srai s2, a5, 25
  sltiu a3, t1, -1246
  add a5, a1, s2
  mul a0, s4, a4
  slt s2, s4, a5
  beq s3, a3, L14
L14:
  or t2, s4, s3
  sub s4, t1, a2
  lw s4, 0(s9)
  ecall
  sw a3, 64(gp)
  xori a5, a1, 1259
  sub a1, s4, t0
  ori a2, t1, -145
  srli s2, a0, 17
  sw s3, 208(gp)
  slt a5, a0, a4
  rem a0, s2, s2
  csrr a0, 0x5c0
  lh a2, 48(gp)
  andi s3, s2, 1098
  slt t0, a0, s2
  mulhu a4, a0, a3
  add a1, t0, s2
  srl a5, a1, a5
  slt a2, s4, a2
  blt a2, a5, L15
  addi a0, a0, 57
  addi t1, a0, 49
  addi s4, s4, -16
L15:
  sra a2, a4, a1
  slt a2, a1, a1
  sw a3, 196(gp)
  lw a4, 64(gp)
  bgeu t0, t1, L16
L16:
  sub a5, a0, t0
  sll a2, a4, a2
  slli t1, t0, 12
  or s4, a3, a0
  lw t0, 2(s10)
  sra a5, s4, a1
  sltu a1, a4, s3
  lw t0, 2(s10)
  addi a1, a1, 566
  xor t0, t1, t1
  add t2, t1, s4
  slli s3, a4, 22
  bltu t2, a4, L17
L17:
  xori a2, t1, 534
  slli s2, t0, 1
  bge a0, t2, L18
  addi t0, a3, 35
L18:
  andi s3, a5, 1131
  srl a3, a1, t1
  srli a4, a4, 25
  sw t1, 160(gp)
  slti s4, a5, 823
  sll a3, t0, t2
  or a3, a4, a3
  sw a0, 32(s9)
  j L19
  addi t2, a0, 1
L19:
  addi a2, t1, -691
  mulhsu s2, a1, a4
  slti t2, a3, -1028
  sra a1, s2, t1
  sh a5, 60(gp)
  j L20
  addi a2, s3, 1
L20:
  sltiu a2, s2, 755
  j L21
  addi a3, s2, 1
L21:
  sltiu s2, s4, -1145
  xori a2, t0, 113
  andi t2, a4, -75
  ebreak
  sw a5, 0(s9)
  lw s3, 20(s9)
  j L22
  addi a4, t1, 1
L22:
  srai a5, t1, 31
  xori a3, t1, -1156
  sll t2, a5, t1
  slt t1, a1, a0
  blt a2, a5, L23
L23:
  sw t2, 44(gp)
  sw a5, 88(gp)
  lw t2, 180(gp)
  mul a0, t2, t1
  srl s4, a2, t2
  sw t1, 216(gp)
  lw a1, 12(gp)
  lh s3, 3(s9)
  beq s4, t0, L24
  addi t0, s3, -50
L24:
  sub a2, a3, a0
  sltu a1, s3, a0
  blt s4, a1, L25
  addi a4, a1, 40
L25:
  and s4, t1, a5
  sw a0, 240(gp)
  srl s4, a2, a4
  sra t1, a2, a3
  and t0, t2, a3
  addi t2, a1, 1365
  lh a5, 3(s10)
  j L26
  addi s3, a4, 1
L26:
  sltu s3, a4, a0
  sw a2, 124(gp)
  lw a4, 56(gp)
  andi s2, s2, -615
  lw a2, 1(s9)
  ori s3, a4, 801
  xor t2, a3, a2
  srl s4, s2, s2
  andi t1, s3, 1156
  ebreak
  sw a4, 0(s9)
  addi t2, t0, 776
  or a2, s2, t2
  lh a0, 3(s10)
  sll s2, t2, t1
  sltiu a3, a0, -75
  slt a1, a1, a4
  or t0, s3, s2
  lh t1, 164(gp)
  sw t2, 28(s9)
  slli s4, t0, 30
  sra a4, s4, t0
  sra a5, a4, s2
  xori s3, t1, 558
  slt t2, a3, t2
  sll s2, a0, a3
  rem a0, a0, s3
  blt s4, a3, L27
L27:
  and t2, a5, t1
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

