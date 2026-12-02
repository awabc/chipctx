  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -531370264
  li a1, -1707890960
  li a2, -738789887
  li a3, -408189692
  li a4, -1023094827
  li a5, 296112885
  li t0, -1159348137
  li t1, 1073009754
  li t2, 1107839551
  li s2, 613633183
  li s3, -1638353511
  li s4, -626277531
  li s9, 0x40000000
  li s10, 0x1ffffc
  or s2, s4, s4
  remu a4, s4, a1
  sll s2, t0, s3
  j L1
  addi a1, a2, 1
L1:
  xor a2, a0, a4
  and a3, t1, t2
  lw a3, 2(s10)
  sw a5, 240(gp)
  sll s3, t2, a3
  mulhu a4, a5, s2
  add a2, a1, a4
  srai t1, a0, 5
  lb t2, 63(gp)
  csrr a1, 0x5c0
  sra a3, s3, a0
  divu a4, a2, s3
  addi a2, t1, -1574
  sb a1, 161(gp)
  add a1, a0, a0
  lw s3, 1(s9)
  srli t0, s4, 23
  add t0, s3, t1
  sb s3, 210(gp)
  xori a0, t2, -1613
  sra a1, t1, a3
  slli t2, t1, 14
  beq a5, a2, L2
  addi t0, a0, -49
  addi a0, s3, 8
L2:
  slli s4, t1, 24
  .2byte 0x0000
  slt a3, t0, t1
  sll a5, a4, t1
  srl s2, t1, a4
  sll s2, a3, t2
  sub s2, t2, a4
  sll s3, a3, a4
  andi t1, s4, 1677
  div a3, a4, t0
  srai a1, s3, 29
  sra a0, t2, a1
  xor s3, a4, t0
  srli a0, t0, 24
  mul t0, s2, a1
  ori t2, s4, -1241
  sltu a4, a0, t1
  csrrw a4, mscratch, a0
  and a4, a4, a1
  sra a2, a3, t0
  lw s2, 2(s10)
  lb t0, 153(gp)
  sub a3, a1, a1
  slli t2, t1, 18
  blt s2, a4, L3
  addi s2, a1, 6
L3:
  lw t2, 0(s9)
  ecall
  div a2, t2, s2
  and a1, a3, s2
  addi t2, a4, -38
  mulh s4, a0, a2
  slti a0, t1, 1987
  srl s2, t2, s3
  add a5, a4, a2
  bgeu s4, t0, L4
  addi a0, s2, 12
  addi t1, a4, -44
L4:
  csrr a0, minstret
  blt t2, a4, L5
L5:
  xori a3, a2, -802
  sltu a3, a5, t1
  sltu t1, a2, a5
  sub a2, a2, a1
  rem t0, s3, a5
  sw a0, 228(gp)
  lw t2, 192(gp)
  sh a2, 142(gp)
  lbu a1, 2(gp)
  sltu a4, s4, s3
  sltu s3, a0, t2
  lw t1, 1(s9)
  sltiu a2, s4, -1354
  srl a3, a1, s2
  j L6
  addi s2, t1, 1
L6:
  lb a0, 128(gp)
  sw a2, 108(gp)
  lw s2, 188(gp)
  xor a4, a5, a0
  mul a2, a3, s4
  div a0, s4, s2
  add s4, a1, a4
  .word 0xffffffff
  .word 0xffffffff
  srl s3, s4, s3
  sw t0, 156(gp)
  slt a1, t1, s2
  bge a2, a4, L7
  addi a2, a2, 49
L7:
  slti a2, t0, 175
  lh t1, 68(gp)
  slli a5, s2, 14
  and a3, t2, t1
  mul s3, a1, a1
  addi t2, a1, 1905
  sltu a4, a0, s4
  ori s4, s4, 1294
  sb t2, 84(gp)
  bgeu a3, a4, L8
  addi a3, a4, -8
L8:
  sub s2, s3, t2
  sb s4, 111(gp)
  and a1, s4, s4
  csrr t0, minstret
  bltu a3, a4, L9
  addi a2, a0, -50
  addi t2, t2, 0
L9:
  bgeu s4, a5, L10
  addi t2, a2, 63
