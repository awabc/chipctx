  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 527858757
  li a1, 1038467225
  li a2, 1904202612
  li a3, 639840853
  li a4, 1721854523
  li a5, -1661267722
  li t0, -1088461400
  li t1, 187951464
  li t2, 317574981
  li s2, -1216636254
  li s3, -947116003
  li s4, 1141282117
  sltu a1, a2, s2
  andi a2, a0, -283
  cm.push {ra, s0-s1}, -16
  addi a2, a2, 3
  cm.pop {ra, s0-s1}, 16
  cm.push {ra, s0}, -16
  addi t2, s3, 3
  cm.pop {ra, s0}, 16
  xor s4, a3, t0
  xor t0, a2, a2
  add a4, s2, s2
  sw a5, 156(gp)
  lw s4, 156(gp)
  srli a5, a2, 11
  srl a0, s4, a5
  sltu t0, a5, t0
  j L1
  cm.push {ra, s0-s1}, -16
  addi t1, a0, 1
L1:
  cm.push {ra, s0-s2}, -16
  addi a3, a1, 3
  cm.pop {ra, s0-s2}, 16
  xori a5, t2, -1163
  sw a4, 220(gp)
  sll a5, t2, s2
  cm.push {ra, s0-s4}, -32
  addi a5, a4, 3
  cm.pop {ra, s0-s4}, 32
  and s3, a5, a4
  bgeu a2, s4, L2
  addi t1, a2, -52
  addi a1, s2, 39
L2:
  xor s4, s2, a5
  srai t0, a2, 2
  bgeu a3, a2, L3
  addi s3, t0, -37
L3:
  srl a5, a2, a0
  slt t1, s2, a2
  srli t1, s4, 30
  sub t1, t0, a2
  xori t2, a2, 724
  slt t1, a4, t2
  j L4
  addi a5, a1, 1
L4:
  lb a4, 143(gp)
  sll s4, s4, a4
  sw a0, 128(gp)
  lw s2, 140(gp)
  srli t2, s3, 22
  sll a5, s4, t0
  cm.push {ra, s0-s1}, -16
  addi a2, s4, 3
  cm.pop {ra, s0-s1}, 16
  cm.push {ra, s0}, -16
  addi t2, a2, 3
  cm.pop {ra, s0}, 16
  sub a5, t1, a4
  lh s4, 214(gp)
  sw a4, 12(gp)
  lw s3, 224(gp)
  sw a3, 92(gp)
  add t1, a3, a2
  cm.push {ra, s0-s2}, -16
  addi a1, a5, 3
  cm.pop {ra, s0-s2}, 16
  sll a0, t0, t1
  andi s2, a1, -100
  lh a5, 206(gp)
  j L5
  cm.push {ra, s0-s1}, -16
  addi a1, s4, 1
L5:
  xor s2, a4, a1
  divu a5, s2, a4
  bgeu t0, s2, L6
  addi t1, a2, -24
  addi s2, t0, 58
L6:
  cm.push {ra, s0-s1}, -16
  addi a2, s2, 3
  cm.pop {ra, s0-s1}, 16
  beq a0, t0, L7
  addi s2, s2, -28
  addi a5, s3, 32
L7:
  xori a3, t1, 1063
  ori a2, s2, 416
  srli t0, a0, 31
  cm.push {ra}, -16
  addi a2, t1, 3
  cm.pop {ra}, 16
  sb a3, 20(gp)
  bltu t1, t2, L8
  addi a3, t1, -55
  addi a3, t1, 4
L8:
  j L9
  cm.push {ra, s0-s1}, -16
  addi s4, a4, 1
L9:
  cm.push {ra}, -16
  addi t2, s3, 3
  cm.pop {ra}, 16
  slt a2, a4, a4
  lh s2, 12(gp)
  andi s3, s4, -1750
  sub t2, t1, s3
  cm.push {ra, s0-s2}, -16
  addi t2, a3, 3
  cm.pop {ra, s0-s2}, 16
  bgeu s2, s2, L10
  addi t0, t1, 36
  addi s3, s4, -14
  addi a4, t1, -48
