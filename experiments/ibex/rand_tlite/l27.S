  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1847788043
  li a1, 1233210976
  li a2, -1453378538
  li a3, 1172243825
  li a4, 1111684156
  li a5, 2073670544
  li t0, 1913914343
  li t1, -532992762
  li t2, 963446774
  li s2, 1002335777
  li s3, -644966971
  li s4, -676390893
  li s9, 0x40000000
  li s10, 0x1ffffc
  add t1, s2, a3
  .word 0xffffffff
  csrr t0, minstret
  .2byte 0x0000
  slli a1, t0, 22
  slli s2, s2, 17
  sb a3, 143(gp)
  xor t1, a5, t1
  and t2, s4, t2
  blt s4, a2, L1
  addi s3, a3, -26
L1:
  slli a4, a1, 17
  add s2, t1, a0
  sh a3, 242(gp)
  ecall
  ebreak
  addi t2, t1, -568
  .2byte 0x0000
  lb s3, 191(gp)
  xor s4, t2, s2
  j L2
  addi a5, t1, 1
L2:
  sra a2, t0, a3
  sub t1, a2, a5
  j L3
  addi a4, s2, 1
L3:
  mulhsu t1, a2, a2
  csrrw t2, mscratch, a0
  ori s4, t0, -435
  csrr a0, minstret
  slti s4, s2, 964
  xori t2, t2, 275
  andi t2, t0, 1441
  mulh a2, a4, t0
  sw a4, 28(gp)
  lw s2, 252(gp)
  andi a5, a2, -230
  and t1, a1, a0
  j L4
  addi s2, a0, 1
L4:
  rem t1, s4, t0
  srli a5, t1, 8
  slti t0, t0, -2011
  add t0, t2, a2
  sw s4, 140(gp)
  lw a1, 132(gp)
  sw t2, 40(gp)
  lw a2, 32(gp)
  sb a1, 162(gp)
  blt a3, a5, L5
L5:
  sll t2, a1, a0
  sltu a5, a5, a3
  slli a1, s2, 0
  slt a5, t1, s3
  sltiu t0, a5, 1660
  xor a4, a1, a4
  .word 0xffffffff
  or a1, t1, s3
  xori s4, a1, 1506
  or a2, t2, t2
  add t1, s2, a0
  j L6
  addi s3, s2, 1
L6:
  blt s2, a0, L7
  addi a5, t0, 16
  addi a3, s2, 15
  addi a0, t1, 26
L7:
  sll a2, a0, s3
  bne a3, a5, L8
  addi a5, s4, 41
  addi t2, t2, 58
  addi a2, s3, -17
L8:
  sw a4, 28(gp)
  lw a5, 104(gp)
  bne a1, a2, L9
  addi t2, a2, -33
  addi a5, a0, 17
L9:
  bne a4, s4, L10
L10:
  bgeu a4, a5, L11
  addi a3, s3, 13
L11:
  ori a3, a2, 756
  .word 0xffffffff
  sll a0, t0, s3
  andi a5, t2, 1276
  .word 0xffffffff
  csrr a4, minstret
  xor a5, s2, a5
  xori a0, a2, 1376
  sll a5, t0, t2
  slti t0, a1, 694
  slt s4, s3, s4
  sltu s4, a5, s3
  add t0, a1, a0
  bge t2, t0, L12
  addi a2, a5, -54
  addi a1, s3, -11
  addi a2, t0, 49
L12:
  xori a5, s3, 1532
  slli s4, s3, 30
  add a2, s4, a3
  xor a2, a3, s3
  sb a1, 215(gp)
  sltiu s3, a0, -914
  srl s4, s3, s3
  xori t1, a2, -873
  xori a1, s2, -654
  .word 0xffffffff
  csrr t0, minstret
  add a1, t1, a0
  slti s4, a2, 1354
  lb a1, 45(gp)
  add t0, a4, s2
  lb s4, 131(gp)
  or s3, s4, t2
  sltiu a2, s2, 1890
  and a3, a0, a4
  sb t0, 29(gp)
  sll a5, t0, a2
  sll s4, a2, a5
  slt t1, s2, a2
  srai a0, a5, 1
  csrr a5, 0x5c0
  j L13
  addi t0, t2, 1
L13:
  slt a2, t2, t0
  bltu a3, a1, L14
  addi t1, a3, -52
L14:
  addi s2, a2, -1317
  sll t0, a0, a2
  bgeu t2, s3, L15
  addi a2, a1, 24
  addi t2, t1, -12
  addi t1, s2, 21
