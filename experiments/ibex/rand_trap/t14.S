  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1303817756
  li a1, -1668741849
  li a2, 550340271
  li a3, -1141466527
  li a4, -1255420498
  li a5, -215589307
  li t0, -1377949354
  li t1, -1052583293
  li t2, -1249213667
  li s2, -648380123
  li s3, 1362130501
  li s4, 562033962
  li s9, 0x40000000
  sll a0, s4, t1
  ebreak
  addi s2, t1, -833
  slti s3, t2, 1270
  bne a1, a0, L1
L1:
  sw a4, 0(gp)
  lw s3, 252(gp)
  or a5, a1, t0
  beq s2, t1, L2
L2:
  rem t0, a2, a0
  ori a5, a0, -472
  sll s2, a1, a4
  srai s3, a3, 13
  bgeu t2, a0, L3
  addi t1, t2, 30
L3:
  sw a2, 28(gp)
  rem t0, s2, s4
  bge t2, a5, L4
  addi a3, t2, -1
  addi t1, a3, 43
  addi s4, s4, 18
L4:
  bltu t2, t2, L5
  addi a5, a4, -14
  addi a0, t0, 29
L5:
  and a1, t2, a5
  lb a5, 45(gp)
  ecall
  mulh a4, t0, a3
  mulhu t2, a1, a0
  andi s4, s4, -146
  sra s2, s4, s3
  j L6
  addi s4, t1, 1
L6:
  srli t0, s4, 4
  bne a2, a3, L7
L7:
  sra a2, t2, t1
  andi a0, t0, 687
  sltiu a0, t1, -309
  sb a3, 208(gp)
  sub t2, a4, a1
  rem t0, a2, a5
  xor a4, a2, a3
  srl a2, a2, a0
  sw a3, 148(gp)
  lw t0, 48(gp)
  slt a2, s3, t1
  ori a0, t0, -1185
  slt a0, a0, a4
  sltu s2, a3, s4
  sll t0, a1, a0
  .2byte 0x0000
  srai s4, t0, 21
  sw t0, 4(gp)
  sltiu t1, a1, -917
  blt a1, a1, L8
  addi t1, t1, -29
  addi a4, s3, -7
L8:
  add t0, a3, s3
  sltu a2, t0, t0
  srli s2, a0, 15
  xor t2, a4, a2
  xor a2, t1, a1
  csrrw s4, mscratch, s4
  sw a4, 84(gp)
  sltiu t2, t2, -1963
  csrrw a3, mscratch, t1
  sub t0, s3, t2
  andi t0, s3, 2045
  sw a4, 4(s9)
  or s2, a3, a0
  bne a3, a0, L9
L9:
  mulh t2, a2, a0
  blt a3, t0, L10
  addi s2, a0, 7
L10:
  bltu s4, s2, L11
L11:
  add t2, t0, t1
  ecall
  ori s2, a4, 1336
  srl a1, a1, t2
  or a1, a5, t1
  slt t1, a0, a5
  sltiu a0, a0, -1490
  lw s4, 28(s9)
  srl a1, a2, s4
  j L12
  addi s4, a1, 1
L12:
  lbu a1, 213(gp)
  slt s4, a4, t2
  bge t1, t1, L13
  addi a3, t1, -18
  addi t2, a2, -51
  addi t1, a3, -25
L13:
  .2byte 0x0000
  sw a4, 112(gp)
  lw s3, 56(gp)
  mul a5, a1, s2
  andi a2, s3, 1788
  bgeu a0, a3, L14
  addi a4, s2, 47
  addi t1, a2, 21
  addi a2, a4, -49
L14:
  div a3, s2, a4
  addi a0, t1, 1658
  sltu t0, a5, a2
  add a5, a0, a4
  blt a1, t0, L15
L15:
  and a5, a4, a2
  csrr a0, 0x5c0
  slli s3, s3, 29
  bne s3, a3, L16
  addi s2, a0, -46
  addi a0, a3, -36
  addi s3, t2, 48
