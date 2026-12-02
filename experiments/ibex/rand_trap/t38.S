  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1677036568
  li a1, -942675617
  li a2, -16785253
  li a3, 445959811
  li a4, 1026796278
  li a5, 888255039
  li t0, -466430624
  li t1, -1318844764
  li t2, 523971387
  li s2, -1961335161
  li s3, 211267797
  li s4, 762937774
  li s9, 0x40000000
  li s10, 0x1ffffc
  sll a2, s2, a2
  srl s2, a0, a4
  srl s2, a2, a5
  andi s3, t1, 1444
  slli a4, t2, 17
  divu t1, t2, a3
  blt s3, a5, L1
  addi a4, a1, 57
  addi a4, a3, 16
  addi s4, t0, -18
L1:
  add t1, a2, a0
  slti a2, a2, -81
  add a3, a0, a4
  bge a5, a5, L2
  addi a3, t2, -54
  addi a3, t2, 42
L2:
  slt a0, t0, s3
  bne a5, s2, L3
L3:
  sw a4, 28(s9)
  sw a5, 144(gp)
  sub a2, s4, t1
  j L4
  addi s3, a4, 1
L4:
  sltu a2, s2, t0
  srl a3, s2, s4
  bne s4, a0, L5
L5:
  sra a1, s2, s2
  sub a3, a0, a4
  sra a4, a4, s2
  ebreak
  sw s2, 0(s9)
  divu a1, s2, t1
  sra s2, t0, a2
  beq s2, a0, L6
  addi a0, a4, 5
L6:
  j L7
  addi s3, s3, 1
L7:
  mulhsu a3, a1, s4
  sw t1, 220(gp)
  lw a5, 68(gp)
  sw s2, 132(gp)
  divu a2, a3, s4
  sll a4, a3, s3
  j L8
  addi s4, a5, 1
L8:
  lb s4, 138(gp)
  j L9
  addi a4, a5, 1
L9:
  addi a0, a5, -439
  bge a5, a5, L10
  addi a0, a5, 0
  addi a0, a0, -7
L10:
  sub s2, t0, s4
  .word 0xffffffff
  bne a3, t0, L11
  addi a0, s4, 28
  addi s4, s4, -53
  addi a4, a2, 29
L11:
  slt a2, a2, s4
  add a3, s4, t1
  slt a1, a3, s4
  sw a0, 3(s10)
  and a2, a4, s2
  srl a2, a5, a4
  .2byte 0x0000
  and s2, s3, s4
  sub t1, a4, a0
  and s3, t2, a1
  sra s4, a1, t1
  sub a3, s3, s3
  sll t1, a2, a0
  bge a2, a3, L12
  addi a0, a1, -8
L12:
  bge s4, a0, L13
  addi a5, s2, -21
  addi s2, a3, 13
L13:
  csrrw a0, mscratch, a2
  xor t0, s4, s4
  sub a3, a2, a1
  and a4, a3, a0
  xor s4, s4, t0
  sw a0, 3(s10)
  or t1, t2, t2
  sw s4, 132(gp)
  slti a2, a4, -1886
  xori a1, s2, -1808
  ebreak
  slli a3, a5, 25
  sll t1, s3, s4
  slli s4, s2, 8
  mul a0, s2, a3
  .2byte 0x0000
  sltu a4, a2, s2
  sll a0, t1, t2
  bne a0, t0, L14
  addi a4, a3, -39
  addi a5, a2, 56
  addi t0, t2, 17
L14:
  bge s2, t2, L15
  addi t0, a0, 41
  addi s2, a1, 1
  addi a1, a5, -61
L15:
  lh t2, 3(s9)
  lw a4, 56(s9)
  addi a5, t1, 1679
  srli s2, s2, 14
  slti a2, t2, 281
  addi a2, t2, -1624
  sw s3, 140(gp)
  or a5, t0, a2
  sw a3, 184(gp)
  lw s4, 228(gp)
  slli s2, s4, 9
  sw s3, 152(gp)
  lw t0, 12(gp)
  rem s2, t2, a5
  sltiu t1, a3, -358
  lb a3, 58(gp)
  srli t0, a2, 31
  lb s4, 90(gp)
  or s2, t0, a5
  sw t2, 180(gp)
  lw s4, 12(gp)
  beq s4, a3, L16
  addi t2, t1, 20
  addi t1, a1, -46
  addi a4, a5, -48
L16:
  bne t2, a4, L17
  addi s4, s2, 19
  addi t0, a2, 56
  addi a0, a0, 54
