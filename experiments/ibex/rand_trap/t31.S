  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1412000393
  li a1, 566488183
  li a2, 636651871
  li a3, 700546251
  li a4, 1056315871
  li a5, 1365523816
  li t0, 476882453
  li t1, -1973636017
  li t2, 187171633
  li s2, 1153564777
  li s3, 1295981637
  li s4, -1527948542
  li s9, 0x40000000
  li s10, 0x1ffffc
  bgeu a2, a1, L1
  addi s4, a4, -54
  addi a0, s3, 49
L1:
  or a2, t1, t2
  blt s3, t1, L2
L2:
  divu a0, a3, s2
  addi a1, a3, -850
  addi a2, a2, 286
  bltu a2, t2, L3
  addi a0, a0, 52
L3:
  sw s4, 12(gp)
  lw a2, 100(gp)
  andi t1, s3, -1116
  sltu a0, t2, t1
  divu t2, a4, a4
  lh t0, 3(s10)
  mulhsu s2, t0, a4
  lh t1, 130(gp)
  srai s2, a1, 1
  lw s4, 56(s9)
  mulhsu s4, t0, t1
  srl s4, t1, a1
  rem t2, t1, t0
  srl a5, a5, a0
  sw t0, 188(gp)
  andi a5, a3, -1739
  and s2, s4, s2
  srl s2, a1, a0
  sltiu a4, t1, 1931
  sltu a5, s2, a1
  slt a3, t1, a0
  add a2, s4, a2
  srai a5, a0, 24
  sb s2, 12(gp)
  rem a4, t0, t1
  bgeu s2, s2, L4
  addi a5, a5, -5
  addi s4, a0, 55
L4:
  sw t1, 136(gp)
  lh t1, 3(s9)
  slt a2, a1, a5
  sw a0, 28(gp)
  lw t1, 172(gp)
  j L5
  addi a3, s4, 1
L5:
  sltu t1, a5, a2
  remu a2, a5, a1
  sw s2, 196(gp)
  srl a1, s4, a3
  slt s2, a5, s3
  and s3, a0, t0
  divu t1, s4, s3
  csrr t1, 0x5c0
  sw a2, 196(gp)
  lw s4, 240(gp)
  sub s3, t1, s3
  sw a3, 228(gp)
  srl a2, s4, a1
  and a5, a2, a0
  bne s4, t2, L6
  addi s2, s2, -17
L6:
  mulhu s3, a3, a0
  xor s2, s2, a0
  div a2, t0, s3
  c.ebreak
  j L7
  addi a4, a4, 1
L7:
  add a0, t1, s4
  sw t1, 220(gp)
  lw t0, 52(gp)
  bne a4, s4, L8
L8:
  blt t1, t2, L9
  addi a1, a0, -2
L9:
  slti s2, a4, 1038
  div t1, a1, a1
  xor a0, a3, a0
  sub a0, t0, s3
  andi a0, t0, -1471
  or a1, t2, a1
  lb s4, 237(gp)
  ori t0, a5, -132
  xor a4, a4, a3
  remu s4, a0, s2
  sra t0, t2, a4
  sb a4, 99(gp)
  sll a5, a1, t2
  addi a2, s3, 191
  xori a1, a1, 1886
  j L10
  addi t1, s3, 1
L10:
  sll t0, a0, t2
  and a4, a5, a5
  ori a1, a5, -1319
  xor t2, a5, a4
  sb a2, 41(gp)
  slt t2, s2, t2
  ori s4, a3, 1741
  xori t0, s4, -1984
  bne s3, a5, L11
L11:
  ecall
  or s2, s2, a2
  addi s3, s4, 1721
  remu a3, t2, a0
  j L12
  addi a0, t2, 1
L12:
  beq t1, s3, L13
  addi a2, a4, 43
  addi t0, t0, -39
L13:
  ecall
  sltu s2, a0, a1
  sub t1, t0, s2
  sw s3, 92(gp)
  lw t1, 216(gp)
  slli a3, a3, 20
  or a1, a2, t0
  addi a1, a0, 919
  sll a4, t0, t0
  sw t2, 184(gp)
  lw s2, 76(gp)
  sub a0, a2, a1
  lw t0, 2(s10)
  j L14
  addi a0, s3, 1
L14:
  addi t2, t1, -114
  sub a5, t2, a5
  sll s2, t1, t0
  or t2, a2, a0
  srai a5, t1, 4
  blt a4, a1, L15
  addi a1, t2, -30