L16:
  sh a4, 140(gp)
  sw a1, 176(gp)
  lw t2, 28(gp)
  remu s2, a2, a5
  sb a4, 237(gp)
  add a3, s4, t0
  add a2, t2, s4
  c.ebreak
  sub t1, a2, t2
  div t0, a1, a3
  j L17
  addi a3, s2, 1
L17:
  sw a3, 176(gp)
  srl s4, s3, a1
  sltu s4, a5, a2
  ecall
  slt a3, a2, t1
  mulh t1, a4, t2
  sll t0, a0, a4
  sll a2, t2, s4
  c.ebreak
  and a5, a4, t2
  and a3, a5, s2
  blt s2, a1, L18
L18:
  lbu s4, 73(gp)
  xor t2, a5, a4
  sh t2, 68(gp)
  ori a2, a0, -1310
  srai t2, t0, 4
  sra a5, a4, t2
  andi a3, t0, -968
  ecall
  addi s2, t1, -604
  sltu a2, t2, t1
  srai s3, s4, 1
  blt s2, a2, L19
  addi a4, a4, 33
  addi s4, s4, -25
  addi s2, a0, 3
L19:
  and a4, t0, s4
  or s4, s2, t2
  sll t0, s2, t1
  srl t1, a1, s3
  slli a1, s4, 14
  slli a0, t2, 30
  xori a4, t1, 1304
  bltu s3, t2, L20
  addi a0, t2, 25
  addi a5, a1, -19
L20:
  srli s2, a5, 18
  add s2, a1, a4
  bgeu s2, a0, L21
  addi t0, a1, 22
  addi a2, t0, 23
L21:
  j L22
  addi s3, s2, 1
L22:
  and a4, s2, a4
  or s4, a0, t0
  sra a3, t1, t1
  slli t2, a1, 28
  sll a0, a3, a4
  slli t1, a2, 23
  .word 0xffffffff
  and a5, s4, s3
  sw a4, 124(gp)
  lw t2, 204(gp)
  xori t1, a5, -465
  lw s3, 36(s9)
  slti a4, t0, 1056
  ebreak
  sltiu a0, a3, -1545
  bgeu a2, a2, L23
  addi a3, s4, 61
  addi a3, a2, 62
  addi a1, t2, -7
L23:
  mul a2, s4, t2
  add t1, a1, t2
  srl t0, t1, a1
  j L24
  addi s3, a0, 1
L24:
  sra s3, a1, t0
  .word 0xffffffff
  srli t0, a2, 26
  bge s2, s4, L25
  addi a0, s4, 29
L25:
  or a4, t1, s4
  slli s3, s3, 12
  slli t1, a5, 19
  slti s2, s4, 406
  sw a2, 92(gp)
  lw s2, 88(gp)
  j L26
  addi a2, a2, 1
L26:
  andi s2, a3, -1802
  sw a4, 100(gp)
  lw t2, 248(gp)
  csrrw a0, mscratch, s2
  remu t1, s2, s3
  divu s4, s3, s3
  slli s3, a2, 10
  add a4, s2, a1
  ebreak
  and a2, s4, a0
  or a3, s4, a1
  j L27
  addi a3, a2, 1
L27:
  blt a5, a3, L28
  addi s2, a3, -35
L28:
  j L29
  addi s2, a0, 1
L29:
  sw t0, 152(gp)
  lw a3, 240(gp)
  sll a1, a5, a3
  sw a3, 116(gp)
  lw a4, 36(gp)
  xor a0, t2, s4
  sub a3, t1, s4
  lhu t0, 252(gp)
  mul s3, s4, a5
  sltu a0, t2, s4
  c.ebreak
  addi a5, t1, 1068
  sw s3, 44(gp)
  csrr a3, minstret
  slti t0, a0, -1328
  srli a5, a5, 6
  lbu t0, 139(gp)
  sw a4, 196(gp)
  slti s4, t1, 1278
  lw s3, 36(s9)
  or s3, s4, s2
  xor a0, a2, t0
  lh s3, 20(gp)
  srli t2, a2, 0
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