L10:
  slti a0, s4, 297
  sw a4, 84(gp)
  lw t1, 252(gp)
  cm.push {ra, s0-s4}, -32
  addi t2, a2, 3
  cm.pop {ra, s0-s4}, 32
  mulhsu a0, a1, s4
  add a1, a1, s3
  sltiu t0, a1, 1938
  sub a1, a3, s2
  sh a4, 224(gp)
  sub a2, t0, a2
  sw t2, 192(gp)
  srl s2, s2, a1
  j L11
  cm.push {ra, s0-s1}, -16
  addi a2, a0, 1
L11:
  sb t1, 191(gp)
  slt a4, a2, s2
  or t2, t2, s2
  xor t2, a3, a4
  remu a2, a3, a5
  lhu a2, 8(gp)
  addi s2, s3, -1026
  remu t1, a3, t0
  slli a5, a1, 24
  or a2, t0, s3
  bne s3, t1, L12
  addi s4, s2, 32
L12:
  slti a3, a4, 808
  blt a2, s4, L13
  addi s3, t0, 28
  addi t2, a0, -9
L13:
  beq a1, a1, L14
L14:
  sra a3, a0, t1
  lb a5, 240(gp)
  cm.push {ra, s0-s2}, -16
  addi s2, t0, 3
  cm.pop {ra, s0-s2}, 16
  slli a3, a2, 4
  slti t0, t1, 33
  or a2, a4, s3
  sll a0, a5, a5
  cm.push {ra, s0-s2}, -16
  addi s4, a0, 3
  cm.pop {ra, s0-s2}, 16
  srli a2, a1, 18
  slli a3, s4, 12
  lhu s2, 40(gp)
  ori s4, a5, -537
  srai a4, a1, 29
  or a3, a2, s3
  cm.push {ra, s0-s1}, -16
  addi s3, s2, 3
  cm.pop {ra, s0-s1}, 16
  srl a0, t1, s3
  sltu a0, t2, t2
  andi a1, s4, 1975
  or t1, a0, s3
  sw t0, 24(gp)
  lw t1, 208(gp)
  andi s3, a0, -579
  sb t0, 119(gp)
  cm.push {ra, s0}, -16
  addi a1, a1, 3
  cm.pop {ra, s0}, 16
  sw a3, 8(gp)
  lw s4, 180(gp)
  srai s2, t0, 8
  lhu a4, 114(gp)
  xor a4, t1, a1
  bltu a2, a2, L15
L15:
  srai s4, a1, 15
  add t1, s4, a3
  lh a4, 36(gp)
  blt t2, a0, L16
  addi s2, a0, 49
L16:
  add s4, s3, a0
  lh a4, 66(gp)
  sra a2, a2, a4
  sb a0, 14(gp)
  xor a2, a5, t0
  cm.push {ra, s0-s4}, -32
  addi s2, a0, 3
  cm.pop {ra, s0-s4}, 32
  ori a5, a3, -1947
  sub s2, a2, s4
  and s2, a2, s3
  ori t0, t0, 549
  xori a3, t1, -643
  xori s3, a2, 1977
  sw a2, 24(gp)
  lw a1, 0(gp)
  sll s2, a3, t1
  andi a3, a3, 436
  divu a5, a3, a5
  bge a0, s2, L17
  addi a5, a2, -28
  addi a3, t1, 33
  addi a0, a1, -21
L17:
  ori s4, a4, 1860
  lb t2, 101(gp)
  lb a1, 94(gp)
  xor s3, a0, s2
  rem t2, t1, t2
  sltiu s2, s4, -1548
  mul t0, a5, s2
  sb a3, 146(gp)
  srl a5, s2, s2
  andi a0, a4, -1458
  sll a1, s3, a4
  lb s4, 106(gp)
  rem a1, a3, a5
  xori a0, s3, -589
  bltu a3, s3, L18
  addi t0, a5, -37
  addi s4, t2, 31
L18:
  xor a1, a3, a4
  beq a1, a2, L19
  addi a2, a3, -48
  addi s2, s2, 40
  addi t0, a3, 44
L19:
  srli s2, a3, 17
  add a5, a2, t0
  sltu a4, s2, t2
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