L17:
  csrrw t0, mscratch, a1
  divu a4, t1, a5
  xori a3, a1, -997
  sll s3, t1, a1
  mulhsu a3, s2, a2
  .word 0xffffffff
  lw s2, 2(s10)
  sh a5, 188(gp)
  sw a0, 136(gp)
  xor a1, a2, a5
  or t0, a5, a1
  sltiu t2, s2, 820
  lw a0, 12(s9)
  sh a5, 224(gp)
  sub t0, a4, s2
  sltu t1, s4, a0
  mulh a3, t0, s2
  sub t2, t2, a5
  xori s2, a4, -339
  sw a4, 180(gp)
  sw t1, 80(gp)
  lw s4, 32(gp)
  lh a1, 0(gp)
  add a5, s4, a0
  mulhsu s4, a3, s2
  srl t1, t2, t2
  bltu t1, t0, L18
L18:
  sll a5, t2, s2
  sra t2, a3, t0
  srai t0, a0, 6
  sltiu a3, s3, -1100
  mulhu a4, a1, t2
  lbu s4, 118(gp)
  srl s2, t0, a2
  slt a3, t2, t2
  blt a4, s4, L19
  addi t0, a1, 24
L19:
  and t0, a3, a4
  sra t0, s3, s2
  sra s2, s2, a0
  add t0, a3, t1
  srli a5, t2, 4
  slli a4, s4, 6
  slt a2, s4, s3
  sltu a1, a1, a0
  lhu t0, 86(gp)
  csrrw a4, mscratch, a2
  j L20
  addi s4, a4, 1
L20:
  and a1, t0, s3
  sra a2, t1, s2
  bge a1, t1, L21
  addi t1, t0, -40
  addi a0, s4, 46
  addi a0, a5, -41
L21:
  xori t2, t1, -635
  srai a3, t2, 4
  bltu a0, a5, L22
  addi s2, s2, 21
  addi t2, t2, -30
L22:
  srli t1, a5, 22
  sub s3, a0, a0
  slti s2, s4, 1472
  mulh s2, a2, a0
  bltu s2, a3, L23
  addi a5, t0, -8
  addi s4, a4, -10
  addi s2, s4, 4
L23:
  srl s2, a5, a2
  slti a3, t1, -774
  xor t2, t1, t1
  mulh s2, a5, t2
  lb a3, 125(gp)
  sub a2, a4, a2
  slt a4, a4, t2
  or a2, s2, s3
  or t2, a4, s2
  xor a3, a1, a3
  lhu s4, 70(gp)
  srl t2, a2, s4
  bne a4, t2, L24
  addi t2, s3, -8
  addi t0, t1, 23
L24:
  slt a3, t0, t2
  or a2, a4, a1
  slti a2, t1, -1172
  addi a0, a5, -704
  andi t2, t1, -312
  sw a4, 4(gp)
  lw t1, 196(gp)
  addi a1, s3, 719
  srli s3, t1, 30
  sltu a0, t0, s4
  mulhu a0, t1, a0
  and a5, a4, s3
  slti a2, a0, 1675
  sltiu a2, t1, 654
  xor a0, t2, t0
  sub t2, t1, s4
  and s4, a1, a3
  and s3, a5, s2
  srai s2, a4, 3
  beq t0, s2, L25
  addi s2, s3, 28
  addi a5, a2, 16
L25:
  add a3, s2, a3
  addi a1, t2, 39
  lw a3, 1(s9)
  sw a3, 196(gp)
  lw a4, 148(gp)
  divu t0, t0, s4
  and t1, a5, a2
  and s2, s3, a4
  divu s2, t0, a5
  sltu s2, t0, s4
  sra a5, s2, t0
  lhu s4, 34(gp)
  bltu t0, t0, L26
  addi a4, a5, 21
  addi s2, t2, -26
  addi a1, a4, -60
L26:
  div s4, t0, a3
  mulhu t0, a5, a1
  lw t1, 56(s9)
  divu t2, a0, a2
  srl a0, a3, t1
  sw a3, 72(gp)
  blt t0, a3, L27
L27:
  slt t2, a0, s3
  andi a4, t2, -1554
  lw a3, 2(s10)
  slti t2, a0, 66
  andi t0, a1, 822
  sll a2, t2, t1
  mulhu a3, t0, s3
  sub s4, a1, s2
  or t2, a5, s2
  sltu t2, a2, s4
  sh t0, 3(s10)
  beq s3, a4, L28
  addi a4, t2, 5
  addi a0, s2, 63
L28:
  mulhu s2, s4, t2
  sra s4, a4, s4
  srl s4, s2, a2
  addi a5, s2, -1003
  sub t2, s4, s2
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

