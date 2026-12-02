  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 953809205
  li a1, -2070715832
  li a2, 214475000
  li a3, -1122375311
  li a4, 1639648066
  li a5, 1518481507
  li t0, -851905929
  li t1, 423144199
  li t2, -938568005
  li s2, -287389960
  li s3, -452075502
  li s4, -139819924
  sll s4, a0, t2
  xor s2, a3, s2
  sw t1, 140(gp)
  lw s3, 140(gp)
  lb a3, 18(gp)
  xor s4, s2, s4
  mul s2, a2, a2
  slt a2, t1, a1
  or s3, s2, a1
  andi s2, s2, -1632
  lbu a1, 121(gp)
  and a3, a1, s3
  bne a4, a5, L1
L1:
  sw a3, 80(gp)
  add a4, a5, a3
  srl a3, s2, t0
  mul a5, a3, a5
  sltu t0, t1, t1
  sra a5, s2, t2
  sltu t1, a3, a2
  and t1, a3, t1
  sltu s3, t1, t2
  sw a4, 196(gp)
  slti s2, s2, 1948
  bltu t1, a4, L2
L2:
  srai a5, a1, 9
  sw t2, 72(gp)
  slli a4, s4, 22
  div a5, a4, a2
  sw a4, 0(gp)
  lw a5, 112(gp)
  bgeu t0, a4, L3
  addi a1, a3, -21
  addi t0, a2, 60
L3:
  addi a4, a5, -619
  sub a1, a0, s3
  slti t1, s3, -1974
  j L4
  addi s2, t0, 1
L4:
  slti a2, t1, -57
  addi t2, a5, 988
  sra t2, a0, s2
  add a4, a2, a0
  j L5
  addi s3, s3, 1
L5:
  sltiu s3, t2, -1149
  bne t0, t0, L6
  addi a4, s2, -43
L6:
  lb a0, 155(gp)
  andi t0, s4, 449
  sw a4, 180(gp)
  or s2, a0, s3
  sltu s4, t1, s2
  xori s2, a1, 1820
  sra s4, t2, a1
  slti a2, s2, -1827
  mul t0, t2, a3
  sltiu a3, a3, 197
  sra t2, s4, a4
  slli a4, s4, 14
  j L7
  addi s4, a3, 1
L7:
  xori t2, t1, -1141
  slt a2, a0, t1
  addi a4, t1, -1381
  sub s4, s3, s3
  sub a0, t2, s3
  sh s4, 42(gp)
  sub t1, t0, a3
  or a0, a3, a0
  srl t2, t0, s4
  div a1, a1, a3
  xor s4, a0, t2
  sll s3, a2, s4
  mulh s3, s4, s4
  sub t1, s2, t1
  or s3, s3, t2
  srai s3, a4, 5
  srl t1, s4, t1
  srl t2, s3, a0
  addi a5, a4, -1206
  slt a5, a4, s2
  sw a2, 128(gp)
  sub a3, a2, a0
  sra a3, a5, a5
  xor a3, t2, s4
  sb t0, 26(gp)
  sll s3, a1, t2
  j L8
  addi t1, a3, 1
L8:
  slt a3, t0, s3
  div t1, a2, a2
  or t2, a4, t1
  srli t1, a5, 14
  ori a5, s3, -60
  srli t1, a5, 29
  xor s4, t1, t0
  slli t0, a5, 3
  add s2, a4, a4
  sra a5, t0, a0
  addi a5, a3, -702
  blt a4, a5, L9
  addi t2, a3, -31
  addi a4, s2, -25
  addi t0, t0, 60
L9:
  lh a3, 200(gp)
  and t1, a2, a4
  beq t1, t0, L10
  addi a1, s2, -46
L10:
  sw a4, 252(gp)
  lw s2, 212(gp)
  sw a3, 20(gp)
  xori a0, t2, -7
  add s4, s4, a4
  sw t1, 252(gp)
  lw s2, 156(gp)
  bne s4, s2, L11
  addi a4, a5, -23
  addi t1, t2, 35
