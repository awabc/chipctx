  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1818313816
  li a1, -2056856067
  li a2, 990776023
  li a3, 19399045
  li a4, 1992292347
  li a5, -1095123532
  li t0, -114857442
  li t1, -2106322940
  li t2, -405221984
  li s2, -194957214
  li s3, 737744531
  li s4, 815197451
  li s9, 0x40000000
  li s10, 0x1ffffc
  srl a5, t2, a0
  sw a2, 104(gp)
  lw a4, 208(gp)
  remu a0, t0, a1
  sub t1, t2, t0
  slli s4, s3, 1
  slt a4, a4, t0
  slt s3, a0, a4
  sub s4, t1, a1
  xori s2, a5, 168
  slt t2, t1, a2
  and a3, s2, s4
  addi a4, s2, 1601
  or t1, t0, t1
  add a2, t1, s4
  xor s3, a5, t0
  div a4, s4, s4
  srai a0, s2, 25
  mulhsu s3, a2, a5
  or t0, a1, s4
  andi t0, a2, 565
  sub a2, s4, a1
  sra a0, a3, a3
  sll a5, t2, a2
  sb t2, 239(gp)
  beq a4, t2, L1
L1:
  xor s3, s2, s4
  csrr a5, minstret
  remu s3, t0, a4
  srli t1, a3, 12
  mulhsu t0, s3, s3
  sh t1, 80(gp)
  divu s2, a2, s4
  .2byte 0x0000
  or s4, t0, a0
  mulh s3, t2, a5
  ecall
  add a5, a5, s2
  sll a1, t1, t1
  xor s3, a0, a4
  ori t1, a4, -752
  bge a1, s2, L2
L2:
  ori s2, a1, 512
  add s3, a3, a2
  srl a5, t2, a2
  sll t1, t1, a4
  sra a2, a5, a4
  sub t0, a5, a0
  addi a4, s3, 504
  sub s2, t0, t0
  .word 0xffffffff
  sra s4, t2, t1
  bltu t1, a5, L3
  addi s4, t0, 33
  addi a4, a3, -7
L3:
  sltu t2, t2, a4
  c.ebreak
  and t0, a4, t0
  add a3, t1, a1
  ori t2, a5, 1199
  slti a3, a4, -1962
  csrrw t2, mscratch, a2
  bgeu s2, s4, L4
  addi t0, s4, -47
  addi a5, a3, 45
  addi a5, s2, 56
L4:
  slt t1, a3, a1
  sub a0, a5, a2
  addi a2, t1, -1192
  and a4, a4, s3
  sub a5, a4, a1
  xori a0, a2, 1921
  csrr t1, minstret
  sw a3, 36(gp)
  lw s3, 224(gp)
  beq s3, s2, L5
  addi a5, t2, -61
  addi s4, t2, -16
L5:
  or a3, s2, s4
  sw t2, 132(gp)
  sll a0, a0, t0
  lhu t2, 140(gp)
  sw a3, 164(gp)
  lw a3, 192(gp)
  srai a4, s3, 17
  andi a1, t0, -652
  bge a0, a0, L6
  addi a3, s2, -10
L6:
  blt a4, a1, L7
L7:
  sll s4, a2, s3
  sra a0, a2, a4
  xori a1, a3, -321
  andi s3, s3, -501
  slt s3, a4, s3
  add t2, s4, a5
  lb t2, 140(gp)
  xor t1, s4, t1
  ori s4, a0, 625
  add t2, a3, a0
  sltiu a0, t1, 659
  mulhu t1, a2, a0
  andi s2, a4, 1953
  .word 0xffffffff
  sw t2, 96(gp)
  lw a1, 196(gp)
  slt t0, s4, t1
  srai a5, t0, 9
  sw a2, 32(gp)
  lw t2, 52(gp)
  mulhu t2, t0, a4
  sw a2, 4(gp)
  lw a2, 248(gp)
  sll a2, t1, s2
  ebreak
  xori a1, a5, 351
  srai t1, s2, 13
  bne a4, a4, L8
  addi s2, t0, 42
  addi s2, a1, 5
  addi s3, a1, 9
L8:
  sw a4, 116(gp)
  lw t1, 116(gp)
  j L9
  addi s4, s2, 1
L9:
  bltu a0, t2, L10
