  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1946016632
  li a1, -344352398
  li a2, 701399604
  li a3, -532975491
  li a4, -1439864324
  li a5, 840048801
  li t0, -182268807
  li t1, -2144835754
  li t2, -1823728180
  li s2, -657838907
  li s3, -1572264950
  li s4, 766357074
  li s9, 0x40000000
  li s10, 0x1ffffc
  c.ebreak
  or a5, a1, t0
  bltu a5, t0, L1
  addi a0, t2, 11
  addi s3, s3, -47
L1:
  xori a1, t2, 1608
  .word 0xffffffff
  srli a4, s3, 10
  xor a4, s4, t2
  add s4, a3, a0
  add t1, s2, s3
  add a0, s4, s3
  bne a5, t1, L2
  addi t0, a0, -31
L2:
  sw a0, 16(gp)
  andi t1, t0, -1342
  or a4, s2, a1
  sltu a0, t1, a3
  divu t0, a5, a0
  lbu a1, 124(gp)
  sltu a3, s2, a3
  remu s3, t0, t2
  srl s3, a4, a0
  bltu t0, a3, L3
  addi t1, t0, 47
L3:
  lw t2, 0(s9)
  ecall
  ebreak
  sltu a1, a2, s4
  xor a4, a2, a2
  sltu a5, t2, a0
  and a0, s3, s3
  bge t2, t1, L4
L4:
  sw t1, 172(gp)
  lw a5, 0(gp)
  ori t1, t2, 1785
  srl s4, t2, s4
  ori t2, a2, 311
  xor a1, t1, a1
  slti t0, s3, -468
  andi a4, a3, 1969
  andi t0, a1, -780
  andi a0, a2, 674
  and a0, t1, s2
  srai a5, a3, 7
  addi t1, t2, 365
  sltiu a2, a3, 570
  csrr a3, 0x5c0
  bgeu t0, s4, L5
  addi s4, a5, 41
  addi s3, t0, -57
  addi s3, s3, -31
L5:
  j L6
  addi a1, a1, 1
L6:
  sw a1, 3(s10)
  lh a4, 3(s9)
  srai a3, s3, 25
  lw t0, 8(s9)
  divu a0, a2, a0
  add t2, t1, t1
  bge t1, t0, L7
  addi t2, a1, 56
L7:
  sub a0, t0, a3
  .2byte 0x0000
  addi t0, a1, -333
  xor a3, t0, a2
  lh s2, 3(s9)
  bne s2, a5, L8
  addi a4, a0, -11
  addi t1, t0, 17
L8:
  j L9
  addi a4, a2, 1
L9:
  sw t2, 96(gp)
  and t2, a0, a1
  or a4, a3, a5
  sltiu t0, s3, 133
  sltiu s4, t1, -1600
  sw t0, 60(gp)
  mulh s2, t0, s4
  bge a3, a4, L10
  addi a1, a5, 11
  addi a4, a2, 50
  addi s2, a4, -28
L10:
  add t1, s3, t1
  lw a0, 8(s9)
  sw a3, 108(gp)
  sw s4, 112(gp)
  sltiu a5, a5, -1846
  bgeu t2, a5, L11
L11:
  add t0, a5, t1
  or t2, a4, a4
  andi a5, a5, -1878
  or a2, s2, a2
  divu s2, s4, a5
  sll t1, a1, s4
  csrr s4, minstret
  sltu s2, a4, t1
  srl t1, a1, a4
  mulhsu s4, s4, t2
  sub s3, a5, a0
  csrrw s4, mscratch, s3
  sll a0, s3, s3
  sltu a3, t1, a1
  slt a4, a2, s4
  srl a4, s4, a5
  bne s2, t0, L12
  addi a3, t0, 44
  addi a0, a5, -39
  addi a2, t1, 54
L12:
  bgeu a1, s2, L13
L13:
  sw t0, 168(gp)
  sra a1, s3, t2
  srl s2, a2, s3
  ebreak
  ori a5, a0, -1534
  add a1, a4, s4
  addi a3, a2, -1279
  or s3, s4, a0
  mulhu a3, a4, s4
  sub t2, a3, s4
  sw t2, 252(gp)
  lw a0, 72(gp)
  addi a4, s2, 511
  slt a1, t1, a1
  slli a0, a0, 16
  j L14
  addi a5, a1, 1