L10:
  bgeu s2, t2, L11
  addi a2, a0, 63
  addi a1, t1, 19
L11:
  sw a3, 168(gp)
  slli a5, a3, 10
  addi a4, a0, 1719
  c.ebreak
  sw a0, 52(gp)
  sll t0, s3, a4
  lb s3, 228(gp)
  lbu s2, 187(gp)
  div a1, s4, s4
  xori s3, s3, 1500
  j L12
  addi a1, t1, 1
L12:
  sub t0, s3, s3
  j L13
  addi s2, a0, 1
L13:
  mul s4, a0, a4
  lbu a2, 121(gp)
  srl a1, t1, a3
  add a5, s3, a4
  sw a1, 208(gp)
  lw s3, 128(gp)
  sub a5, s4, a2
  sll s4, s4, a1
  sub a3, a2, t2
  andi s3, t1, -1072
  sra t0, a3, s4
  sw a3, 4(gp)
  lw a3, 248(gp)
  ori a3, a4, -699
  add a1, t1, a1
  slti a2, a1, 26
  srl s2, s2, a5
  addi a3, t1, 873
  sw s4, 20(s9)
  srl a4, t2, t1
  mulh a0, a1, s3
  rem a1, s2, a3
  sra s4, t0, a4
  sra a4, s2, s2
  ebreak
  andi s4, s3, 545
  sw a3, 100(gp)
  lw s3, 180(gp)
  srli a1, s3, 17
  sltu s2, t1, t0
  or a5, a3, a5
  srl a4, a4, t1
  slt a5, t2, a4
  lh s3, 60(gp)
  srai a2, a0, 3
  add a2, a4, t2
  slti s2, a0, -901
  srl a1, a4, s3
  slt s2, t2, a2
  add a2, s4, t1
  srli t0, a4, 7
  sub s3, s4, t2
  beq t1, s4, L14
  addi s3, t1, 59
  addi a2, s2, -63
  addi s3, a2, -21
L14:
  sltu t1, a3, a0
  or t0, a3, t2
  csrrw a5, mscratch, a2
  and a3, s2, a3
  sra a5, a4, a1
  csrr t0, minstret
  and a3, a3, a5
  sll a1, t2, a3
  bltu a0, a4, L15
  addi a5, s4, -30
L15:
  sltu a1, s2, s4
  andi s3, t0, -744
  srli a4, t0, 8
  slt a3, t0, a4
  sh t2, 62(gp)
  lh a4, 3(s10)
  sll s2, s4, a0
  mulhsu t0, s3, t2
  j L16
  addi s4, a3, 1
L16:
  sw t0, 116(gp)
  lw a1, 232(gp)
  lhu a0, 138(gp)
  sltiu a4, a2, -438
  sltu a0, t2, a1
  andi a0, a2, -747
  lb s3, 103(gp)
  sll s3, a4, t2
  j L17
  addi a2, s2, 1
L17:
  addi s4, a5, 405
  srai a5, a3, 12
  csrrw a1, mscratch, a3
  andi s3, a2, -1837
  .word 0xffffffff
  .word 0xffffffff
  lw a1, 2(s10)
  slti s3, a2, -706
  lhu s2, 148(gp)
  mulhu s2, t0, s2
  add t2, a0, a4
  sw s2, 0(gp)
  csrr a0, 0x5c0
  sw a5, 48(gp)
  lw a4, 196(gp)
  bltu a0, s2, L18
L18:
  csrr a0, minstret
  slt a3, a4, a0
  lw s2, 60(s9)
  ebreak
  sh s3, 72(gp)
  srl a0, a5, t2
  lbu a3, 50(gp)
  srai a3, a0, 6
  mulhu t2, a2, a1
  sltiu a5, t0, 1399
  sw a2, 132(gp)
  lw a2, 88(gp)
  slli s2, t1, 7
  sb t0, 83(gp)
  or t0, t0, a2
  add t2, a3, a2
  j L19
  addi a2, t1, 1
L19:
  sw s3, 200(gp)
  sltu a0, a3, s4
  srl a0, s4, s4
  sltu a3, a4, t0
  sll a0, a0, t0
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

