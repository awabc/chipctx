  .include "common_trap.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, -1271392182
  li a1, 2016191893
  li a2, -1661577365
  li a3, 350225594
  li a4, -1462687826
  li a5, -391959935
  li t0, -761253765
  li t1, 945262078
  li t2, 1523122773
  li s2, -1630404494
  li s3, 2124118263
  li s4, -1421363151
  li s9, 0x40000000
  li s10, 0x1ffffc
  andi s4, a2, -1464
  and a0, t0, t2
  .word 0xffffffff
  csrr a5, minstret
  lhu s2, 34(gp)
  blt a2, a2, L1
  addi s4, s3, -30
L1:
  mul a5, a5, t0
  sw s2, 172(gp)
  lw t0, 184(gp)
  sll t2, t1, t1
  andi s2, s2, 1595
  j L2
  addi a5, a2, 1
L2:
  sltiu a4, t0, 1854
  sltiu a2, t1, 1402
  lbu s3, 254(gp)
  remu a2, t0, a3
  .word 0xffffffff
  csrr a5, minstret
  mulhsu t1, t0, t2
  add t0, a4, a0
  ori s3, t0, -1303
  blt t1, a2, L3
  addi a2, a5, 10
L3:
  sra s2, a3, t1
  lh a4, 36(gp)
  sltiu s3, a2, -199
  sw s4, 200(gp)
  lw a3, 84(gp)
  slt t0, s2, a2
  bgeu s4, s3, L4
  addi a0, a5, -54
L4:
  sltu a4, a5, s4
  sh a0, 144(gp)
  add a1, a5, a4
  remu t1, t0, a2
  j L5
  addi a0, t1, 1
L5:
  sub t0, a0, a3
  sub a5, s2, a5
  slli s2, a5, 6
  srli t0, s3, 2
  andi s4, a4, 1310
  slti s4, s3, -1193
  add t2, s3, s4
  xori a5, s3, 827
  or a0, a2, t2
  .2byte 0x0000
  bltu a1, a4, L6
  addi t2, a3, 40
L6:
  bgeu t1, a0, L7
  addi s3, a5, 0
L7:
  sw t0, 144(gp)
  add t1, a3, s3
  xori s2, a2, 1037
  xori s4, a0, -49
  mulh s4, a1, t1
  ebreak
  andi a1, t2, 1029
  xor a0, a2, t0
  sb t1, 128(gp)
  sw a2, 12(gp)
  lw t2, 136(gp)
  bltu a5, a4, L8
  addi a3, a3, 59
  addi a3, s2, -58
L8:
  sub s3, a4, a2
  mulhu t2, a0, a4
  ecall
  andi s4, a4, 1742
  bgeu t2, s2, L9
  addi a2, a4, -8
  addi s2, a2, 38
L9:
  andi a0, a4, -359
  bltu s3, s2, L10
  addi a5, t0, -43
  addi t1, s3, 33
L10:
  mul a5, t2, t1
  srl a2, a5, t1
  ori a0, t1, 13
  or a4, a1, a4
  sltu s2, a5, s2
  sltu s4, t1, t1
  xor a3, s3, a2
  j L11
  addi t0, a0, 1
L11:
  sltiu a3, a4, 1473
  bne a0, a0, L12
  addi a0, s4, 58
  addi t1, a0, 58
L12:
  xor a4, s3, a5
  andi a0, t0, -1099
  mulh t2, a1, a4
  srl s2, a4, s3
  div a1, a1, a0
  andi t0, a4, 1810
  sw a0, 160(gp)
  remu a1, t1, t1
  lb a2, 182(gp)
  or s3, s3, a5
  addi a4, t1, 1207
  bne a4, s4, L13
  addi s3, t0, 0
L13:
  sw a2, 236(gp)
  lw a4, 212(gp)
  lbu t1, 14(gp)
  ebreak
  ori s3, t0, -1385
  sw a5, 20(gp)
  slt a1, s3, a2
  and a1, a1, a2
  srl t2, a5, a0
  sltiu a5, s2, 1907
  sw a5, 72(gp)
  or a2, s3, a0
  csrr t0, 0x5c0
  lb a3, 255(gp)
  sw a5, 236(gp)
  sltiu a5, s3, 1908
  lh t1, 174(gp)
  slt a1, s2, s3
  ecall
  add a5, s3, s2
  or s3, s4, s2
  lbu t2, 85(gp)
  or t0, a1, a3
  j L14
  addi t0, s2, 1
L14:
  j L15
  addi s2, a1, 1
L15:
  sub t0, a5, s3
  slt t0, s2, s3
  sb t2, 35(gp)
  and s3, t2, t0
  lb t0, 51(gp)
  .word 0xffffffff
  csrr a0, minstret
  sw a5, 188(gp)
  j L16
  addi a5, a4, 1