L11:
  xor s2, a1, a0
  mul s2, a2, a5
  srl a3, s3, s3
  sw s2, 224(gp)
  lw s2, 136(gp)
  srli a0, a1, 27
  sub s2, t0, a2
  mul s2, a5, t0
  slli t2, s4, 5
  sltu t1, a5, a5
  mulh t1, s4, a4
  div t1, a1, t0
  lb a3, 198(gp)
  ori a1, s2, -854
  addi a4, s4, 124
  sub t1, s3, a3
  sra t0, s3, s4
  andi a1, s2, 1696
  mul t2, t2, t1
  xor t0, a0, s2
  lh a2, 224(gp)
  or a0, t1, t2
  add a0, a0, t2
  sb t1, 55(gp)
  sw s2, 144(gp)
  lw a0, 84(gp)
  sh s2, 40(gp)
  sub t2, t1, a0
  blt s2, a0, L12
  addi a4, s3, -29
  addi s3, a1, 62
  addi a4, s2, -45
L12:
  sub a5, a2, a0
  bgeu a2, t2, L13
  addi s2, a5, 25
  addi a0, s3, -15
  addi a5, a1, -49
L13:
  addi a0, a3, 1848
  xori a2, a0, 1740
  lb t2, 217(gp)
  sra a3, a4, a1
  j L14
  addi t2, t0, 1
L14:
  beq a0, s4, L15
  addi s2, t1, 29
L15:
  mulhu s3, t0, a5
  sltiu a3, a0, 933
  or t2, a2, a0
  j L16
  addi a1, a2, 1
L16:
  lhu a1, 16(gp)
  xori s4, a0, 1317
  ori a5, t0, -1887
  srl s2, s3, s2
  or a3, a2, a3
  sub a4, t1, t2
  add t0, t2, a5
  blt t1, a4, L17
  addi s2, a5, 3
L17:
  srl t1, t1, t0
  mulhsu a0, s2, a2
  slti s4, a2, 964
  sll a2, a1, s3
  add a5, a4, t0
  blt s2, a3, L18
L18:
  sh s4, 118(gp)
  bge s3, a3, L19
  addi t0, a1, 45
  addi a1, t0, 34
L19:
  addi a4, t1, 635
  mul t2, t2, a2
  slti a0, t1, -1452
  slti t2, a3, 840
  sw s2, 168(gp)
  sb a5, 143(gp)
  sw s2, 80(gp)
  lw a2, 228(gp)
  j L20
  addi t1, s4, 1
L20:
  and a3, a0, t1
  sw t0, 104(gp)
  addi s3, a4, -21
  sw t2, 180(gp)
  blt s3, s3, L21
L21:
  addi a1, a5, 1230
  j L22
  addi a2, a4, 1
L22:
  srl a0, s3, a5
  sra s4, t2, s2
  sll s4, a3, a4
  bgeu t0, a2, L23
  addi t1, a4, -63
  addi a5, t2, -41
L23:
  mul s2, s2, a4
  sw a2, 20(gp)
  lw t1, 232(gp)
  slli a2, a2, 30
  sub t2, a2, a0
  lhu s2, 92(gp)
  sb a1, 189(gp)
  sh t0, 68(gp)
  sltu s3, a1, s4
  and s2, a5, t1
  ori s2, s3, 1999
  bne a3, a2, L24
  addi a4, t0, -44
  addi s2, t2, -29
L24:
  xor a3, s3, s2
  blt a3, s2, L25
  addi t0, a0, -29
  addi s4, t1, -3
  addi a1, t0, 40
L25:
  div a5, a5, a1
  slti t1, t1, -294
  sw t0, 112(gp)
  slli s3, s3, 1
  remu a0, t1, s2
  sltu a5, a5, a0
  lhu t2, 94(gp)
  srl t0, t1, a2
  and a4, s3, a2
  add t2, a5, t0
  or t2, a4, s3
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

