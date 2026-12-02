  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1798031865
  li a1, 426906722
  li a2, 535364475
  li a3, 1039960513
  li a4, -1672437201
  li a5, 777523712
  li t0, 422977987
  li t1, -1279579979
  li t2, 436967988
  li s2, -2141389376
  li s3, -59399570
  li s4, -3717685
  li s9, 0x40000000
  li s10, 0x1ffffc
  xori t0, t1, 841
  sll t0, t2, a3
  srl a4, a0, t2
  and s3, a2, t1
  lhu t2, 128(gp)
  xor a5, a1, s4
  mulh a3, a0, a5
  sb s4, 200(gp)
  slti t0, t0, 781
  c.ebreak
  slt a4, a0, a4
  rem a5, a1, a5
  ebreak
  sra a3, a1, t1
  lbu a5, 28(gp)
  sltu a2, t0, a5
  rem a3, a0, a3
  sltu s3, s4, t2
  andi a4, t1, 522
  sltiu a1, a3, -1272
  sltu s2, a4, t1
  sw a3, 56(gp)
  lw t0, 76(gp)
  srl t1, a4, a0
  and a1, a4, a1
  sltiu a3, a3, 1882
  sub a1, t1, a2
  sub t1, a0, a4
  lw a5, 1(s9)
  srl a3, a2, s4
  remu s4, a2, a2
  sw a0, 96(gp)
  lw a3, 96(gp)
  add a0, s3, s2
  sltu s4, a0, t1
  or a1, a1, a4
  slli s4, a1, 15
  xor t0, s2, a0
  bne a2, s3, L1
  addi a1, s2, 29
L1:
  or s2, t1, a4
  mulh a1, a3, a4
  xor a1, s4, t1
  ebreak
  sw s3, 0(s9)
  sub a2, a4, t0
  xor s4, t2, s3
  lh s3, 28(gp)
  xori t2, a4, 1374
  slti a4, s3, -1269
  sub t1, s3, a0
  slti a5, a4, 1287
  sltu t1, a1, a3
  lw a3, 0(s9)
  ecall
  srli a3, a4, 1
  srai a0, a0, 6
  or s3, a1, a4
  sw t1, 144(gp)
  lw a5, 28(gp)
  andi t1, s3, 766
  sltu a5, a1, a5
  bgeu a1, t0, L2
  addi a1, a3, 50
L2:
  and a5, a5, a2
  slt a4, s4, a3
  srl a3, a0, a3
  srli a4, s3, 28
  srl a0, s3, a0
  sll a5, a2, a1
  bge s4, s2, L3
  addi a0, a5, -59
  addi a3, a3, -36
  addi a0, a2, -43
L3:
  c.ebreak
  j L4
  addi a2, s4, 1
L4:
  slti s4, a5, 461
  lb a0, 240(gp)
  sw t2, 132(gp)
  lw s2, 152(gp)
  blt s4, s2, L5
  addi s2, t0, 31
L5:
  sw s4, 48(gp)
  sra s2, a5, a5
  srl a1, a3, s3
  and a2, s4, a1
  sw a1, 112(gp)
  lw a4, 16(gp)
  xor a0, s3, t0
  andi a1, a4, -2012
  or s3, s2, a2
  sub s3, a0, s2
  sll a3, s2, a2
  sltu a3, s4, a2
  ebreak
  sw t1, 0(s9)
  srl s3, a5, a4
  ebreak
  sw t2, 0(s9)
  and t2, a5, t0
  div s2, a1, a0
  lw a1, 16(s9)
  sb s3, 231(gp)
  and a2, t0, a3
  sltu s3, a5, t2
  blt a5, a1, L6
  addi t0, a0, -17
L6:
  sw a4, 236(gp)
  sw s4, 8(s9)
  sltu t1, a4, a2
  bne a3, a3, L7
  addi s4, s2, -10
  addi a5, a2, -5
L7:
  lw s2, 1(s9)
  add a1, t0, a3
  sub t2, s4, t1
  bge t0, a1, L8
L8:
  beq t0, s3, L9
  addi t0, s3, 14
  addi s3, a1, 15
  addi s3, a4, -14
