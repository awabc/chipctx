  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1132903364
  li a1, -1051970500
  li a2, -216934237
  li a3, 651086875
  li a4, 1240057366
  li a5, -1744359796
  li t0, 1442100146
  li t1, -234560211
  li t2, 1912423074
  li s2, 1724117817
  li s3, -2016100644
  li s4, 177865246
  cm.push {ra, s0-s2}, -16
  addi t0, s3, 3
  cm.pop {ra, s0-s2}, 16
  lhu t2, 252(gp)
  sra a3, s3, a3
  cm.push {ra}, -16
  addi a0, t0, 3
  cm.pop {ra}, 16
  sll s4, a4, a1
  cm.push {ra, s0-s4}, -32
  addi s4, t2, 3
  cm.pop {ra, s0-s4}, 32
  blt a3, a4, L1
  addi t2, t0, -56
  addi t1, a3, 39
  addi t0, s3, -20
L1:
  ori s4, s3, -1340
  slti t2, a1, 1173
  addi s4, a0, 479
  lhu s2, 200(gp)
  or t2, a3, a0
  divu t2, a3, t0
  cm.push {ra, s0-s1}, -16
  addi s2, a5, 3
  cm.pop {ra, s0-s1}, 16
  sw s4, 196(gp)
  bltu t2, a2, L2
  addi t0, a0, 59
L2:
  j L3
  addi s2, t2, 1
L3:
  addi a5, t0, 664
  slli a0, a3, 11
  j L4
  addi t2, a4, 1
L4:
  lb a1, 7(gp)
  sll a1, s2, a2
  slt a2, a2, a4
  cm.push {ra, s0-s1}, -16
  addi s3, a4, 3
  cm.pop {ra, s0-s1}, 16
  slli a5, t1, 1
  ori a5, t0, -1158
  sltu s4, t2, a3
  xori a0, a3, -849
  slt a2, t1, s4
  sb a3, 230(gp)
  divu a0, t0, s3
  sw a0, 152(gp)
  lw t0, 108(gp)
  j L5
  cm.push {ra, s0-s1}, -16
  addi a4, a1, 1
L5:
  cm.push {ra, s0-s4}, -32
  addi s4, a2, 3
  cm.pop {ra, s0-s4}, 32
  sltu a0, t2, a0
  bgeu t1, a2, L6
L6:
  slti a5, a1, 1498
  sw a1, 196(gp)
  lw t1, 252(gp)
  add s2, t0, a4
  sll a5, s2, a2
  xori a4, s3, 768
  cm.push {ra, s0-s4}, -32
  addi s3, t2, 3
  cm.pop {ra, s0-s4}, 32
  and s4, a0, a1
  sll t2, a3, a4
  sw a5, 172(gp)
  lw a4, 120(gp)
  j L7
  cm.push {ra, s0-s1}, -16
  addi s2, s4, 1
L7:
  rem a1, a5, a0
  sub a2, a2, a5
  sw a1, 112(gp)
  lw t0, 136(gp)
  addi a4, s2, 1702
  cm.push {ra}, -16
  addi a1, a0, 3
  cm.pop {ra}, 16
  sw a1, 56(gp)
  bge a3, s2, L8
  addi a1, t1, -22
L8:
  lb a2, 222(gp)
  blt a4, t2, L9
  addi a5, a1, -11
  addi s3, a5, -54
  addi a0, a0, 11
L9:
  lh a5, 160(gp)
  sub a5, s2, t1
  sra s2, t2, s4
  lb a4, 106(gp)
  sub a5, a1, a4
  cm.push {ra, s0-s4}, -32
  addi t1, a1, 3
  cm.pop {ra, s0-s4}, 32
  sw t0, 20(gp)
  lw a3, 160(gp)
  blt a4, a3, L10
L10:
  mulhsu s2, s2, a1
  xor a3, t0, a1
  mul a1, s4, a1
  sw a5, 240(gp)
  slt t2, a5, a1
  cm.push {ra, s0}, -16
  addi a2, a2, 3
  cm.pop {ra, s0}, 16
  bgeu a4, a1, L11
  addi a2, a3, -28
  addi t2, s4, -56
L11:
  bgeu s3, t2, L12
  addi a2, a4, 46
L12:
  mulhsu a0, s4, s3
  srl a1, s3, t1
  remu t2, t1, t2
  sra a5, a2, a4
  add s3, t0, s2
  sltu a5, s2, a2
  sltu a4, a4, t0
  xori s2, a1, -1987
  sra a5, t2, s3
  cm.push {ra, s0}, -16
  addi s3, s4, 3
  cm.pop {ra, s0}, 16
  sltiu s3, t1, 1329
  ori s2, s4, -251
  sll a1, t2, s3
  xor a3, a4, a4
  j L13
  addi a5, a2, 1
