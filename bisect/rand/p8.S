  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1173789389
  li a1, 1985542055
  li a2, -1604896559
  li a3, 879682010
  li a4, -1781615711
  li a5, -1248127672
  li t0, 609320300
  li t1, -175519158
  li t2, -201294668
  li s2, 1419578049
  li s3, -1762802220
  li s4, -396580689
  cm.push {ra, s0-s1}, -16
  addi t0, s4, 3
  cm.pop {ra, s0-s1}, 16
  srl a1, t0, s2
  sub a0, a5, a3
  srai s3, t2, 9
  sw a0, 96(gp)
  lw t2, 232(gp)
  lh t1, 182(gp)
  sll s2, a1, t2
  lh s3, 100(gp)
  sub t2, a4, t2
  bne s4, t2, L1
  addi a3, a0, 11
  addi a5, a3, 4
L1:
  srl a4, t0, a4
  add t0, a1, a2
  add a2, a4, a1
  bltu a5, a2, L2
  addi a3, a2, 40
  addi s2, t1, 40
  addi t0, a1, -47
L2:
  sub a1, a0, a1
  bltu a5, a2, L3
  addi s4, a2, -48
  addi a3, a0, -29
  addi a5, t0, -34
L3:
  beq a5, a5, L4
  addi a3, a0, -56
  addi s2, a2, -19
  addi a5, t0, 49
L4:
  sra a3, s2, a3
  beq t0, a1, L5
  addi s3, a2, 48
  addi t2, s4, -41
  addi s4, t1, 36
L5:
  bne a3, a0, L6
L6:
  addi a1, a3, -1863
  sw t2, 100(gp)
  lw t0, 164(gp)
  mulhsu s4, t2, s3
  sll s2, a4, a1
  cm.push {ra, s0-s1}, -16
  addi t0, a3, 3
  cm.pop {ra, s0-s1}, 16
  sll t0, s4, a5
  mulh s3, a5, a4
  xor a5, t0, s2
  slt t0, s2, t0
  cm.push {ra, s0-s4}, -32
  addi s4, a5, 3
  cm.pop {ra, s0-s4}, 32
  sw t0, 248(gp)
  mulh a1, a4, a2
  srai a4, t0, 17
  cm.push {ra, s0-s1}, -16
  addi a4, t2, 3
  cm.pop {ra, s0-s1}, 16
  cm.push {ra, s0-s1}, -16
  addi s3, t0, 3
  cm.pop {ra, s0-s1}, 16
  sra a3, t2, s4
  sll s2, t2, a3
  slli a1, a1, 10
  beq a0, a2, L7
  addi s3, a4, -42
L7:
  sltu t1, s3, a4
  sub s2, a5, s3
  sltiu a0, a1, 952
  cm.push {ra}, -16
  addi a1, a3, 3
  cm.pop {ra}, 16
  sw a3, 180(gp)
  sll a1, s4, s2
  andi a2, a4, 1484
  sh a1, 112(gp)
  or a2, a5, s4
  and a0, a0, t2
  blt s3, a5, L8
  addi s4, t2, 58
L8:
  and s4, a1, a2
  and a3, t0, a2
  sra t1, a0, s4
  sw a4, 220(gp)
  lw s2, 188(gp)
  lb s4, 95(gp)
  sra t1, a2, a4
  sw t2, 148(gp)
  remu t0, a2, t1
  sll t0, a0, a0
  mul a4, a5, t0
  sw s4, 40(gp)
  sltiu a2, t0, -1163
  sltiu t2, a0, 972
  cm.push {ra}, -16
  addi a5, a1, 3
  cm.pop {ra}, 16
  srli a2, s3, 23
  mul a5, t0, a5
  sh s3, 160(gp)
  sra a3, t2, a5
  andi t2, a2, 134
  bltu s4, a4, L9
  addi t1, a4, 10
  addi t0, t1, 50
L9:
  sw t1, 224(gp)
  lw a1, 52(gp)
  ori s2, s3, 1802
  mulhu a3, t2, t2
  bltu a0, a1, L10
  addi a3, a2, 38
  addi a4, a3, -35
