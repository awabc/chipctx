  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1718649159
  li a1, 1539154182
  li a2, -1068055884
  li a3, 2058147590
  li a4, 1331223426
  li a5, 1580266808
  li t0, 2018718640
  li t1, -765417666
  li t2, -1596126264
  li s2, -1400127469
  li s3, 740253159
  li s4, -470206103
  li s9, 0x40000000
  li s10, 0x1ffffc
  bltu t1, a0, L1
  addi s3, a0, -53
  addi a0, s2, -34
L1:
  c.ebreak
  sw s3, 76(gp)
  lbu a5, 183(gp)
  csrr s4, 0x5c0
  srai s2, s3, 29
  sltiu s3, s4, 454
  srl a5, a3, t1
  sra a3, a5, t2
  sw s2, 60(gp)
  lw t0, 160(gp)
  srl t2, t2, a3
  blt t0, t1, L2
  addi a4, a5, -19
  addi t0, t2, -26
L2:
  sw a4, 104(gp)
  csrr t1, 0x5c0
  lh a3, 242(gp)
  srai a3, a3, 7
  srl s2, a1, s4
  sltiu a3, a5, -1052
  sll a0, a1, a1
  slt t1, t1, a0
  xor a3, a0, a0
  bge t2, a2, L3
L3:
  xori a5, a2, 1794
  sw t1, 164(gp)
  srl a4, s3, t2
  sub a5, a5, t1
  j L4
  addi s3, a4, 1
L4:
  lh s3, 78(gp)
  xor t1, t2, a2
  add s4, a3, a5
  or a4, a1, a2
  slti a4, a2, 1759
  sra a0, a3, a0
  bne a0, a3, L5
L5:
  mul a5, t1, a0
  and a3, a1, t0
  slti a4, s4, 175
  ori a1, t0, -86
  slt s4, t1, s4
  srai a1, t1, 25
  ebreak
  srl t1, a5, a5
  lhu a3, 224(gp)
  addi s3, t2, 683
  .word 0xffffffff
  csrr a5, minstret
  slt t2, a2, t2
  sw a0, 156(gp)
  ori a3, a3, -673
  mul a1, a2, s2
  div s3, t0, a0
  sw s2, 4(gp)
  lw a0, 160(gp)
  srli a2, a4, 20
  csrr s2, 0x5c0
  sh a5, 140(gp)
  bgeu t0, a2, L6
L6:
  ori a3, s4, 790
  srli a4, t2, 25
  sltiu s3, s4, -712
  srl t1, t1, a2
  xor a2, a2, a0
  xor a4, s3, a1
  sw a5, 12(gp)
  lw t1, 180(gp)
  sub a4, a5, a4
  srl a2, t0, t1
  lb a0, 6(gp)
  bltu a4, t1, L7
  addi a4, a1, 41
  addi a1, a0, -40
  addi a3, t2, -47
L7:
  bge s4, a5, L8
  addi a2, a2, 36
L8:
  srl s3, t1, a4
  and s3, a4, a2
  slt a0, a4, t0
  sh s4, 148(gp)
  ecall
  lb a1, 135(gp)
  .word 0xffffffff
  csrr t2, minstret
  ecall
  ebreak
  mulhsu t1, a1, a2
  j L9
  addi s3, t1, 1
L9:
  .word 0xffffffff
  csrr a3, minstret
  bltu t1, t0, L10
  addi s2, a1, -52
  addi s2, s2, 61
  addi s2, t0, 48
L10:
  xor a4, t1, s4
  sub t2, t0, t0
  csrr a2, minstret
  div a3, t2, a2
  remu a2, s2, a3
  sub s2, t2, s2
  xor a2, s4, s3
  xori a5, a5, -49
  srl t0, t1, a4
  sra a3, s4, a4
  .2byte 0x0000
  xor a5, t2, a0
  and a3, a1, a4
  bgeu a2, s4, L11
  addi s2, a1, 2
  addi t1, t0, -2
  addi s2, s2, -24
L11:
  sw a5, 188(gp)
  lw t1, 148(gp)
  srai s2, t2, 20
  srli t0, a4, 23
  bltu a1, a1, L12
  addi t2, a0, -5
  addi t1, a0, 5
L12:
  andi s3, t1, 1342
  ecall
  xor t2, a0, a2
  mulh t0, s2, t1
  bge a3, a1, L13
  addi s3, t2, -15
