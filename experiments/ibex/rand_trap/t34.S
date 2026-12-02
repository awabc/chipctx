  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1824427994
  li a1, 1706717886
  li a2, -342795828
  li a3, -656245129
  li a4, -1245278733
  li a5, 1426662749
  li t0, 995795954
  li t1, -1240285619
  li t2, -271656766
  li s2, -1757062741
  li s3, -1031402830
  li s4, -2032361963
  li s9, 0x40000000
  li s10, 0x1ffffc
  j L1
  addi a2, s2, 1
L1:
  xori a0, t1, -329
  j L2
  addi s4, s2, 1
L2:
  xor t2, s2, s3
  sltiu a5, a0, 1454
  lhu a2, 78(gp)
  lw t0, 2(s10)
  srai a2, t2, 19
  addi a2, t0, -877
  lhu s4, 42(gp)
  ebreak
  sub a2, s3, s3
  blt a2, a0, L3
L3:
  rem s4, t2, a3
  .word 0xffffffff
  lw a1, 2(s10)
  srli a2, a0, 15
  add a5, s4, a3
  sltu s4, a0, t2
  sw a5, 156(gp)
  lw a0, 124(gp)
  sw a2, 56(gp)
  csrr s3, minstret
  blt s4, s2, L4
  addi s4, a4, 36
L4:
  or a1, a5, t1
  add t2, s4, t1
  lbu t2, 176(gp)
  xor a2, a1, a0
  j L5
  addi s2, s2, 1
L5:
  slli a3, a1, 10
  bgeu s4, a3, L6
  addi s2, t0, 24
L6:
  sw t0, 24(gp)
  lw a3, 88(gp)
  xori t2, a5, 1764
  add t2, a5, a3
  sltiu a3, a3, 1817
  sw a1, 3(s10)
  beq s4, a4, L7
L7:
  bge a0, a2, L8
L8:
  lhu a2, 108(gp)
  xor a3, a2, t0
  ori s3, t2, 1440
  xor s4, s3, a0
  and a3, a2, a3
  or a5, t1, t0
  lw a2, 40(s9)
  lhu a0, 146(gp)
  remu s2, a3, t1
  srai s2, a5, 2
  and a5, a3, a2
  or a0, a0, t0
  add t1, a1, a1
  sra s3, s4, t2
  j L9
  addi a4, a3, 1
L9:
  sb a3, 223(gp)
  xori a5, t0, -309
  sltiu s3, s3, -2000
  slt a4, a4, t2
  xori a4, t0, -1793
  sltu a2, s2, t0
  xor t0, t0, t1
  add s4, t2, t1
  slti s3, s3, 1891
  .word 0xffffffff
  lw a0, 2(s10)
  bgeu t1, s3, L10
  addi t1, t1, 21
  addi a2, t2, 40
  addi s2, t2, -44
L10:
  sltu t2, s2, s2
  sw a0, 140(gp)
  lb a1, 0(gp)
  lhu a0, 60(gp)
  csrrw a5, mscratch, a3
  add a1, s2, a2
  mul a5, a5, a4
  sll a5, s2, s3
  j L11
  addi t1, a0, 1
L11:
  srli a1, a3, 5
  sltiu t1, s3, -1837
  ebreak
  sw s3, 0(s9)
  sw s4, 68(gp)
  sw a5, 64(gp)
  lw s3, 76(gp)
  sra t0, s3, a4
  sll s4, a2, a5
  .word 0xffffffff
  lh a4, 3(s10)
  blt a1, a0, L12
L12:
  sltiu a3, s4, -1065
  lb t2, 24(gp)
  lh s4, 86(gp)
  ebreak
  sw a3, 0(s9)
  sub a0, s4, s4
  sltu t2, a4, t0
  andi s4, s3, -1029
  slt s4, s3, s4
  bgeu a1, a4, L13
L13:
  xor a0, s3, a2
  sltu a4, t1, t0
  sh s4, 234(gp)
  sw s2, 180(gp)
  and a5, a5, s2
  add a2, a0, s4
  sw a2, 32(gp)
  lw s2, 24(gp)
  sh s2, 158(gp)
  mul a3, s4, s3
  or a5, t0, s3
  j L14
  addi t0, s4, 1
L14:
  add a2, a2, t2
  sra a4, s3, t2
  sw s3, 144(gp)
  srli t1, t1, 25
  xor s3, a5, a3
  blt t2, t1, L15
