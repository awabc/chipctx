  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 444320335
  li a1, -729027563
  li a2, -1591795851
  li a3, 258684268
  li a4, 452576455
  li a5, 476704142
  li t0, 647324345
  li t1, -1527647664
  li t2, 1040662807
  li s2, 1475576164
  li s3, 1655325843
  li s4, -383785803
  li s9, 0x40000000
  li s10, 0x1ffffc
  slti s2, a1, -1258
  sll a0, a5, a5
  sltu t0, a2, t1
  sub a4, a1, t0
  ecall
  ebreak
  sra s3, a2, a1
  mulhsu s3, s3, s3
  blt a3, s3, L1
  addi a5, a2, -23
  addi t2, a3, -45
L1:
  slti a4, t0, 419
  srl a0, a3, a2
  lb t1, 70(gp)
  and a4, a5, a3
  srl s3, a0, t1
  j L2
  addi s3, s3, 1
L2:
  ori a5, a2, -1897
  ecall
  xor a3, t2, a4
  sll t2, a0, t0
  mul t2, a2, a3
  .2byte 0x0000
  mulhsu a3, s3, a1
  srl a4, a3, a0
  xori t1, a5, 1250
  rem s4, s2, t1
  bge a5, a4, L3
  addi a2, s4, 0
  addi a3, t1, -11
  addi s4, a0, -63
L3:
  ori s4, s2, -867
  lhu a4, 254(gp)
  slli a3, a3, 12
  sw t1, 196(gp)
  lw a4, 24(gp)
  srl s4, s3, a2
  csrrw a3, mscratch, t1
  ecall
  ecall
  ebreak
  addi a0, a2, -1604
  andi t1, a5, -1353
  csrrw s4, mscratch, a5
  bne a1, a5, L4
  addi a1, t2, -5
  addi t2, t0, -39
  addi a5, s4, -48
L4:
  sub a5, a1, a3
  xori t0, a1, 12
  or s3, a5, s2
  xor a3, s3, a3
  slti a5, t2, 609
  slt a5, a0, t0
  rem t1, t0, a3
  bgeu a5, s3, L5
  addi t2, s2, 13
L5:
  blt s3, a5, L6
L6:
  srl t2, t2, t0
  sw s2, 32(gp)
  blt a2, a4, L7
  addi a0, s4, -6
  addi a4, s2, 6
L7:
  sw s2, 120(gp)
  lw a4, 8(gp)
  bne a5, a3, L8
  addi t0, s2, 2
  addi a3, s3, -61
L8:
  slti t0, a3, 246
  mulhu t1, a4, a0
  xor a5, s4, s4
  csrr t1, 0x5c0
  sra a1, a3, t2
  srl a1, s2, t0
  bltu a1, t0, L9
L9:
  sltiu a0, s4, -922
  srli a2, a2, 10
  bne s4, a4, L10
  addi a3, t2, 34
  addi t1, a1, 47
  addi t0, t1, 43
L10:
  slt a4, s3, a5
  addi a3, a0, -788
  j L11
  addi a3, t0, 1
L11:
  sw s3, 140(gp)
  lw s2, 88(gp)
  sw a2, 236(gp)
  lw t1, 100(gp)
  sh t0, 94(gp)
  or a2, s3, t2
  .2byte 0x0000
  srl a4, s2, a4
  ori t2, s3, 720
  sltiu s4, s3, -1353
  srli s3, a0, 25
  slti s2, s4, 817
  ecall
  lh t1, 120(gp)
  bne a1, a0, L12
  addi t1, a3, -16
L12:
  j L13
  addi t2, a0, 1
L13:
  j L14
  addi a0, a1, 1
L14:
  ebreak
  c.ebreak
  sltiu t0, a2, 209
  sra a5, a1, s3
  sub a3, a4, a2
  bgeu a4, t0, L15
L15:
  sub t0, s3, a4
  slli s2, a0, 0
  add a4, a1, a1
  srl s4, s2, a5
  sw t0, 112(gp)
  lw s3, 8(gp)
  sub s4, a3, a4
  bge t0, a3, L16
L16:
  div s2, t0, s3
  sltiu a2, a5, -1312
  sltiu a5, s3, 1887
  sll s2, s2, a4
  sltiu s4, t2, -1329
  remu t1, s4, a3
  c.ebreak
  slti s4, t2, 804
  sll a2, s2, a3
  sw a5, 92(gp)
  srl s3, t1, s2
  addi t1, a5, 982
  ecall
  ebreak
  sll s2, t0, a5
  slt s2, s4, t0
  sll s3, t2, a1
  add a1, a5, a4
  sll s2, t2, t1
  addi t2, a0, -542
  xor a1, s3, a3
  csrrw s3, mscratch, s3
  bgeu s3, a4, L17
  addi s4, a5, 57
  addi t0, s4, 60
