  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -41327267
  li a1, 865072000
  li a2, -316606087
  li a3, 1964734793
  li a4, -1537332067
  li a5, 2128868252
  li t0, 1532440353
  li t1, -1600221489
  li t2, 524122940
  li s2, 945534024
  li s3, 1086964191
  li s4, -2018365757
  li s9, 0x40000000
  li s10, 0x1ffffc
  sw s4, 236(gp)
  or s2, t1, a5
  rem a0, s3, a2
  or a3, a5, s3
  sltu t1, s2, a4
  sll s4, s2, t2
  sb s2, 161(gp)
  sw a0, 172(gp)
  lw a1, 184(gp)
  sll a2, s3, s3
  beq t0, s4, L1
  addi t2, a5, -3
  addi a1, t1, 39
L1:
  xor a2, s4, a2
  srli s3, t1, 2
  mulhsu s2, t2, s3
  xor t2, a3, s3
  lb s2, 208(gp)
  bne s4, s2, L2
  addi s2, a5, -23
  addi s4, a1, 31
L2:
  sub t2, a2, t0
  slt a5, s3, t2
  sw s3, 124(gp)
  lw s3, 20(gp)
  j L3
  addi t2, s4, 1
L3:
  bgeu a3, s4, L4
L4:
  sll a4, s3, t1
  and s4, t2, s2
  sltu a2, a5, t1
  srai s3, a4, 26
  add t2, a3, a3
  addi a4, a3, 1717
  .word 0xffffffff
  csrr a1, minstret
  ecall
  ebreak
  rem a1, a2, a2
  bge t0, t2, L5
L5:
  ecall
  ebreak
  sw t1, 100(gp)
  slti t2, t1, -1146
  sll t1, a0, a5
  bgeu a3, t2, L6
  addi s3, a2, -6
L6:
  sw a3, 28(gp)
  xor s2, t0, a0
  sltu a3, a3, a2
  sw a1, 108(gp)
  lw a0, 136(gp)
  sw a2, 8(gp)
  or t1, a3, t1
  andi t0, a0, -180
  sub t0, a3, t0
  and s3, a2, a3
  sltiu a5, a1, 1905
  srl a1, t1, s4
  lb t0, 110(gp)
  .2byte 0x0000
  csrr s3, 0x5c0
  sw s3, 248(gp)
  lw a2, 48(gp)
  sltu a3, s3, a4
  .word 0xffffffff
  csrr t1, minstret
  addi s3, t1, 186
  bge a5, s3, L7
  addi a0, t0, 19
L7:
  sub a4, a1, s2
  srai s2, a4, 17
  srl t2, t2, s2
  lh a3, 48(gp)
  sll s4, a3, s3
  srli t1, a3, 8
  slt a3, a1, s4
  or s3, t0, a1
  slli s4, a0, 10
  or s3, a1, t2
  srai s4, s2, 8
  sub a1, a5, a4
  sll s2, t1, a0
  sll a1, a1, a0
  add s3, a0, a1
  csrr a4, 0x5c0
  j L8
  addi s2, a4, 1
L8:
  c.ebreak
  andi a3, s2, -342
  sub s2, t2, t2
  slti a5, s4, -1912
  andi s2, a4, -1112
  srl a5, s3, a3
  ecall
  ebreak
  slt a2, a0, s2
  sh s3, 118(gp)
  .2byte 0x0000
  or a3, a3, t0
  ori a4, a5, 1643
  and a2, t1, a1
  j L9
  addi s2, t1, 1
L9:
  xor s2, a1, t2
  ecall
  ebreak
  sb a0, 105(gp)
  sw s2, 228(gp)
  lw t2, 84(gp)
  sll a3, t2, s4
  addi a1, a4, 1607
  remu t0, t2, s2
  sltu a3, s4, s2
  bltu t0, a3, L10
  addi a1, a2, 26
L10:
  bge a2, a4, L11
  addi a2, a4, -19
  addi a2, a2, -62
L11:
  sw s2, 84(gp)
  lw t2, 28(gp)
  slli a4, a5, 27
  j L12
  addi t0, s2, 1
L12:
  xor a5, a2, a3
  and a2, a0, t2
  slt s2, a3, a3
  sub a0, s4, t2
  srai a1, s2, 13
  csrrw a5, mscratch, a1
  sra s4, a0, a4
  .word 0xffffffff
  sll s4, a5, a0
  sub a1, a3, a4
  csrr s4, minstret
  sltu a0, a1, t2
  sub t1, t1, s4
  lhu t1, 42(gp)
  j L13
  addi t2, s4, 1