L9:
  addi t2, a1, -1883
  sw s2, 132(gp)
  lw a0, 240(gp)
  sra t2, a5, a0
  csrr a2, 0x5c0
  remu a4, a3, t2
  .word 0xffffffff
  lw a2, 2(s10)
  csrrw a5, mscratch, s4
  .2byte 0x0000
  sll a0, a0, s2
  xori a3, a1, 452
  sltiu t1, s3, -395
  sltu a3, a1, a5
  or s4, a3, s3
  mulhsu t0, t2, t2
  lh a5, 12(gp)
  add a3, t1, s2
  j L10
  addi a0, s3, 1
L10:
  lh s2, 3(s10)
  lw a2, 0(s9)
  ecall
  blt t2, a4, L11
  addi a3, s2, -31
  addi a0, s4, -62
  addi a3, t2, -25
L11:
  xor s3, t2, t0
  sub s2, a4, t2
  j L12
  addi a2, t1, 1
L12:
  .word 0xffffffff
  lw a4, 2(s10)
  or s3, a0, a2
  sw s3, 208(gp)
  add a0, s2, t1
  and a0, s4, t2
  bge a5, s3, L13
  addi a0, t0, 43
  addi a4, a2, 48
L13:
  mulh a3, s4, s4
  xor a4, t1, s4
  srl s2, t0, t1
  j L14
  addi t2, s3, 1
L14:
  srai s4, a3, 31
  sw a4, 80(gp)
  lw a1, 244(gp)
  sltu t1, a3, a4
  slt t1, a5, t0
  or a4, s2, a0
  sltiu a0, a5, -1399
  sw t2, 12(gp)
  sra t2, t0, s4
  blt a5, s2, L15
  addi a0, a3, 24
  addi a3, a4, -17
L15:
  andi t2, a2, 1603
  ori t1, a0, 774
  add t1, s3, s3
  slt a2, t1, s2
  bne s3, t1, L16
  addi t0, t2, 60
L16:
  srl s4, s2, a2
  lh a0, 230(gp)
  sw s2, 3(s10)
  sll s2, s4, s2
  csrr a5, 0x5c0
  ori t1, t0, 896
  lh s2, 3(s9)
  sw a3, 204(gp)
  lw a1, 16(gp)
  bne a5, a0, L17
  addi t0, t1, -4
  addi a1, a2, -59
L17:
  sll a0, a2, t0
  lh a2, 156(gp)
  sll s2, a4, t1
  lw t1, 56(s9)
  divu s2, a2, t2
  remu a0, a3, t1
  sra s3, s4, t2
  divu t2, s3, a0
  sltu t2, a1, a1
  divu a4, t0, a2
  or a5, t0, a5
  sltu a1, s4, t1
  sra s3, a2, a1
  sltu a4, s2, t0
  sw a3, 208(gp)
  addi a2, a2, 837
  mulh a1, a5, a1
  lw a3, 2(s10)
  lbu a1, 245(gp)
  sll a1, t2, s2
  ori a4, s4, 248
  or t2, a4, a1
  slti a0, t1, -1261
  lhu t1, 200(gp)
  sub s3, a4, a4
  xor s2, a5, t1
  j L18
  addi t0, s4, 1
L18:
  sw a0, 176(gp)
  lw t2, 200(gp)
  srli a4, a3, 10
  lw a1, 0(s9)
  ecall
  sh a3, 154(gp)
  sw a5, 228(gp)
  lw a3, 80(gp)
  sll a3, a5, s3
  sub a0, a0, a5
  sw s2, 12(s9)
  blt s4, a5, L19
L19:
  lb a2, 51(gp)
  srli s3, t0, 4
  ebreak
  xor a0, t0, a0
  lw s2, 2(s10)
  sb a3, 204(gp)
  slt t0, a1, a5
  xor a5, a2, t1
  add a2, s4, a0
  sw a0, 112(gp)
  lw t0, 168(gp)
  lb a3, 80(gp)
  slti a4, s4, -1156
  sw t0, 184(gp)
  lw t1, 188(gp)
  sll a5, a4, s2
  bgeu t0, t0, L20
  addi s2, a3, 0
  addi t1, a4, 37
  addi a4, t2, -25
L20:
  blt a3, s2, L21
L21:
  slt a5, t0, s4
  xor a0, t2, t1
  srl t2, s4, t2
  or s2, s3, t1
  remu s4, s4, a4
  mulh a2, t1, a3
  sltu t0, a3, s2
  slt t0, a3, a1
  xori t0, t2, 1574
  sub t1, a4, s3
  remu a3, t2, a3
  sltu s4, t0, a3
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