L10:
  add a2, a5, a1
  sw t1, 164(gp)
  sw a0, 12(gp)
  sra t0, a5, s3
  slt s4, a0, t2
  mul t0, a4, s4
  xori a2, s4, -1942
  xor s2, t2, a0
  mulhsu a0, a0, a1
  srl s2, s4, a4
  addi a3, a0, 334
  sub t1, a4, a3
  addi a5, a1, 1455
  sw t1, 0(gp)
  lw a4, 72(gp)
  srl t0, s2, a3
  sltiu a5, s3, -866
  andi t0, s2, -842
  ori s3, s4, 1240
  csrr a0, minstret
  srl s2, s2, a0
  slt a5, s2, a4
  xor s2, t1, a5
  j L11
  addi s3, a3, 1
L11:
  sub a2, s2, t0
  addi a3, t2, -1566
  bge a1, t0, L12
  addi t0, s4, 21
  addi t1, s4, -42
L12:
  srl s2, a2, a4
  beq a5, t0, L13
  addi s2, s3, -55
  addi t2, a4, -11
  addi a2, s4, 47
L13:
  andi a1, a2, 1685
  sra s2, a3, a5
  mulh s4, t2, a0
  xori a4, a4, -1795
  sub a2, t0, t0
  csrrw a1, mscratch, t1
  or t1, a5, t2
  sw s3, 84(gp)
  slti a3, a0, 1099
  addi a2, a3, -1414
  add s4, a2, t2
  sra s4, s4, a1
  bltu s3, t1, L14
  addi a4, a5, 37
  addi t2, t0, -52
L14:
  sw t0, 116(gp)
  lw a4, 160(gp)
  sll t0, s4, s3
  j L15
  addi a2, a4, 1
L15:
  xori s3, s3, -1317
  xor t2, t2, t2
  j L16
  addi a0, t1, 1
L16:
  sub t2, a4, a4
  xor a5, s2, a4
  sll s2, a3, a2
  bgeu a5, a1, L17
  addi t2, a4, 38
L17:
  srl t0, a4, a0
  slti s2, a0, 398
  j L18
  addi a4, a4, 1
L18:
  sw t2, 172(gp)
  lw t0, 188(gp)
  ori t1, s3, -1956
  bne s3, s2, L19
  addi t0, a5, -57
  addi a0, s4, 9
L19:
  add t1, a5, s2
  srl s4, t0, t0
  ori a3, a3, 1755
  sltu a3, a4, a4
  sh a1, 120(gp)
  srl t0, a4, a5
  or a0, a4, t2
  sltu a2, a4, a1
  ebreak
  slti s3, s4, 1126
  xor s4, t1, s4
  srli t1, t0, 28
  add t0, t2, t2
  remu a0, a3, t1
  andi s3, s2, -1006
  sw a5, 80(gp)
  lw s2, 152(gp)
  .word 0xffffffff
  ori a0, t2, -1714
  xor s2, a3, a4
  and a2, s4, a5
  lhu a3, 66(gp)
  sll t1, a5, t1
  c.ebreak
  mul a1, t1, a5
  add t1, s4, a5
  sw a1, 28(gp)
  lw t1, 164(gp)
  sub s3, a2, t1
  ecall
  sw t0, 168(gp)
  csrr t0, 0x5c0
  sw a0, 204(gp)
  bne a1, a5, L20
  addi t0, t0, 0
L20:
  lh s4, 200(gp)
  ori a1, a0, -1561
  and a3, t1, a4
  bltu t2, s4, L21
  addi s4, a0, 28
  addi a1, a3, 40
L21:
  and s3, a3, s2
  xori t0, t2, 1786
  bne a4, a3, L22
L22:
  ecall
  andi s4, a5, 1612
  xori a0, a3, 598
  xor a0, a1, a1
  sll t2, a1, t1
  div t2, t2, t1
  lb t2, 185(gp)
  sltiu a4, s2, -1500
  sb s3, 159(gp)
  ecall
  .word 0xffffffff
  csrr s4, minstret
  lh t2, 144(gp)
  beq a0, a2, L23
  addi t0, a1, -26
  addi t0, t1, -50
L23:
  blt a3, s3, L24
  addi t0, t0, -11
L24:
  csrr t0, minstret
  bge a0, a1, L25
L25:
  srl s2, t1, a2
  sh t2, 34(gp)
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

