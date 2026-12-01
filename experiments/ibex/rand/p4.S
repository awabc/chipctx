  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1133664809
  li a1, -446426455
  li a2, -1481882790
  li a3, -1861803471
  li a4, 1795103241
  li a5, 1138864728
  li t0, 157539438
  li t1, -1691429874
  li t2, 1835993865
  li s2, 1317061808
  li s3, 1290413637
  li s4, -1316683993
  addi s3, s4, 716
  lb t2, 126(gp)
  xor t2, a4, a0
  rem a4, t2, a3
  andi a4, t0, -138
  xori a0, a1, 249
  divu s3, t1, s4
  srl s3, a3, a1
  cm.push {ra, s0-s1}, -16
  addi s3, s3, 3
  cm.pop {ra, s0-s1}, 16
  sll t0, s4, s2
  sw a5, 28(gp)
  sub s2, s2, a3
  addi a2, a4, -1698
  sltiu a1, a4, 631
  srl a4, a5, a2
  j L1
  cm.push {ra, s0-s1}, -16
  addi s2, s3, 1
L1:
  xor t1, a4, a2
  addi a2, a5, 928
  xor a2, a5, a5
  mulhsu t1, a3, t0
  and a0, a0, s4
  sw s2, 248(gp)
  lw a2, 164(gp)
  cm.push {ra, s0-s2}, -16
  addi a1, t2, 3
  cm.pop {ra, s0-s2}, 16
  sw t1, 120(gp)
  lw a3, 248(gp)
  srl t0, t1, a3
  beq a3, a0, L2
  addi a4, a3, -11
  addi a3, t0, 2
L2:
  sub a0, a5, s2
  cm.push {ra}, -16
  addi t0, s3, 3
  cm.pop {ra}, 16
  srai a1, t0, 10
  ori s3, t1, 1392
  divu s3, s3, a4
  cm.push {ra, s0}, -16
  addi t1, a1, 3
  cm.pop {ra, s0}, 16
  add s2, a2, a4
  j L3
  addi s4, s3, 1
L3:
  bne a3, a0, L4
  addi a0, s2, 1
L4:
  add t0, a3, t2
  j L5
  addi a3, a2, 1
L5:
  bge t1, t2, L6
L6:
  sra s4, s2, a1
  mul a4, s2, a2
  ori t2, a0, -1436
  or t2, t1, t0
  bge t0, a3, L7
  addi a1, a1, -35
  addi s2, a5, 47
  addi t0, s4, 49
L7:
  sra a3, s3, a4
  andi t2, a2, -604
  lhu a5, 132(gp)
  cm.push {ra}, -16
  addi a0, s4, 3
  cm.pop {ra}, 16
  sw t2, 248(gp)
  sw a1, 124(gp)
  lw t2, 148(gp)
  sltiu a2, s3, -1615
  sw t2, 156(gp)
  remu t1, s2, s2
  sltiu a4, s2, 737
  sltu a1, s2, a2
  sll a5, a3, s2
  lb a1, 91(gp)
  sw a2, 8(gp)
  mulhu a1, a5, a1
  sub t1, s3, s2
  bge a2, s3, L8
  addi s2, s3, 13
L8:
  j L9
  cm.push {ra, s0-s1}, -16
  addi s4, t0, 1
L9:
  slli a3, a4, 20
  rem t2, t1, t0
  cm.push {ra, s0-s2}, -16
  addi a5, a4, 3
  cm.pop {ra, s0-s2}, 16
  sw a2, 232(gp)
  sw t0, 12(gp)
  lw a5, 32(gp)
  srli s3, a5, 5
  bge a3, s3, L10
L10:
  and a3, a1, a4
  cm.push {ra, s0-s4}, -32
  addi a2, t0, 3
  cm.pop {ra, s0-s4}, 32
  mulhsu t2, a4, a0
  sll a1, a3, a0
  xor a4, a0, s3
  sw s4, 76(gp)
  cm.push {ra, s0-s4}, -32
  addi s4, s4, 3
  cm.pop {ra, s0-s4}, 32
  andi a0, s4, 1326
  sub a4, t1, t2
  xori a2, a4, 433
  j L11
  cm.push {ra, s0-s1}, -16
  addi a5, a2, 1
