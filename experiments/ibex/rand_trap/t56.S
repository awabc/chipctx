  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 643840774
  li a1, -1054850521
  li a2, 240403788
  li a3, -333969861
  li a4, -403015174
  li a5, -626703310
  li t0, -445608920
  li t1, -1438414838
  li t2, 1391732874
  li s2, -76851142
  li s3, 972096786
  li s4, -2126179690
  li s9, 0x40000000
  li s10, 0x1ffffc
  or s4, s3, t1
  divu t1, a0, a0
  slli a5, a5, 29
  or t1, a2, a3
  j L1
  addi a4, s4, 1
L1:
  ori t1, a2, 1251
  srl s3, a4, a3
  lh a1, 3(s9)
  lw t2, 1(s9)
  or a2, t1, a3
  slt t0, a2, a3
  slt a2, a2, t0
  slt a2, s2, a4
  sll s4, a2, s2
  addi a4, a4, 1753
  andi a1, t1, 601
  add s3, a5, t0
  sh s4, 212(gp)
  and t1, a3, a4
  xor a0, a2, a3
  sw t0, 12(gp)
  lw a5, 56(gp)
  slti t2, a5, 213
  ori a2, s3, 888
  or t1, a5, s4
  lhu s3, 172(gp)
  sw t2, 148(gp)
  lw a4, 24(gp)
  lh t2, 116(gp)
  ebreak
  sw s3, 0(s9)
  .word 0xffffffff
  lw a2, 2(s10)
  .word 0xffffffff
  srai t1, a0, 7
  sltu a5, t1, t2
  sw a1, 3(s10)
  lw a0, 0(s9)
  ecall
  mul a0, a2, a2
  and s4, a3, s2
  sltiu t1, s4, -901
  or a3, s3, s3
  sw t2, 64(gp)
  lw a3, 52(gp)
  srai a5, t2, 7
  xori t0, t2, 986
  lw s4, 56(s9)
  srai s4, a2, 2
  csrr t0, 0x5c0
  addi s4, t1, -1166
  add t0, s2, t2
  sll t1, t0, a4
  blt t2, a4, L2
L2:
  sw a1, 8(gp)
  lw a1, 32(gp)
  div s3, a1, a5
  sub a0, t2, t0
  sw a3, 172(gp)
  lw a1, 244(gp)
  sra a5, a3, a1
  add a1, t2, t0
  lb a2, 3(gp)
  lb t0, 111(gp)
  bltu s2, s3, L3
L3:
  or a2, s2, a0
  add s3, a3, t1
  ori a5, a2, 871
  j L4
  addi a4, a0, 1
L4:
  and a5, a1, s3
  sw t2, 32(gp)
  sll s3, t2, s2
  ori s4, s4, 278
  srl a1, t0, a0
  srl a5, t0, a1
  add a4, t1, s3
  j L5
  addi a1, t0, 1
L5:
  bne s3, s4, L6
L6:
  srai a2, a0, 13
  xor a4, s3, a1
  sw t1, 228(gp)
  lw a0, 232(gp)
  csrr a0, 0x5c0
  sll a1, s2, s4
  lb t0, 98(gp)
  sll s4, t1, a2
  sub a2, a4, a1
  ori s2, t0, -2039
  sw s4, 168(gp)
  lw s2, 240(gp)
  slt t1, a1, s3
  csrrw s3, mscratch, a0
  srai a2, t1, 31
  beq a1, s2, L7
  addi a3, s2, 19
L7:
  lb s2, 13(gp)
  lw t0, 4(s9)
  sll s2, t1, t1
  .word 0xffffffff
  bltu t1, a3, L8
  addi t1, a2, 9
  addi a2, t0, -13
  addi t1, s4, 20
L8:
  or a3, t0, s4
  sw t2, 76(gp)
  lw a5, 108(gp)
  and a0, t2, a5
  sw a2, 24(gp)
  bge a0, s4, L9
L9:
  mulhu a1, s4, a4
  sltu a5, a1, a5
  lhu t0, 178(gp)
  sltiu a4, t0, 1480
  .word 0xffffffff
  lw a1, 2(s10)
  sw a2, 80(gp)
  lw t0, 232(gp)
  lbu a5, 159(gp)
  slli a4, t1, 5
  add t2, a3, a4
  sltu a5, a5, t1
  slti t0, a2, -581
  slti a2, a2, 885
  lhu s3, 202(gp)
  bltu a4, s2, L10
  addi s4, a5, -6
  addi a5, t0, -21
