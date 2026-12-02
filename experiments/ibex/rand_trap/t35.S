  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1526645896
  li a1, 1166056051
  li a2, 150879677
  li a3, 1597225576
  li a4, -2069466319
  li a5, -120412494
  li t0, 460590672
  li t1, -1177844400
  li t2, -165290376
  li s2, -969972114
  li s3, -1689080890
  li s4, -1759109970
  li s9, 0x40000000
  li s10, 0x1ffffc
  andi s3, a5, -1964
  sltiu a5, t0, 1973
  lbu s2, 180(gp)
  slt s4, a2, a5
  lbu a1, 217(gp)
  slti a3, t1, 1261
  sltu a5, a5, a2
  sltu s4, a0, t2
  xor s3, a0, a3
  sll s3, s2, a4
  andi s2, a5, -47
  lh a3, 3(s10)
  xori a2, t0, -933
  lh a1, 150(gp)
  beq a3, a3, L1
  addi a0, s2, -32
  addi t1, a2, 15
L1:
  lb t2, 42(gp)
  .2byte 0x0000
  lbu s4, 39(gp)
  srl s4, t0, t0
  sltiu a4, a2, -625
  lbu a1, 19(gp)
  bge s3, t1, L2
L2:
  remu a0, s4, a1
  rem a1, t1, a4
  slt t0, t1, a4
  rem s2, a5, s4
  xori s2, a3, 1080
  .2byte 0x0000
  addi s3, t2, 815
  bne a5, a5, L3
L3:
  srli a5, s3, 22
  andi t1, s2, -475
  andi s3, s4, 1803
  bgeu s3, s2, L4
  addi s3, t1, 39
  addi s3, a5, -61
  addi a3, t0, 56
L4:
  add t0, a5, a3
  sw t2, 172(gp)
  lw t1, 132(gp)
  addi t2, s2, 1508
  xori s2, a1, 1342
  bne t1, a3, L5
  addi s4, t0, 36
  addi s3, t1, 52
L5:
  sw a5, 124(gp)
  bgeu t2, a1, L6
  addi s3, a5, 27
L6:
  srl a4, t1, s2
  sra a5, s4, a2
  add a0, t1, a1
  slli a0, a1, 6
  and t2, t0, a1
  or a4, s4, a3
  add t1, t2, s2
  sra s3, t2, a5
  sub s4, a1, a3
  ebreak
  sw s2, 0(s9)
  bge t1, a5, L7
L7:
  lw t0, 2(s10)
  sub t1, a1, a2
  sltiu a5, t1, 591
  blt t0, a3, L8
  addi t0, a0, -16
L8:
  bge s4, a1, L9
  addi s3, a3, -20
  addi a0, t0, -45
L9:
  bgeu a4, a4, L10
  addi t1, t2, -59
  addi s3, a4, 34
  addi a1, s2, -47
L10:
  srl t2, a0, a3
  sw t1, 8(s9)
  slt a0, a2, t0
  j L11
  addi a3, s3, 1
L11:
  lhu s3, 242(gp)
  lw s4, 2(s10)
  .word 0xffffffff
  lw t1, 2(s10)
  sltu s4, s2, s3
  xori a0, a4, -1473
  sra t2, a1, s2
  bge a2, t1, L12
  addi s4, a0, 37
L12:
  slli t2, a2, 15
  sltiu a3, t2, 541
  sw s2, 236(gp)
  sh s2, 36(gp)
  csrrw a4, mscratch, s4
  sw a0, 236(gp)
  lw a2, 76(gp)
  lb s4, 40(gp)
  andi a1, s4, 241
  addi s2, a1, 1290
  lbu s3, 109(gp)
  and s2, a4, s3
  lbu a4, 58(gp)
  and t1, t2, s4
  srl a4, t0, a4
  ori a3, a1, 1561
  lw t2, 0(s9)
  ecall
  sll s4, a0, a2
  sw a0, 92(gp)
  sltu s2, a5, s2
  bne a0, t0, L13
L13:
  ebreak
  sw a5, 0(s9)
  add a1, s3, t0
  lh a3, 192(gp)
  srl s2, s3, a3
  csrr a5, 0x5c0
  and a2, s4, t1
  j L14
  addi a5, s2, 1
L14:
  or t2, t2, t1
  slt a3, a2, a5
  csrr a3, minstret
  and t2, s4, a0
  lbu a1, 239(gp)
  and s2, t2, t0
  lhu s4, 222(gp)
  addi t0, t0, 688
  srl s2, t2, s2
  sh a3, 3(s10)
  sub s2, a2, a5
  sll a4, a0, t2
  slti s2, s2, -911
  lh s4, 148(gp)
  andi a1, s2, -786
  sub s3, a4, a4
  sw a2, 56(gp)
  slt a4, s2, s3
  j L15
  addi t2, a0, 1