L14:
  bne s2, t1, L15
L15:
  slti s4, a3, -1912
  divu s2, t1, s2
  sll t0, t1, a1
  sll s3, t0, t0
  xori t0, a4, 1814
  sw t1, 24(s9)
  srl s2, a3, a1
  or a2, s3, a4
  lb a3, 216(gp)
  lb t0, 189(gp)
  sw t0, 128(gp)
  lw s3, 32(gp)
  sb a5, 27(gp)
  slti t2, a1, 1086
  sll s3, t0, t1
  or t1, a3, a3
  sub a5, a4, a3
  sb s2, 189(gp)
  srl a5, t1, a5
  bge a2, a4, L16
L16:
  sw a0, 156(gp)
  div a0, a5, a1
  srli a0, t0, 30
  or a2, a5, a3
  xori t0, s2, 572
  srli a0, t1, 16
  ori a5, s2, -981
  mul s4, a1, s2
  lw s2, 0(s9)
  ecall
  .word 0xffffffff
  lw a4, 2(s10)
  xor a0, s2, s3
  sltu t2, a0, a3
  sub a0, t2, a0
  and t1, a5, a4
  xor t0, s2, a0
  j L17
  addi a2, t1, 1
L17:
  j L18
  addi s2, a2, 1
L18:
  sra t2, s3, a3
  bne s2, t2, L19
  addi t0, s3, -9
  addi s2, t2, -60
L19:
  sll a0, a5, s3
  csrr a3, 0x5c0
  lhu t2, 72(gp)
  sw s4, 128(gp)
  slt s3, a4, a1
  srli a3, a5, 11
  blt a5, a5, L20
  addi s4, a1, 12
  addi a1, a3, 52
L20:
  bne a3, a3, L21
  addi s4, t0, 57
  addi a0, t0, 63
  addi a0, s2, 8
L21:
  sltu a5, a5, s3
  xor s4, a2, s2
  csrr a4, minstret
  or s3, a3, a2
  slli a5, a1, 28
  sw a2, 0(s9)
  sw t0, 156(gp)
  bgeu s2, s2, L22
  addi t2, a5, 24
  addi s2, a1, 3
L22:
  addi a5, a4, -916
  slli s3, t0, 7
  sra a0, s4, a4
  slti s4, s3, -655
  blt a2, a3, L23
  addi a4, a5, -38
  addi s4, s2, 4
L23:
  lw s2, 1(s9)
  sra a2, a0, a2
  mul a5, a5, a3
  .word 0xffffffff
  addi t1, a4, -822
  slt s2, a4, a0
  slt a1, a1, a2
  sltiu a3, a4, -579
  add a3, a0, s3
  or s2, s3, a5
  sltu a0, a5, a1
  sltiu s4, s2, -199
  slt a3, t2, t0
  srl a5, t1, a5
  and s4, a3, t0
  bge a1, a2, L24
L24:
  .2byte 0x0000
  add a1, a4, a0
  sra a1, s4, a2
  mulhsu a3, a4, a5
  slli s4, a4, 13
  and s3, t0, a5
  lhu t1, 72(gp)
  sh a4, 32(gp)
  .2byte 0x0000
  andi s2, t1, 1618
  sll s4, s3, s4
  sw t1, 100(gp)
  srai s2, a3, 0
  and a1, a0, t1
  and a3, a1, t1
  slti t0, s4, -210
  srl a4, a1, s4
  bgeu a5, t0, L25
  addi a5, s3, -17
  addi t0, a2, -47
L25:
  lhu a0, 126(gp)
  bgeu a5, a4, L26
L26:
  slt s4, a0, a5
  andi a4, s4, -695
  or t1, a4, a3
  j L27
  addi a2, s2, 1
L27:
  mulhu a5, t2, a1
  ori s2, a1, -578
  sw a2, 56(gp)
  lw a5, 64(gp)
  xor s3, a5, s2
  sub a5, s2, a4
  xor a2, a1, a5
  xor a0, a1, t0
  lw s4, 60(s9)
  or a0, t0, a1
  sltiu t2, t2, 900
  mulh a0, s4, a0
  beq s2, s3, L28
  addi t0, a3, 10
  addi a2, a4, -9
  addi s3, s2, -6
L28:
  j L29
  addi a0, a0, 1
L29:
  addi a4, t1, -573
  and a4, s2, s4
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

