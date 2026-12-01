  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1904597345
  li a1, -1782961187
  li a2, 1440956708
  li a3, -824047624
  li a4, 455026734
  li a5, 458709969
  li t0, 1930138874
  li t1, -2029608891
  li t2, -515331985
  li s2, 110607312
  li s3, 259890040
  li s4, -1133341320
  slt a5, a2, a2
  mulhu t2, s3, t2
  cm.push {ra, s0-s4}, -32
  addi t1, t0, 3
  cm.pop {ra, s0-s4}, 32
  cm.push {ra, s0-s1}, -16
  addi a5, s2, 3
  cm.pop {ra, s0-s1}, 16
  cm.push {ra, s0-s2}, -16
  addi t1, a2, 3
  cm.pop {ra, s0-s2}, 16
  sw t1, 252(gp)
  lw a3, 180(gp)
  lb t1, 233(gp)
  sw s4, 136(gp)
  srai a4, s4, 26
  ori a3, t1, -1431
  bne s4, a0, L1
L1:
  sltu s3, a0, a4
  xor a1, t2, a2
  add a3, a0, t0
  add a5, a2, a3
  add a1, a0, a0
  andi a2, a2, -2033
  addi a0, a3, -2014
  sltiu s2, s3, -1122
  sra t1, a0, a4
  div s2, s4, a0
  bge s4, a2, L2
  addi a1, s3, 16
L2:
  bltu t1, a2, L3
  addi t1, t2, 19
  addi a2, a5, 2
  addi a4, s2, 43
L3:
  sw t2, 28(gp)
  lw s4, 64(gp)
  or a1, t1, s3
  mulhsu s4, a0, a3
  lhu a1, 116(gp)
  blt s4, a5, L4
  addi a4, t2, -63
  addi a2, a0, 34
  addi t0, a2, -36
L4:
  mulh a1, a3, a1
  add a3, a1, a3
  rem t1, t1, a4
  srl a3, s4, t0
  rem s2, s2, a0
  cm.push {ra, s0-s2}, -16
  addi s2, a2, 3
  cm.pop {ra, s0-s2}, 16
  ori t2, a1, 324
  sb a4, 211(gp)
  sra a3, s3, a0
  or s3, t1, t1
  cm.push {ra, s0-s1}, -16
  addi s2, a1, 3
  cm.pop {ra, s0-s1}, 16
  or a4, s4, a1
  blt a1, s2, L5
  addi s4, t1, -29
  addi a5, t0, -33
  addi a4, a1, -33
L5:
  or a5, s3, t0
  sb s2, 240(gp)
  sh a4, 234(gp)
  bge t1, t2, L6
  addi t1, s3, 11
  addi t0, a3, -24
  addi t1, s2, 2
L6:
  mulh s4, s3, s4
  sw a1, 180(gp)
  lw s2, 72(gp)
  bgeu a1, s3, L7
L7:
  sll a4, t0, a3
  andi t2, a4, 1423
  slt t2, a3, s4
  or a2, t1, s4
  andi a5, s2, 1774
  sltiu a0, s2, -570
  xori a0, t1, 30
  lh t0, 240(gp)
  cm.push {ra}, -16
  addi a5, s4, 3
  cm.pop {ra}, 16
  bltu a3, t2, L8
  addi t0, s3, 33
L8:
  cm.push {ra, s0-s2}, -16
  addi s3, a0, 3
  cm.pop {ra, s0-s2}, 16
  mulh t1, s3, a2
  sltu a3, s4, s2
  slti a3, a1, -414
  sra s2, s2, a3
  bgeu a0, s2, L9
  addi t1, a4, -20
  addi t1, s4, -12
  addi a1, a5, -64
L9:
  cm.push {ra}, -16
  addi t2, s3, 3
  cm.pop {ra}, 16
  bge s3, a5, L10
  addi t2, t1, -57
  addi a1, s2, 24
L10:
  and t0, a4, s3
  xor t1, t0, t1
  add a4, t2, t1
  xori t2, t0, -374
  j L11
  cm.push {ra, s0-s1}, -16
  addi a4, t1, 1