L15:
  xor t1, s4, a0
  ebreak
  sw a5, 0(s9)
  or t0, s3, s2
  sub a4, a5, a2
  j L16
  addi t2, s2, 1
L16:
  slt s4, a4, t2
  sub t0, a5, a0
  j L17
  addi t1, a5, 1
L17:
  srl a3, a4, a2
  or s3, t1, t2
  blt s2, a1, L18
  addi a2, t0, -26
L18:
  sra s4, s3, a5
  sra a2, a4, t1
  sub s2, t2, s3
  and s2, a1, a3
  slti a3, t0, -1934
  bgeu a4, t1, L19
  addi s4, a5, -15
  addi a5, a3, 52
L19:
  srli a1, s3, 24
  j L20
  addi a3, a2, 1
L20:
  ecall
  bne s3, a0, L21
L21:
  blt s4, a5, L22
  addi a4, a0, -15
L22:
  sll s3, t2, a2
  sh s4, 140(gp)
  sub a5, a1, a1
  slt s4, t2, a5
  srl t1, t1, a2
  bltu s4, t0, L23
L23:
  lw a4, 2(s10)
  mulh a1, a5, t1
  sw a1, 104(gp)
  lw t1, 88(gp)
  bgeu a0, a1, L24
  addi t1, a1, 15
  addi a5, a3, -30
L24:
  csrrw s3, mscratch, t1
  lb s4, 136(gp)
  bgeu s2, a5, L25
L25:
  lh a1, 136(gp)
  .2byte 0x0000
  bltu a5, a1, L26
  addi a5, a3, 57
  addi a4, a2, 35
  addi s4, s3, 12
L26:
  slt s2, a4, s3
  bge s2, a2, L27
L27:
  ebreak
  sw a3, 0(s9)
  lbu a2, 81(gp)
  sw s3, 3(s10)
  lh s3, 3(s9)
  sltiu a4, s2, -216
  j L28
  addi s4, t0, 1
L28:
  sra a4, a2, a5
  beq a1, a0, L29
  addi s4, a3, -61
  addi t1, a4, -11
  addi a3, a2, -14
L29:
  div a4, t0, a5
  divu s4, a2, s2
  slt t1, a5, a4
  add t1, a0, t0
  j L30
  addi a4, s2, 1
L30:
  add t1, a1, a3
  bgeu a5, a5, L31
  addi s3, a1, 4
  addi a1, a5, -27
  addi t2, a4, 51
L31:
  srli a5, t1, 0
  sub a4, a2, s4
  j L32
  addi s4, a4, 1
L32:
  lhu t1, 144(gp)
  sw a1, 116(gp)
  lw t1, 88(gp)
  srl s3, s2, a0
  sra t1, t2, t2
  sltu s2, s2, t2
  sltu s4, s2, a3
  or t2, a0, a0
  sra a1, a2, a0
  and a3, t1, a2
  srl t2, a1, a3
  beq t0, a3, L33
  addi s3, s3, 56
  addi t2, s4, 39
  addi a4, a4, -10
L33:
  bgeu s4, s2, L34
  addi s2, a2, -48
L34:
  or t2, s3, a4
  srl a4, a5, s2
  andi t2, s2, 1182
  sh a5, 3(s10)
  .word 0xffffffff
  or s3, t0, a0
  sh s3, 68(gp)
  blt s2, s4, L35
L35:
  addi s2, t0, -475
  lhu a0, 106(gp)
  mulh a0, a5, a2
  csrr a5, minstret
  srl a3, s2, t2
  or s2, a3, a5
  add a4, t0, a5
  slt s2, a2, a5
  xor t0, t2, a2
  remu a5, t1, a1
  lh a0, 200(gp)
  mul a0, a0, t1
  slli s4, a5, 22
  slti t1, t1, -1038
  mulhsu t2, a5, a0
  slt a3, s2, a3
  sh s4, 36(gp)
  sltiu s2, t1, -190
  sw t1, 3(s10)
  sw s2, 200(gp)
  lw a1, 216(gp)
  sb a5, 187(gp)
  slti s4, a2, 1947
  sll a5, a4, a5
  and t0, s3, a3
  j L36
  addi s4, t1, 1
L36:
  bge s2, a4, L37
L37:
  xori t2, t0, 731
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

