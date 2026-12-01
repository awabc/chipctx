  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1499591369
  li a1, 648258640
  li a2, 154112043
  li a3, 31936245
  li a4, -1986441000
  li a5, -284989606
  li t0, -1847456881
  li t1, -324187610
  li t2, 1922895273
  li s2, -443753964
  li s3, 2045500108
  li s4, 1539610315
  sltu a2, t2, a1
  slti s3, a2, -509
  slti t2, s4, -1560
  sw s3, 216(gp)
  slli t1, a5, 11
  lbu a3, 153(gp)
  srli a5, s4, 4
  and t0, a2, a5
  cm.push {ra}, -16
  addi t0, a0, 3
  cm.pop {ra}, 16
  bgeu a5, a5, L1
  addi s2, t1, 52
  addi a1, a1, 5
L1:
  srai s3, a1, 19
  sw t1, 196(gp)
  slti t1, a5, -1089
  srai a3, a4, 15
  xori t1, a1, 1242
  div a2, t0, t2
  sh s3, 118(gp)
  or a2, a3, s3
  xor s2, a2, a4
  sltu t0, t2, a5
  mul a2, s4, t2
  srli s3, t2, 25
  addi t1, s3, -487
  sub a3, t1, a2
  slti a0, a1, -809
  mulh a5, s2, a0
  j L2
  addi s2, t0, 1
L2:
  cm.push {ra}, -16
  addi s2, a5, 3
  cm.pop {ra}, 16
  sra t1, t1, t1
  ori a2, a1, 120
  slli s4, a2, 13
  cm.push {ra, s0-s4}, -32
  addi t2, a5, 3
  cm.pop {ra, s0-s4}, 32
  cm.push {ra}, -16
  addi t2, a4, 3
  cm.pop {ra}, 16
  lb a4, 85(gp)
  blt t2, t2, L3
  addi s2, a3, -3
L3:
  bltu a3, a3, L4
  addi a5, s4, -57
  addi a0, a4, 56
  addi a4, a3, 24
L4:
  addi s4, a5, -242
  or t1, a3, a5
  srai s2, a0, 22
  bge s3, a1, L5
  addi t1, a2, 47
L5:
  bge a1, s4, L6
  addi t0, s4, -43
  addi s4, a2, -21
  addi a2, a0, -26
L6:
  sw s3, 240(gp)
  addi t2, t2, -1932
  bltu s3, a1, L7
  addi t0, a3, -10
L7:
  or a3, a4, t2
  bge a4, t2, L8
  addi a0, s4, 26
L8:
  cm.push {ra, s0-s2}, -16
  addi s3, s2, 3
  cm.pop {ra, s0-s2}, 16
  bne a2, t2, L9
L9:
  j L10
  addi a2, s2, 1
L10:
  sub a2, t1, s2
  remu a5, s3, t2
  bne t2, a0, L11
  addi a4, a0, -39
L11:
  remu t2, a0, a1
  andi t2, s2, 222
  slli t2, t1, 16
  cm.push {ra, s0-s2}, -16
  addi a3, t1, 3
  cm.pop {ra, s0-s2}, 16
  or t1, a5, a1
  addi a3, s3, -783
  cm.push {ra, s0}, -16
  addi s3, s3, 3
  cm.pop {ra, s0}, 16
  sub a2, t1, a3
  andi t1, a2, -726
  sh t0, 214(gp)
  addi a1, s4, 720
  rem t1, s4, a0
  addi s2, a4, -1124
  cm.push {ra, s0-s1}, -16
  addi a3, a1, 3
  cm.pop {ra, s0-s1}, 16
  srl a2, a4, a2
  j L12
  cm.push {ra, s0-s1}, -16
  addi s3, a4, 1
L12:
  cm.push {ra, s0-s1}, -16
  addi s2, t1, 3
  cm.pop {ra, s0-s1}, 16
  srl a0, s4, a2
  cm.push {ra}, -16
  addi a4, a0, 3
  cm.pop {ra}, 16
  beq s2, a3, L13
  addi a1, t1, -62
  addi a5, t2, 42