L16:
  sw a5, 204(gp)
  lw t0, 64(gp)
  blt s4, t0, L17
  addi s4, s2, -45
L17:
  beq s2, s2, L18
  addi a3, t1, -19
L18:
  beq a2, a5, L19
  addi t0, a0, 56
  addi t1, s4, -31
L19:
  sw a4, 108(gp)
  lw t1, 88(gp)
  sw a0, 252(gp)
  lw a4, 0(gp)
  slli t2, a3, 2
  add t2, t0, a3
  sltu t0, a2, t1
  csrr a0, minstret
  sll t2, t2, a4
  blt a3, s3, L20
  addi s4, a3, -44
  addi s2, s3, -60
L20:
  sltu a4, a1, t0
  andi s2, s3, -1617
  or a3, t0, a5
  add s3, t0, a4
  sw s4, 252(gp)
  lw a5, 248(gp)
  ori s3, s4, -1944
  sra a5, s4, a0
  srl a2, s2, s4
  add t1, a2, t1
  slt a0, s3, t2
  blt a3, a0, L21
L21:
  srl t1, a5, t0
  .2byte 0x0000
  mulh t2, a1, a3
  .word 0xffffffff
  csrr t2, minstret
  andi a5, a3, 1467
  ecall
  bge a1, a0, L22
  addi s2, t2, -24
  addi s2, a2, 15
  addi a3, s3, 36
L22:
  ecall
  slt s4, a5, a2
  srl t2, s4, a4
  lbu t2, 225(gp)
  sra s4, s4, a3
  blt t0, s2, L23
  addi a5, s3, 1
  addi t0, a2, 15
L23:
  bltu a0, s4, L24
  addi a5, a2, 51
  addi s4, a5, 58
L24:
  andi s4, s2, 678
  bltu a4, a2, L25
  addi a0, s3, 48
L25:
  srl a5, a2, a3
  sra t1, t0, a3
  ebreak
  and s2, a3, a5
  bne a1, t2, L26
  addi t2, t0, -33
L26:
  bge a4, s3, L27
  addi s2, a4, -54
  addi s4, s2, -9
  addi s4, s4, -57
L27:
  sll t0, a1, a2
  and s2, a1, s4
  srl t1, a4, t2
  sra s4, a2, s3
  sw a5, 60(gp)
  xor a0, t2, a1
  add s3, a4, a2
  xor a5, t0, s4
  andi s3, s3, -1190
  sw a5, 28(gp)
  ecall
  j L28
  addi a3, a5, 1
L28:
  sw s2, 144(gp)
  .word 0xffffffff
  ori a5, a2, -322
  xori a5, t2, 647
  blt t2, a0, L29
  addi a1, a3, -21
  addi a5, a5, -3
  addi t2, a5, -6
L29:
  sll a5, s4, t1
  mulhu t1, s3, a1
  bge s3, a3, L30
  addi s4, a2, 42
L30:
  bge a4, s2, L31
  addi s2, t1, -41
  addi t0, a0, 33
  addi a0, t0, 38
L31:
  and s3, a0, s2
  .word 0xffffffff
  div a4, a2, s4
  csrrw a4, mscratch, s4
  addi a1, a3, -1053
  divu t0, t0, a4
  sltu t0, t0, a3
  sw s3, 144(gp)
  lw a4, 192(gp)
  bge s2, a1, L32
  addi t1, s3, -50
  addi a5, a5, 17
  addi t2, t1, 26
L32:
  xor a0, t0, a1
  xori a4, t1, -1239
  andi s4, s2, 1480
  slti s4, a4, -571
  sltiu s4, a4, -112
  lbu a3, 102(gp)
  add a4, a0, s3
  xor t1, a1, a1
  sltiu a2, a1, -38
  sw a3, 116(gp)
  lw a2, 44(gp)
  slti s4, a5, -1980
  blt a2, a1, L33
  addi t1, a0, 16
  addi a4, a1, -21
L33:
  ebreak
  lb a4, 124(gp)
  mulhsu a0, s3, t2
  ori s2, t1, -1719
  sra a2, s2, s3
  mul a0, a3, s3
  sll a4, a5, s2
  srl s2, s4, t0
  or a4, t1, a5
  ori a2, a5, 467
  sll t2, a4, s3
  add a2, s4, a0
  lb s3, 165(gp)
  divu a3, t0, t1
  j L34
  addi a4, a1, 1
L34:
  sw s4, 244(gp)
  mulhu a2, t1, s3
  slti a3, a1, -860
  j L35
  addi a4, a2, 1
L35:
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