L13:
  sll a3, s4, a1
  andi a5, a2, 1024
  srai t1, t2, 3
  sb a0, 112(gp)
  addi a4, s4, -574
  ori a1, s4, 696
  or a3, t2, a1
  xor t0, a2, s3
  j L14
  addi a3, s2, 1
L14:
  srli t2, a0, 3
  andi a5, t2, 1373
  slti a3, a2, 93
  xor a4, a5, a4
  mul a4, s3, a5
  and a5, a5, s4
  ebreak
  mulhsu a2, t0, s4
  .2byte 0x0000
  ori a3, s4, -1516
  rem s2, a2, a0
  bge s4, t0, L15
  addi t0, a5, -24
L15:
  ori a2, s3, -1940
  sw a4, 212(gp)
  add a5, s2, a3
  sb s3, 191(gp)
  lhu s4, 176(gp)
  ori s3, s2, 730
  xor a2, t1, a1
  bltu t0, a4, L16
  addi s3, a4, 5
  addi a4, a3, -15
  addi s3, a3, 29
L16:
  or a0, a3, t2
  or a5, s4, s3
  xor a2, s4, a5
  ori s2, s4, -808
  sub a5, t2, s3
  bgeu t2, s3, L17
  addi a3, s4, -38
  addi a3, t0, -5
  addi a4, t0, -54
L17:
  slt a1, s2, a4
  bgeu s3, t1, L18
  addi a1, s2, 20
L18:
  sll t1, s3, t1
  mul s4, s3, a0
  ecall
  .word 0xffffffff
  .2byte 0x0000
  sltu t1, a2, a5
  divu a1, a5, a5
  lbu t0, 49(gp)
  add a2, a2, a3
  and a5, s2, a2
  csrr a3, 0x5c0
  csrr a3, minstret
  xori t1, t0, -1932
  csrr t2, minstret
  sltu s2, a3, a3
  andi a4, a5, -1171
  sw s2, 64(gp)
  remu a2, a3, a0
  lhu a5, 82(gp)
  ori t0, s3, -292
  bltu t2, t0, L19
  addi a1, a3, 56
L19:
  slt s4, a4, a1
  bgeu a3, s2, L20
  addi t1, a3, -17
L20:
  addi t2, t0, 244
  bltu s2, a4, L21
  addi s4, s3, 38
L21:
  sltiu a1, t1, -184
  div t1, t0, s4
  xori a4, a5, -898
  addi a2, a3, 1108
  sll t1, s2, a1
  sub a1, a0, a2
  bge t0, a1, L22
  addi a1, s3, -43
  addi t1, a1, 39
  addi a0, a5, 22
L22:
  sw s2, 112(gp)
  add s3, a4, a1
  add a5, a4, a5
  andi t2, a3, -97
  or a4, a0, t2
  sub t1, a4, t2
  add s4, a0, s2
  sub a2, a2, a0
  sra a4, a2, a5
  sltiu t2, a1, -846
  ori t2, a2, -1722
  or t2, s4, a1
  .word 0xffffffff
  csrr s4, minstret
  sw t2, 244(gp)
  sltiu a2, a5, -1872
  sll a0, a4, a1
  slti s3, a1, 204
  or t1, a4, t0
  bne a4, a5, L23
  addi t0, s2, 55
  addi t0, t1, 16
  addi a2, s4, -5
L23:
  xor t1, t0, s2
  ori t0, s3, 144
  sra s2, s3, a0
  xor a4, a3, t2
  add a0, t2, s2
  ecall
  c.ebreak
  bne s4, a4, L24
L24:
  sb a4, 158(gp)
  bltu s2, a5, L25
L25:
  mulhu a4, s4, s4
  sll t0, s3, a1
  sltu t2, a0, t1
  lbu s2, 34(gp)
  and a4, s2, s2
  sub a5, t2, a3
  rem t1, a0, s3
  j L26
  addi a2, s3, 1
L26:
  lb a0, 16(gp)
  divu s3, s2, s3
  and t1, a5, t0
  beq a4, a0, L27
  addi a3, t0, 23
L27:
  slt s4, t2, a0
  div a4, t2, t1
  .2byte 0x0000
  or t2, a1, s3
  srl a3, t2, s2
  sra t2, s3, s3
  j L28
  addi a5, s2, 1
L28:
  add t0, a0, s2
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