L13:
  srai a1, a1, 24
  sltu a4, t0, a3
  lhu a0, 200(gp)
  sw t2, 20(gp)
  lw t0, 44(gp)
  bgeu a1, a4, L14
L14:
  cm.push {ra}, -16
  addi a2, s2, 3
  cm.pop {ra}, 16
  xori a3, t0, -699
  cm.push {ra, s0-s2}, -16
  addi t1, a2, 3
  cm.pop {ra, s0-s2}, 16
  cm.push {ra, s0-s4}, -32
  addi a1, t0, 3
  cm.pop {ra, s0-s4}, 32
  ori a1, s3, -15
  slti t2, a0, 1546
  mulhsu a0, s3, s2
  bne a2, a4, L15
  addi a4, a4, 0
L15:
  blt a2, t2, L16
  addi t0, a1, -11
  addi s2, t0, -12
  addi a4, a1, -58
L16:
  xor s4, a0, t2
  cm.push {ra}, -16
  addi s4, s3, 3
  cm.pop {ra}, 16
  divu s2, a4, t0
  bge a0, a1, L17
  addi a5, a4, 38
  addi a5, s4, 62
  addi a1, s3, 32
L17:
  sltiu t2, a0, -419
  cm.push {ra, s0-s2}, -16
  addi t1, s2, 3
  cm.pop {ra, s0-s2}, 16
  cm.push {ra, s0}, -16
  addi s4, a4, 3
  cm.pop {ra, s0}, 16
  ori s3, t2, -2020
  lbu s2, 172(gp)
  sw s4, 32(gp)
  lw s4, 124(gp)
  sw a4, 8(gp)
  lw s3, 76(gp)
  sw a4, 36(gp)
  sw a4, 208(gp)
  remu a2, t1, a4
  slt t2, a0, a4
  sll s2, t0, a1
  slt t1, a0, a2
  lhu a2, 204(gp)
  sb a4, 106(gp)
  cm.push {ra, s0-s4}, -32
  addi a4, a1, 3
  cm.pop {ra, s0-s4}, 32
  sw t2, 24(gp)
  lw t1, 136(gp)
  slti s4, a3, 1226
  or a4, s2, a5
  add s2, s4, a3
  j L18
  addi s2, t0, 1
L18:
  cm.push {ra}, -16
  addi a3, a4, 3
  cm.pop {ra}, 16
  sw s2, 72(gp)
  and t2, a2, a2
  cm.push {ra, s0-s2}, -16
  addi t1, a5, 3
  cm.pop {ra, s0-s2}, 16
  xor s4, a3, s4
  sra a3, t0, a5
  cm.push {ra, s0-s4}, -32
  addi a2, a0, 3
  cm.pop {ra, s0-s4}, 32
  sra a3, s3, a0
  lhu s4, 174(gp)
  bne s2, s4, L19
L19:
  srl a3, t1, t1
  bge a3, a4, L20
  addi a3, t1, 2
  addi a5, t1, -36
  addi a3, a1, -53
L20:
  srl a0, t1, a5
  j L21
  cm.push {ra, s0-s1}, -16
  addi a4, a3, 1
L21:
  beq a2, a0, L22
  addi a2, s3, -50
  addi s2, t0, 1
  addi a2, a1, 54
L22:
  sw a0, 28(gp)
  lw a4, 64(gp)
  sub a4, a1, t0
  xor t1, s3, a2
  lb a3, 199(gp)
  sw s3, 124(gp)
  lw a4, 88(gp)
  sltiu s2, s4, -1550
  cm.push {ra, s0}, -16
  addi t2, t0, 3
  cm.pop {ra, s0}, 16
  lhu t2, 34(gp)
  xor s2, s4, a1
  or a1, a2, a0
  j L23
  cm.push {ra, s0-s1}, -16
  addi a0, a0, 1
L23:
  beq t2, a5, L24
  addi a0, a2, -56
  addi t1, s3, -32
L24:
  cm.push {ra, s0-s4}, -32
  addi s4, t1, 3
  cm.pop {ra, s0-s4}, 32
  xor a4, a5, a1
  xor t0, a0, s4
  addi a2, a4, 440
  or a3, t2, t2
  slti a5, t2, 1893
  slt s3, t1, t2
  lh s2, 14(gp)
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