L13:
  cm.push {ra}, -16
  addi a4, s2, 3
  cm.pop {ra}, 16
  div a3, a1, a2
  xor a3, a4, s3
  mulhu a3, a4, t1
  add a0, a4, a0
  slt t2, t2, a3
  srai t1, a1, 27
  sw t0, 156(gp)
  cm.push {ra, s0}, -16
  addi a5, a3, 3
  cm.pop {ra, s0}, 16
  addi a5, a0, -1469
  sw t0, 28(gp)
  lw a4, 192(gp)
  j L14
  cm.push {ra, s0-s1}, -16
  addi s3, a4, 1
L14:
  xor t1, a2, a2
  slti a4, a5, 602
  and a4, a3, a5
  xor t0, a1, t1
  mul a3, a3, t2
  sltu a1, a2, t0
  or a0, a4, a4
  sltu t2, a2, s3
  andi a5, s4, 279
  lhu s3, 218(gp)
  lhu t2, 8(gp)
  sw s3, 116(gp)
  lw s4, 20(gp)
  sra a5, a1, t0
  mulhsu s3, a0, s3
  srai a0, t1, 5
  sw s4, 240(gp)
  lw a1, 36(gp)
  j L15
  cm.push {ra, s0-s1}, -16
  addi a3, s4, 1
L15:
  sw t1, 36(gp)
  lw t1, 144(gp)
  bne s3, s3, L16
L16:
  sw a4, 152(gp)
  xor t1, a0, t1
  cm.push {ra, s0-s2}, -16
  addi a1, s4, 3
  cm.pop {ra, s0-s2}, 16
  sra t2, a4, t1
  srli a1, t2, 5
  cm.push {ra}, -16
  addi a0, a4, 3
  cm.pop {ra}, 16
  bne a4, t0, L17
  addi a1, s2, -41
L17:
  and t2, a4, a5
  sw t2, 56(gp)
  and t1, t0, a0
  srl t1, s3, t1
  xori a2, t0, 541
  sll a5, a0, a5
  beq a3, s4, L18
  addi a4, a5, -48
  addi t0, t0, -45
L18:
  ori t0, a4, -1215
  and s3, a4, s3
  sll a4, t0, t2
  srl a5, t0, a0
  cm.push {ra}, -16
  addi t2, t2, 3
  cm.pop {ra}, 16
  sltu s4, t0, t1
  beq a4, t1, L19
  addi a2, t1, 42
L19:
  sltiu a4, a4, 83
  slti a3, a4, 1182
  or s3, a2, a1
  remu t1, t2, a3
  cm.push {ra, s0-s4}, -32
  addi t1, t0, 3
  cm.pop {ra, s0-s4}, 32
  slt a1, a2, a5
  sltu a3, a5, a4
  srl a0, s4, t0
  ori t2, a3, 722
  blt a4, s2, L20
  addi s3, t2, -9
L20:
  sra a3, t0, t0
  addi a4, a0, 1435
  sh s2, 0(gp)
  andi t2, t1, -1155
  sub a2, t2, s3
  cm.push {ra, s0-s2}, -16
  addi s4, s4, 3
  cm.pop {ra, s0-s2}, 16
  or a0, a0, a2
  div a0, s3, s4
  cm.push {ra, s0-s2}, -16
  addi s3, a4, 3
  cm.pop {ra, s0-s2}, 16
  lbu a1, 153(gp)
  cm.push {ra, s0}, -16
  addi a3, t0, 3
  cm.pop {ra, s0}, 16
  blt a0, t2, L21
  addi a4, a5, -2
  addi t1, t2, -4
  addi t2, a3, -57
L21:
  cm.push {ra}, -16
  addi s4, s3, 3
  cm.pop {ra}, 16
  srl t1, s3, s3
  sll a3, s3, t0
  srl a0, s4, a5
  ori t0, a3, -1496
  or a3, a4, a3
  srai a4, a4, 31
  sw t1, 28(gp)
  add t0, a0, a3
  cm.push {ra}, -16
  addi a2, t0, 3
  cm.pop {ra}, 16
  sub t1, s4, a5
  cm.push {ra, s0}, -16
  addi a2, a5, 3
  cm.pop {ra, s0}, 16
  sw s4, 16(gp)
  lw t2, 192(gp)
  beq t1, a2, L22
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