L17:
  slt t0, s3, t0
  j L18
  addi s4, s4, 1
L18:
  sll t0, s3, s4
  sub a5, a0, t2
  mulh s2, a2, a5
  divu a2, a4, s3
  sltu s4, a5, t0
  sltu a2, s4, s2
  add a2, t2, s4
  bgeu a2, t1, L19
  addi a2, a3, 6
  addi a2, a1, -46
L19:
  xor s2, a3, t2
  mulhu s4, t2, t2
  lh a3, 112(gp)
  blt s4, s2, L20
  addi a4, t1, -4
  addi a1, a1, -43
L20:
  sw t1, 252(gp)
  lw a0, 48(gp)
  sltu t2, a4, s3
  srl s4, a0, a4
  srl a1, a2, t0
  .2byte 0x0000
  srli a4, a0, 16
  slt a0, t2, s2
  .2byte 0x0000
  or a2, a0, a4
  sub t1, a4, a2
  srli a1, s3, 9
  slti t0, s4, -1335
  csrrw a1, mscratch, s3
  srl a0, t0, s4
  sll a5, t0, t0
  slli t1, t0, 7
  blt t2, s4, L21
  addi s4, a4, 46
L21:
  rem a3, a0, s4
  .word 0xffffffff
  csrr t1, minstret
  mulhu a4, a4, a3
  sw s4, 136(gp)
  lw a2, 80(gp)
  remu a0, a2, a3
  andi a0, a4, -22
  sub a0, a1, s2
  ori a3, a5, 450
  srl t1, a1, a1
  xor s3, a0, s2
  divu t2, a5, t1
  bge t2, a1, L22
  addi a0, a4, 27
  addi a1, t0, 8
  addi a3, t2, -46
L22:
  sw a4, 132(gp)
  lw a0, 148(gp)
  sw t1, 156(gp)
  lw s3, 196(gp)
  j L23
  addi s3, a4, 1
L23:
  sll a0, a5, s4
  sltu s3, a3, a4
  divu t2, t0, t1
  or a4, t2, s2
  .word 0xffffffff
  add a0, a3, a2
  bge a2, a4, L24
  addi a0, a5, 1
  addi s2, t1, -27
L24:
  srl a3, a2, a1
  and a2, t2, t2
  ori a0, t2, -999
  sltu a2, a4, s2
  bgeu t0, a1, L25
  addi t0, s2, -54
L25:
  lhu a2, 88(gp)
  lbu a5, 224(gp)
  sll t0, s2, s2
  xori a4, a4, 1868
  sltu a0, s3, t0
  beq a3, a2, L26
  addi a4, a5, -54
L26:
  sub t0, s2, a1
  lb t2, 194(gp)
  sw s3, 12(gp)
  addi a4, a0, 62
  sra t1, a1, a4
  sltu a2, s3, a4
  xori a3, a5, -961
  sh a5, 164(gp)
  divu a2, a2, a4
  xor s3, t1, s3
  slli s3, a1, 20
  xori a4, s2, -2034
  beq a4, s4, L27
  addi a1, s4, -31
L27:
  or a5, s4, a5
  mul a3, s2, a4
  rem a4, a1, a1
  sub s3, s4, s2
  and s3, a2, t0
  and s2, t0, t2
  slt s2, a5, a4
  sw s2, 48(gp)
  lw a4, 80(gp)
  j L28
  addi s3, a4, 1
L28:
  srai a4, a0, 31
  sw t2, 68(gp)
  lw a1, 112(gp)
  csrr t2, 0x5c0
  slt a3, a1, t2
  slti s2, s4, -1842
  slli a3, a2, 9
  j L29
  addi t1, a0, 1
L29:
  bgeu a3, a1, L30
L30:
  xor a0, a5, a1
  ori a4, t2, -948
  bgeu a0, s4, L31
  addi a5, s2, -54
  addi t1, a4, -7
L31:
  sw t2, 124(gp)
  csrr t1, minstret
  addi t1, a3, -528
  addi a0, t2, -189
  add a4, a0, a2
  addi s2, a1, 261
  j L32
  addi s2, s3, 1
L32:
  remu a0, s4, a0
  xori s4, t2, -1475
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