L11:
  lb s4, 132(gp)
  sltiu s3, a4, 1171
  mulhsu a1, t2, s3
  sltiu t2, a2, -1318
  andi a3, t1, 225
  srl a1, a1, s3
  j L12
  cm.push {ra, s0-s1}, -16
  addi a3, a5, 1
L12:
  srli a2, t1, 29
  cm.push {ra, s0}, -16
  addi s4, t1, 3
  cm.pop {ra, s0}, 16
  cm.push {ra, s0}, -16
  addi a5, a2, 3
  cm.pop {ra, s0}, 16
  srli s3, a5, 8
  bgeu a4, t2, L13
  addi t0, s4, 23
  addi a4, s4, 18
  addi s4, t0, 10
L13:
  divu s3, s3, a1
  ori t1, a2, 1562
  slli a2, a5, 1
  srl a2, a5, a1
  srl a5, a3, s2
  divu t1, s3, a2
  andi t1, a1, 666
  sub t0, a5, a4
  sltiu a3, s4, -1665
  addi a5, s3, -869
  xor a1, t0, t1
  sll t2, s2, a1
  sw s2, 116(gp)
  ori t1, t1, -1307
  sw s3, 204(gp)
  srli t0, t0, 2
  j L14
  cm.push {ra, s0-s1}, -16
  addi t1, s2, 1
L14:
  cm.push {ra, s0-s2}, -16
  addi t2, a2, 3
  cm.pop {ra, s0-s2}, 16
  addi s4, a0, 824
  sub a0, a2, t0
  xori s3, t1, -70
  and a2, t2, a0
  lbu t2, 102(gp)
  cm.push {ra, s0-s4}, -32
  addi t2, a5, 3
  cm.pop {ra, s0-s4}, 32
  j L15
  cm.push {ra, s0-s1}, -16
  addi a2, a5, 1
L15:
  mulhsu a3, a1, t1
  bge a3, s3, L16
  addi s2, s3, 36
  addi s4, t2, -23
L16:
  mulhu a2, s3, a3
  andi a4, a5, 1455
  slt a5, a4, a1
  sra a4, a4, t2
  cm.push {ra, s0}, -16
  addi a3, t0, 3
  cm.pop {ra, s0}, 16
  sb a1, 103(gp)
  and s2, a0, s3
  sw a4, 240(gp)
  lw s4, 112(gp)
  bgeu a5, a0, L17
  addi a1, a2, -17
L17:
  bgeu s3, t1, L18
  addi a3, a2, 19
  addi s4, a4, -47
L18:
  addi t0, s3, 1682
  xor a1, s3, s4
  cm.push {ra, s0-s1}, -16
  addi a0, a3, 3
  cm.pop {ra, s0-s1}, 16
  slt s4, t0, s2
  bgeu t0, a2, L19
  addi t1, t1, 24
L19:
  andi s2, a4, 1852
  ori t1, s2, -1469
  or s2, s3, t1
  bne s3, s2, L20
  addi a3, t2, 12
  addi a1, a0, -57
L20:
  slt a5, a0, a5
  sra s4, s3, a5
  xor t1, s4, a0
  mulhu a2, a3, a2
  sw s4, 228(gp)
  sw t1, 76(gp)
  lw t1, 116(gp)
  sltu s4, a5, s2
  lhu t2, 108(gp)
  sltu s3, a3, a2
  lh t0, 200(gp)
  slli t0, a4, 14
  slt t2, a1, s2
  lb a0, 220(gp)
  slt a4, a1, a5
  sltiu t1, s2, 1721
  lh a3, 14(gp)
  sll s3, a2, a3
  xor a0, s2, a2
  cm.push {ra, s0-s4}, -32
  addi a1, s3, 3
  cm.pop {ra, s0-s4}, 32
  and s3, a2, t0
  sra t2, s3, a4
  sub t2, a5, a5
  sw s2, 184(gp)
  cm.push {ra, s0-s4}, -32
  addi a4, t1, 3
  cm.pop {ra, s0-s4}, 32
  sw a0, 172(gp)
  lw a2, 4(gp)
  sltiu t2, s4, -1420
  lb t2, 219(gp)
  add a2, a2, s2
  and s4, a5, s3
  or a0, a3, s2
  addi a5, a1, -61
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