L10:
  csrr a2, 0x5c0
  slli s2, s2, 8
  add t0, a0, s3
  ori s3, a3, -1986
  sw s2, 232(gp)
  lw a3, 232(gp)
  srl t2, a4, a5
  j L11
  addi a5, s2, 1
L11:
  sw a5, 28(gp)
  lw a5, 28(gp)
  sltiu s4, s3, 704
  sh a1, 244(gp)
  rem a4, a0, t0
  lbu t2, 130(gp)
  sw s2, 68(gp)
  lw t1, 216(gp)
  beq a4, s3, L12
  addi s4, a5, 25
L12:
  sh t0, 3(s10)
  sw s3, 16(gp)
  bgeu a3, s2, L13
  addi a1, t2, -6
  addi s4, a5, 46
  addi a0, a5, -37
L13:
  j L14
  addi t0, a1, 1
L14:
  ebreak
  bgeu a1, a1, L15
L15:
  or a5, a0, a0
  srli a1, t0, 17
  sub a3, t0, t1
  or t1, t2, a2
  srli a3, a2, 20
  add a5, s2, a1
  srl a4, a3, t1
  srai t0, a4, 6
  sh t1, 3(s10)
  sltu a5, s2, t2
  slt a5, a1, a0
  ebreak
  bgeu a0, a0, L16
  addi t1, a3, -16
  addi t0, a3, 14
  addi s4, a1, 25
L16:
  addi a3, t1, 144
  lb s2, 60(gp)
  slt a5, a0, a0
  mulh s2, a5, a2
  srl t0, t0, a5
  sll s4, s4, a0
  srli a0, a3, 16
  sra t0, s4, t1
  bgeu s2, a1, L17
  addi s4, t1, -14
  addi a1, s2, -40
L17:
  mul a5, a3, a0
  sw t1, 36(s9)
  lhu a1, 252(gp)
  rem t0, a2, a1
  lh s4, 200(gp)
  addi a0, s2, -1575
  j L18
  addi a2, a5, 1
L18:
  sub t1, a0, t2
  divu a4, a5, t0
  and a0, s2, a3
  slli a2, a4, 28
  j L19
  addi t1, a0, 1
L19:
  sub t2, s3, s2
  sltu t0, a3, t2
  sw s3, 32(s9)
  j L20
  addi a3, a4, 1
L20:
  srai t2, a5, 10
  sltiu t2, s2, -1090
  and a1, a4, s3
  and t0, a0, a3
  sw t2, 248(gp)
  lw t1, 104(gp)
  sltiu t1, a4, -791
  sw t1, 236(gp)
  mulhsu s4, a0, a2
  addi t1, t0, -790
  andi a3, a2, 1921
  blt a0, a5, L21
  addi t1, s3, 6
  addi s2, t2, -13
L21:
  sll t0, s4, a0
  sra s2, t2, s2
  addi a5, a2, 1368
  j L22
  addi t1, a2, 1
L22:
  sw a3, 20(gp)
  lw a0, 176(gp)
  slt a2, a4, a3
  sw t2, 32(gp)
  xor a4, s4, a4
  ori t1, a3, -600
  slti a4, a2, 1461
  srai t0, t0, 30
  bge a4, a0, L23
L23:
  sltu a1, s3, t1
  and a3, s2, t1
  addi s4, a0, -1177
  sltu t2, s2, s3
  lh a4, 160(gp)
  ori t0, a0, 1884
  slti t2, a5, 1433
  sra a0, s4, a3
  lb s3, 213(gp)
  lhu s4, 242(gp)
  lbu t1, 229(gp)
  sub a5, s2, a0
  srl t1, s4, s3
  and a5, s4, s2
  and a3, a5, a2
  xori a0, a4, 1499
  sltu s3, a1, a5
  lh t1, 3(s9)
  bgeu a0, a1, L24
  addi a5, s4, -16
L24:
  ori a5, a4, -172
  slt a3, t2, s4
  or a2, a3, s4
  srli a1, s4, 29
  srli s2, t0, 29
  mulhsu s2, a4, a3
  lbu a0, 112(gp)
  lhu a2, 180(gp)
  xor t1, a0, a1
  sltu t1, t1, t1
  .word 0xffffffff
  lw a0, 2(s10)
  mulhsu s2, s2, s4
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