L13:
  j L14
  addi a2, a1, 1
L14:
  c.ebreak
  sw a0, 172(gp)
  remu t1, a0, s3
  c.ebreak
  or t1, t0, a1
  addi s2, s2, 821
  ecall
  sltu s4, t2, t1
  slt s4, a5, a3
  bge t2, s3, L15
L15:
  mul s2, a1, a4
  addi s2, a0, -1378
  slt a2, a2, t1
  sw a0, 132(gp)
  lw s3, 80(gp)
  bne t2, a3, L16
  addi s3, a0, 25
  addi s4, s2, -6
L16:
  srl t0, s4, a2
  j L17
  addi s2, a4, 1
L17:
  or a3, a5, a4
  sltiu a0, a3, -1524
  sub t0, a4, s4
  srl a1, a0, a3
  sb a3, 225(gp)
  sw t0, 220(gp)
  beq a1, a2, L18
  addi a0, a2, 60
L18:
  sll a1, a0, a4
  j L19
  addi a0, a3, 1
L19:
  ecall
  ebreak
  slt a3, s2, t0
  mulhsu a2, s3, a0
  remu a5, a0, a0
  or a0, t0, t2
  addi s4, s2, 1976
  bgeu t2, t1, L20
  addi s2, s2, 54
  addi a2, s2, 23
L20:
  c.ebreak
  slt a2, a5, a5
  and a3, t1, t0
  xor a1, t1, a5
  slt a4, s3, t0
  beq a3, s4, L21
L21:
  bge t1, a3, L22
  addi s4, s2, 56
L22:
  andi a3, s4, 790
  sltu s4, t0, a4
  sw a2, 104(gp)
  lw s2, 0(gp)
  ecall
  ebreak
  slli a1, t2, 2
  andi a1, a2, -234
  .word 0xffffffff
  csrrw s2, mscratch, a4
  xori a3, a5, 1047
  bgeu t1, a3, L23
  addi s4, a2, 55
  addi t1, a5, -13
  addi a3, a5, -54
L23:
  srai s2, t1, 5
  add s3, a3, t0
  bgeu s2, a2, L24
  addi s2, s4, -10
  addi s3, t1, 3
  addi s2, a1, -5
L24:
  sw a2, 164(gp)
  lw a0, 200(gp)
  xori a3, a0, 330
  andi s2, a4, -583
  sub a4, s3, s4
  csrrw s4, mscratch, a5
  srl t1, a1, a0
  add s4, s2, a5
  lh t2, 164(gp)
  beq a1, s3, L25
L25:
  lhu a4, 170(gp)
  c.ebreak
  blt a0, a3, L26
  addi a1, a5, 59
  addi a4, s4, 10
L26:
  xori t2, t2, -653
  sub a3, a5, a0
  sra a1, s4, s4
  srl t1, s3, a3
  slti a4, t2, 1388
  and t0, s2, a4
  slt a4, a0, a4
  and s3, a1, a0
  sll s3, t1, a0
  bgeu s4, t2, L27
  addi s3, a4, 48
L27:
  slt t1, a0, a1
  sw a2, 164(gp)
  bltu s3, s3, L28
  addi s4, a1, 0
  addi a4, a3, 24
  addi t0, s4, 39
L28:
  j L29
  addi a2, a3, 1
L29:
  slli a3, s3, 2
  add s4, s2, a4
  slti s4, s4, -164
  .word 0xffffffff
  lbu a2, 220(gp)
  or s2, t2, a1
  div t2, t2, a5
  remu a4, t0, t1
  and t0, a5, t2
  xori a5, a5, -930
  bne a0, a5, L30
  addi a5, a1, -63
L30:
  sw t2, 168(gp)
  bne a2, t0, L31
L31:
  sw t2, 228(gp)
  lw s3, 220(gp)
  csrr t2, minstret
  and a1, s3, a0
  sw s3, 124(gp)
  lbu t1, 143(gp)
  mul a2, a3, t0
  srai a5, s4, 21
  or a0, t1, t1
  or s4, t1, t0
  sltu s3, t2, a3
  blt a0, a1, L32
  addi a5, t2, 6
L32:
  lb a0, 137(gp)
  sltu t2, t0, a4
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