L11:
  cm.push {ra, s0-s1}, -16
  addi a4, s3, 3
  cm.pop {ra, s0-s1}, 16
  cm.push {ra}, -16
  addi a2, a1, 3
  cm.pop {ra}, 16
  j L12
  addi a0, a3, 1
L12:
  srli s4, t2, 24
  andi a2, t2, -1171
  srli a5, a4, 2
  bgeu a4, s2, L13
  addi t1, s3, 22
  addi a1, a3, 16
L13:
  cm.push {ra, s0-s4}, -32
  addi s3, s4, 3
  cm.pop {ra, s0-s4}, 32
  andi t1, a5, -1695
  slli t2, s2, 2
  and a1, a5, s2
  sb t2, 0(gp)
  j L14
  addi s2, a4, 1
L14:
  cm.push {ra, s0}, -16
  addi a0, a0, 3
  cm.pop {ra, s0}, 16
  sll a3, s4, s4
  bltu t0, s3, L15
  addi a0, a2, 41
  addi t1, a1, 12
  addi t2, s4, 8
L15:
  blt s4, t0, L16
  addi a3, a0, 58
L16:
  cm.push {ra, s0-s2}, -16
  addi a4, a5, 3
  cm.pop {ra, s0-s2}, 16
  ori s2, a3, -1339
  and a4, s2, a4
  sw a1, 44(gp)
  cm.push {ra, s0-s2}, -16
  addi a4, s3, 3
  cm.pop {ra, s0-s2}, 16
  bge a5, a0, L17
  addi a2, a1, -2
L17:
  div a1, a1, a5
  j L18
  addi s2, s3, 1
L18:
  add a2, s4, s4
  blt s3, a3, L19
L19:
  sw a5, 184(gp)
  and a3, a0, a0
  sb s3, 252(gp)
  j L20
  addi a2, t0, 1
L20:
  srai a5, a5, 25
  blt a2, a2, L21
  addi a4, a3, 29
L21:
  divu a3, s2, s3
  andi t2, s4, -487
  cm.push {ra}, -16
  addi a2, t2, 3
  cm.pop {ra}, 16
  sll a3, a4, s4
  cm.push {ra, s0-s2}, -16
  addi t1, a0, 3
  cm.pop {ra, s0-s2}, 16
  sll t0, s2, t1
  xori t1, s4, -1805
  bne s4, t0, L22
L22:
  addi s2, t2, 1897
  and s3, t2, a0
  bltu s2, a5, L23
L23:
  lhu a0, 118(gp)
  sltu a0, a2, a2
  slt t0, s4, a5
  sw s4, 176(gp)
  lw a2, 168(gp)
  cm.push {ra, s0-s1}, -16
  addi a0, t2, 3
  cm.pop {ra, s0-s1}, 16
  mulh a3, t1, t1
  and s3, s2, a3
  add s4, a2, s2
  mul a5, a1, s4
  bne a2, t2, L24
  addi s2, a0, 11
  addi t1, a4, -11
L24:
  sw t2, 28(gp)
  sll t0, a0, a0
  rem a5, a1, a3
  lbu t0, 101(gp)
  cm.push {ra}, -16
  addi a2, a3, 3
  cm.pop {ra}, 16
  cm.push {ra, s0-s4}, -32
  addi a0, a0, 3
  cm.pop {ra, s0-s4}, 32
  divu t0, a1, a1
  lbu s3, 31(gp)
  sub a2, t0, a2
  cm.push {ra, s0-s1}, -16
  addi t2, a5, 3
  cm.pop {ra, s0-s1}, 16
  lbu a2, 60(gp)
  sw s2, 80(gp)
  lw a1, 136(gp)
  divu t0, a4, s2
  cm.push {ra, s0-s4}, -32
  addi a2, t2, 3
  cm.pop {ra, s0-s4}, 32
  srli s2, t1, 1
  sw a3, 228(gp)
  sll a2, a5, a4
  lh t2, 148(gp)
  addi s3, a2, -140
  bne s3, a3, L25
  addi a1, a4, -56
  addi t2, a0, -53
  addi a0, s3, -19
L25:
  srl a3, a5, s3
  xori s3, t1, 332
  mulhu a5, a0, a1
  srl a0, t0, a2
  lb a0, 191(gp)
  divu s3, a2, a0
  xori t0, s2, 834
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