L15:
  slli t1, a5, 29
  xori a0, t1, -1730
  slti s3, a4, 988
  sll a5, a0, s3
  sra t1, a4, s4
  div a0, t1, a4
  mulhsu t1, s2, s3
  sltiu a4, a4, -1194
  lbu a3, 190(gp)
  div a3, t1, t1
  xor a0, a5, a4
  csrr a5, minstret
  csrr t1, 0x5c0
  slt a0, a3, a5
  sltiu a3, s2, -1083
  sll a5, t0, a1
  sb t0, 110(gp)
  slt a5, a4, s3
  div s4, a4, a1
  bge a2, s3, L16
  addi t0, s2, 52
  addi s3, a3, 22
L16:
  ecall
  sltu t0, a4, t0
  lhu s4, 84(gp)
  ori a0, a4, -117
  j L17
  addi t0, t0, 1
L17:
  sub a5, t1, t1
  sltu t2, t2, a2
  sltu a3, a1, a1
  andi a5, a2, 1543
  sll t2, t2, s2
  slti t1, a0, 1343
  and a5, a3, a0
  srl t0, a0, a0
  srl t2, a4, a2
  srl s4, a4, t2
  sltu a4, t2, a3
  addi s4, a4, 953
  and s3, a5, a5
  sltu s3, a5, t2
  xor a5, s3, a0
  srl s2, s4, a5
  and a3, s3, a0
  j L18
  addi a1, a3, 1
L18:
  ori s4, a2, -1525
  lbu a4, 140(gp)
  sll a0, a1, t1
  and a0, a2, a4
  or a2, a5, a0
  sra t0, a1, t0
  j L19
  addi a2, s2, 1
L19:
  slt s3, a0, a4
  sltu s4, t2, a2
  div s4, t0, a1
  blt a0, s4, L20
  addi s2, a0, 24
  addi s2, a2, -59
L20:
  add t1, s4, a1
  bgeu a3, t1, L21
  addi a2, t2, -13
  addi t2, t1, -15
  addi t0, t0, -23
L21:
  ori a5, t0, 1918
  sb a5, 59(gp)
  xor s4, s4, a2
  sw t2, 16(gp)
  .word 0xffffffff
  sll a1, a1, a3
  sub t0, a0, a5
  bge a2, a0, L22
  addi a3, t0, -53
  addi t1, a2, 14
L22:
  and s2, a1, a0
  sub s4, t0, a1
  rem a2, a5, t0
  and a5, t0, a2
  bne s2, a5, L23
  addi a4, s3, -55
  addi a4, t2, 28
L23:
  sll t2, a5, t1
  sh s4, 106(gp)
  bltu s4, s2, L24
  addi a2, t1, -25
L24:
  lhu a1, 110(gp)
  addi a2, a3, -730
  add a2, a0, a2
  sw a3, 204(gp)
  lw a4, 20(gp)
  srl s4, a3, s2
  ebreak
  sw s2, 0(s9)
  or a1, a5, a2
  srl s2, t1, t2
  mulhu t1, a2, t1
  sw t0, 44(gp)
  lw s2, 64(gp)
  lb a5, 75(gp)
  sll s4, t0, s2
  xori t0, s2, 1182
  j L25
  addi a3, t2, 1
L25:
  blt a0, a1, L26
  addi t1, t1, -34
  addi s2, a2, -31
  addi t2, s4, -20
L26:
  srl a0, a5, a4
  sra s4, s3, a0
  rem s4, a1, s4
  bge a5, a5, L27
  addi s2, a0, 34
L27:
  sw a3, 168(gp)
  lw s4, 12(gp)
  and a4, s2, s2
  slli t1, t1, 4
  or t1, t0, t2
  sra a4, a0, s2
  add s3, a1, a4
  sltu s3, s2, a2
  slti t1, s3, -1540
  lh s2, 3(s10)
  blt a1, t2, L28
  addi s2, t0, -61
L28:
  srl s3, t2, t0
  sll s3, a5, a1
  slt a3, s3, a4
  sltu a4, a4, s3
  or s3, s2, t1
  sb a1, 58(gp)
  or t2, s3, t2
  blt t0, a3, L29
  addi s4, a2, 23
  addi a3, s2, 55
  addi a5, t0, 53
L29:
  blt s2, s2, L30
  addi a1, s4, 40
  addi t1, t0, -43
  addi a3, s4, 25
L30:
  mulh s2, a4, s4
  andi t2, a2, 1664
  ori t0, a4, -1817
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