L10:
  sll t1, s4, a3
  sltiu a0, s4, -999
  mul s3, a4, a0
  bge a5, a1, L11
  addi a0, s3, -40
L11:
  rem a3, t1, s4
  cm.push {ra}, -16
  addi t0, t2, 3
  cm.pop {ra}, 16
  sll s4, s3, s4
  cm.push {ra, s0-s1}, -16
  addi t0, s3, 3
  cm.pop {ra, s0-s1}, 16
  ori s3, a3, -1522
  bne s4, a2, L12
L12:
  ori s4, a4, 218
  sw a3, 108(gp)
  lw t0, 252(gp)
  sub a5, a3, s3
  xori t2, t2, 1745
  j L13
  addi a5, s2, 1
L13:
  srai a3, t2, 10
  mulhsu a3, t0, s4
  addi a2, s2, 1593
  andi s2, a2, 1210
  blt t0, a5, L14
L14:
  srl s3, s3, t1
  sw a5, 100(gp)
  lw t1, 4(gp)
  cm.push {ra, s0-s1}, -16
  addi s2, s4, 3
  cm.pop {ra, s0-s1}, 16
  slti t1, s2, -613
  slt t1, a4, a1
  add a3, s3, a1
  xori t0, s4, -752
  cm.push {ra}, -16
  addi s4, a4, 3
  cm.pop {ra}, 16
  srai t1, s2, 3
  remu t2, s3, t0
  mulhu s3, a2, a1
  cm.push {ra, s0-s4}, -32
  addi s4, a4, 3
  cm.pop {ra, s0-s4}, 32
  cm.push {ra, s0-s4}, -32
  addi s2, a1, 3
  cm.pop {ra, s0-s4}, 32
  sll a2, s4, a5
  div s3, t0, s2
  sra a3, t2, s4
  slti s4, a3, -1507
  sw a4, 92(gp)
  lw s3, 60(gp)
  sltu s4, t1, a5
  srl a3, t1, a3
  slt a5, a4, a1
  mulh s2, a0, s2
  addi a5, a4, -1186
  sra t1, t0, s2
  and a2, a0, a5
  sltiu a5, s3, 1426
  sw t1, 212(gp)
  bge a2, a3, L15
  addi a4, s2, -26
L15:
  sll t2, a0, a5
  slt a2, t2, a5
  bne s4, a4, L16
  addi t0, a0, -37
L16:
  cm.push {ra, s0}, -16
  addi a3, a1, 3
  cm.pop {ra, s0}, 16
  srli t2, t0, 18
  cm.push {ra, s0-s2}, -16
  addi t0, t1, 3
  cm.pop {ra, s0-s2}, 16
  addi s4, a3, -1216
  srl s2, a5, s3
  add a4, s4, a5
  sw s2, 248(gp)
  sub a0, a0, s4
  slti a3, a5, 891
  bltu s3, a3, L17
  addi a4, a1, 43
L17:
  sll a0, a1, t0
  sll a4, a3, a0
  cm.push {ra, s0}, -16
  addi t2, t0, 3
  cm.pop {ra, s0}, 16
  j L18
  addi a5, s3, 1
L18:
  add s4, a4, s4
  mulhu s2, s2, a4
  addi t2, s2, -904
  lb s4, 67(gp)
  sll s4, s3, a4
  cm.push {ra, s0}, -16
  addi s4, a4, 3
  cm.pop {ra, s0}, 16
  andi t1, s2, 570
  bgeu a4, s2, L19
L19:
  j L20
  cm.push {ra, s0-s1}, -16
  addi a5, t2, 1
L20:
  sltu t1, s4, t0
  mulhu a0, s4, a0
  blt a0, a5, L21
  addi t0, t2, -12
L21:
  srai a4, t0, 27
  srai s4, a1, 20
  slti t1, t2, -1540
  cm.push {ra, s0-s4}, -32
  addi s3, a3, 3
  cm.pop {ra, s0-s4}, 32
  xor t0, a5, a3
  mulhsu t2, a0, a4
  ori t2, a4, -1549
  srli a3, s2, 10
  j L22
  addi a2, a3, 1
L22:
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