L15:
  or a0, a2, t0
  lh s4, 3(s10)
  add a1, a5, a4
  sw a3, 20(gp)
  srl s3, s3, s3
  sub a0, a2, a3
  lhu a4, 156(gp)
  sltu t2, a3, a0
  mul a2, a0, a4
  sh s2, 120(gp)
  and s2, a2, a4
  and s4, t2, s2
  slt a5, t0, t2
  sltiu t2, t0, -885
  blt t1, s2, L16
  addi a5, s4, 62
L16:
  bne t2, t2, L17
  addi a4, t0, -13
  addi s4, a4, 53
L17:
  andi a1, s3, -1076
  j L18
  addi a1, a1, 1
L18:
  and a5, a5, a3
  add a0, a4, s4
  and t0, a3, a2
  addi s4, a1, -888
  csrr a0, minstret
  xor t0, a3, a0
  sub t2, a3, t1
  slli a1, s3, 19
  lb s2, 138(gp)
  sub a0, s4, a2
  sltu t1, t0, a4
  blt a1, a4, L19
  addi s4, s3, 38
  addi a1, a2, 49
L19:
  sh t1, 3(s10)
  .word 0xffffffff
  ori t2, s2, -772
  slt s3, t0, s3
  bne t2, a4, L20
  addi a5, t0, -8
L20:
  sw a1, 40(s9)
  and t1, s4, a4
  add a1, a5, a4
  and a1, a5, a5
  sra s2, a1, s3
  sh a2, 192(gp)
  sub t1, a0, s3
  sra a2, a0, a4
  mulhsu a2, a4, a2
  add a4, s2, a1
  lb a0, 114(gp)
  sw a5, 3(s10)
  sb s3, 86(gp)
  sub t0, t0, t1
  and t0, a1, a3
  sw s2, 148(gp)
  lw t0, 68(gp)
  .word 0xffffffff
  srai a2, s3, 5
  lhu a3, 222(gp)
  xor a2, t2, a1
  remu a1, t1, s3
  sll a5, a4, a2
  sw s3, 124(gp)
  lw a3, 220(gp)
  sw a4, 96(gp)
  lw a5, 212(gp)
  sll t2, a3, a3
  bge s4, t1, L21
  addi a4, a4, -26
  addi a0, a5, 9
L21:
  beq s4, a5, L22
  addi t2, s2, -10
  addi a2, a0, -5
  addi a2, s3, 14
L22:
  sw t1, 172(gp)
  and t2, s2, a1
  bge a3, a2, L23
  addi t2, t1, -4
  addi s4, a5, 16
  addi a1, s3, 51
L23:
  add a1, a4, s3
  sw t2, 208(gp)
  lw a4, 164(gp)
  lhu a2, 2(gp)
  sltu a0, a1, a4
  sltu a1, a0, s3
  slt s3, s3, t0
  or a3, s2, s3
  remu s4, a0, a3
  srl a2, a3, s2
  lh a5, 3(s10)
  lh a4, 242(gp)
  xori s3, t2, -1819
  slt t1, a5, a0
  andi t1, s4, -1988
  slt t0, s3, s2
  lh t0, 3(s10)
  bltu t1, s4, L24
  addi s4, t2, -26
L24:
  blt a0, a4, L25
  addi t1, s4, 2
  addi t2, t1, 21
L25:
  xori a0, t1, 225
  slli a2, t0, 22
  lh a5, 3(s9)
  sw s4, 100(gp)
  lw a2, 96(gp)
  add t0, a3, a5
  j L26
  addi a2, a0, 1
L26:
  and a3, t2, a3
  sb t1, 177(gp)
  or s2, a0, a5
  sw t0, 248(gp)
  lw s4, 136(gp)
  srl a2, t2, a1
  sra a0, t0, s4
  slt a5, a0, a1
  lh a5, 3(s9)
  addi s4, t0, -297
  slt t2, t2, t1
  mulhu a4, a2, a3
  or a0, a4, t0
  sh a5, 16(gp)
  c.ebreak
  slti s2, s4, 947
  xor s3, t2, t2
  srl t0, a1, s3
  sw a0, 88(gp)
  xor a0, s2, a4
  bgeu s4, s2, L27
  addi a1, t2, -26
L27:
  bgeu a3, a3, L28
L28:
  sw t0, 216(gp)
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