L15:
  slt s2, s2, a4
  ori a0, s3, -1558
  xor t0, a5, t0
  srai a2, s2, 10
  sub a1, t1, a2
  c.ebreak
  srli a0, s2, 21
  xor a5, a0, a2
  bltu t1, a5, L16
  addi t2, t2, -13
L16:
  ecall
  xor a4, t1, a4
  xori a2, a3, -1001
  xori a2, s3, 152
  ecall
  xori s2, a4, 1425
  and a4, s4, a4
  srl a0, t0, s3
  srl a5, t2, a2
  csrrw a0, mscratch, t0
  sw a4, 60(gp)
  bge a1, a2, L17
L17:
  andi s2, t1, 2003
  j L18
  addi a2, t1, 1
L18:
  sra a1, s3, a3
  and a2, a4, s3
  sltu t0, t2, s3
  j L19
  addi a2, s3, 1
L19:
  sw a3, 28(gp)
  bltu a0, t0, L20
  addi s4, a3, -9
  addi t0, a2, -38
  addi t2, t2, -21
L20:
  slti a5, t0, 1774
  and a0, t2, t1
  lhu a1, 164(gp)
  sw t0, 192(gp)
  lw s4, 84(gp)
  sltu a0, t0, s4
  csrr a2, 0x5c0
  sh a3, 172(gp)
  mulhsu s3, a3, a1
  rem s3, a5, a0
  ecall
  sltu a1, s2, a4
  sw a2, 32(gp)
  lw s2, 184(gp)
  slt t1, a3, t2
  ori s3, a2, -1101
  or s4, t1, t0
  c.ebreak
  sll t1, s4, s2
  bltu t2, t1, L21
  addi a3, a4, 22
  addi a0, s3, -30
  addi a4, s3, -46
L21:
  bltu s3, a1, L22
  addi a0, t2, 52
  addi a4, a2, 43
  addi t1, t2, 61
L22:
  slti t0, s2, 892
  add s2, a1, a3
  srl s3, a2, t1
  lh t1, 2(gp)
  slti t0, a1, 288
  sb s3, 197(gp)
  slli a5, a2, 1
  sll a3, t1, a3
  slti t0, a3, -818
  sra s3, t2, t2
  mulhu a0, a3, a2
  xori a5, a0, -1407
  add a4, s4, a3
  sub s3, s3, s2
  lh a5, 94(gp)
  sll a5, a2, t2
  ori a0, a0, -1104
  add a4, a5, a2
  sw a4, 152(gp)
  lw a4, 252(gp)
  sltu t0, a4, a0
  srli a3, s4, 12
  rem s3, s3, a0
  andi a1, a5, 1206
  .word 0xffffffff
  beq t1, a2, L23
  addi a5, t0, -15
  addi a1, a0, -20
  addi t1, a1, 42
L23:
  or t1, s2, t0
  srli a2, a1, 11
  remu s3, s2, s4
  andi a0, s2, 1178
  sw a3, 32(gp)
  lw a3, 228(gp)
  xori t0, a4, 686
  beq s3, s3, L24
  addi t0, a5, -7
  addi s2, s3, 48
  addi a4, a5, 10
L24:
  sltu a0, a3, a1
  slt a2, t0, a1
  csrr s4, 0x5c0
  rem a0, s2, s2
  sltu a2, s4, t0
  srli t0, s3, 17
  or a4, t0, t1
  sw a4, 212(gp)
  lw s3, 64(gp)
  bge a5, a3, L25
L25:
  j L26
  addi a4, s3, 1
L26:
  slt s3, a1, s2
  xori s4, s2, -470
  sll t0, a3, s4
  sw a2, 52(gp)
  slti a2, s2, -1247
  sltu a4, a5, a4
  bgeu a5, t2, L27
  addi a5, t1, 37
  addi a3, a5, -46
L27:
  div t0, a3, a3
  or a4, t2, t0
  slt a4, a4, t1
  bne t2, t0, L28
  addi t1, t2, -19
  addi a1, t1, 56
  addi a2, a5, 54
L28:
  beq a4, a3, L29
  addi a3, a0, -32
  addi a1, a5, 44
  addi s4, a3, 54
L29:
  srli a0, t2, 7
  add t0, t0, t2
  j L30
  addi a4, t2, 1
L30:
  add t1, s4, s2
  sll a2, s2, t0
  mulhu a5, a4, a3
  or s3, a0, s4
  sll t2, a4, t1
  mulhsu t0, a0, a0
  or a3, t1, t2
  sw s2, 116(gp)
  lw a1, 244(gp)
  lb t2, 235(gp)
  and a2, a2, a1
  sra s2, t0, a4
  lhu t1, 126(gp)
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

