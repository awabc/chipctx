  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 1900606550
  li a1, -26114619
  li a2, -439859809
  li a3, -1160910373
  li a4, 731990432
  li a5, -954572249
  li t0, -643214481
  li t1, 1305848015
  li t2, 295112360
  li s2, -397525127
  li s3, 1593079964
  li s4, -1684521287
  or t1, a3, a5
  j L1
  addi t2, a0, 1
L1:
  sw s4, 252(gp)
  lw s3, 248(gp)
  sltu t2, a1, s4
  sra a0, a2, t1
  mulhsu a0, a5, s4
  slti a2, a2, 1137
  sw t1, 108(gp)
  lw s2, 72(gp)
  mul s4, a4, a5
  srai a5, s3, 7
  j L2
  addi a5, a3, 1
L2:
  sw a1, 204(gp)
  lw t1, 60(gp)
  andi a1, t0, -1318
  beq a4, a0, L3
  addi a3, t0, -33
L3:
  sll t2, a5, a4
  xor s3, s2, t2
  slti t0, a5, -591
  ori s3, s2, 1427
  sltu s4, t2, a3
  add a4, a1, s3
  lhu t2, 56(gp)
  slt s2, a5, a4
  sw a1, 44(gp)
  slti s3, a4, -1134
  divu t1, a0, t1
  addi a5, a4, -1901
  or t2, s3, a0
  sw a4, 120(gp)
  lw t2, 0(gp)
  beq t2, s2, L4
  addi t1, a3, -16
  addi s4, a4, -1
  addi t0, t2, 17
L4:
  xori s3, t2, 1574
  sra t2, t0, t1
  andi t0, s3, 2013
  slt a4, t1, s4
  lhu a4, 132(gp)
  andi t1, t0, -524
  or t0, a3, t0
  sw s3, 152(gp)
  lw a5, 0(gp)
  addi a4, a3, -1480
  add s3, a1, a3
  and a1, t1, a1
  srli t2, s2, 24
  or a2, s4, a4
  beq a0, t2, L5
  addi a1, s4, 47
L5:
  sub s4, s3, a4
  j L6
  addi t2, s4, 1
L6:
  add s3, a4, a3
  sltu a0, t1, a2
  andi t0, t1, 59
  xor s2, s2, s2
  j L7
  addi s2, t2, 1
L7:
  or a1, t1, s2
  sub a3, s2, s3
  sltiu s4, a4, 32
  xori s3, a4, -1951
  sub s2, t1, t2
  sub t0, s2, a3
  sub a3, a4, a2
  sw a3, 188(gp)
  lw a1, 172(gp)
  srai a1, a0, 11
  xor a1, a1, a1
  or s4, t0, s2
  sltiu a1, t0, 192
  div t1, a1, s2
  sw t1, 160(gp)
  ori a4, t0, -1960
  lhu a3, 62(gp)
  sw a4, 52(gp)
  bgeu s4, a0, L8
L8:
  or a4, t2, a3
  mulhu a4, a0, a1
  sra s2, t2, t0
  xori t0, s2, 968
  rem t1, t1, a4
  and t2, s3, a5
  sh a3, 178(gp)
  bgeu a1, a4, L9
L9:
  j L10
  addi a2, a0, 1
L10:
  lb a5, 29(gp)
  srai a1, s3, 17
  beq a2, t2, L11
  addi t2, a4, -35
  addi s2, t2, -28
  addi a1, a3, -4
L11:
  sub a1, t2, t1
  remu a2, a0, a2
  srl a1, a2, a2
  sltu s3, a2, a0
  sra a5, a5, s3
  sw a3, 180(gp)
  xori t0, s4, 532
  slti s4, s2, -959
  remu a2, a2, t2
  mul t1, s2, s4
  and t0, s3, s3
  xor a0, t1, a1
  sll s4, t1, s3
  add s2, s3, s3
  sra t2, s4, a5
  and s2, t2, s3
  andi a2, a4, -1905
  slti a5, a4, -1388
  j L12
  addi a5, a0, 1
L12:
  xori s3, s2, 732
  bltu s2, a3, L13
L13:
  sltiu t1, t1, -1532
  xor a1, s4, t0
  mul t0, s3, s2
  blt a1, t1, L14
  addi s4, a0, 6
L14:
  slli a4, a0, 1
  slti s3, a4, -585
  srl t2, s4, t0
  blt t0, s3, L15
  addi s2, a4, -64
  addi a0, a4, 58
  addi a1, a3, -1
L15:
  sll t2, a5, a1
  lhu s4, 252(gp)
  sw t2, 232(gp)
  lw t0, 84(gp)
  beq t0, s4, L16
L16:
  addi s4, a1, 1689
  or s3, a5, t2
  xori t0, a5, 1378
  lbu a2, 217(gp)
  xor a3, a2, a2
  slti t1, s2, -129
  slt t0, a1, t1
  addi s3, a4, 789
  bge s4, a2, L17
  addi t1, t1, 12
  addi a3, a4, -30
L17:
  sub a1, a1, s3
  lb t2, 172(gp)
  sltu a5, a5, a1
  add t2, a1, a4
  srl t2, s4, s2
  slti s3, t0, 350
  sra a1, s3, a4
  mulhsu a5, a5, s3
  and a1, s3, a5
  add a5, a1, t1
  ori a5, a2, -1725
  and s2, s2, a3
  sb a2, 183(gp)
  sub a4, a1, s3
  sll a4, a3, a4
  bge s4, a5, L18
  addi s3, t2, 24
L18:
  xor t0, s4, s3
  ori s3, a0, 741
  andi a1, s4, -1172
  sra a3, a0, s3
  sub s2, a1, s4
  ori s4, a3, 519
  addi s3, s2, -365
  or t2, a3, a2
  lb s4, 9(gp)
  andi s2, t1, -1014
  xor s2, a1, t1
  srl a3, a0, a5
  sb a2, 95(gp)
  ori a5, a1, -1706
  mulh t2, a1, s3
  sw a4, 180(gp)
  lw s2, 252(gp)
  sra a5, a0, s4
  srai a4, a5, 30
  sra a5, s2, a2
  sltu a3, t2, s3
  srl a0, a3, s3
  lhu a2, 90(gp)
  sh a0, 228(gp)
  slli t0, t1, 12
  sb a0, 82(gp)
  rem a5, s2, a3
  or t0, t2, t0
  sw s4, 120(gp)
  lw a4, 20(gp)
  sh a0, 204(gp)
  add t0, s2, a1
  slt a0, t2, s4
  sw a5, 76(gp)
  remu a1, a3, a3
  mulhu a4, s3, a3
  sra s2, a1, s3
  xor a2, s3, s4
  and a2, a5, a4
  srl a2, s2, s3
  sltu a2, t1, a3
  lhu a2, 100(gp)
  div t2, t1, t0
  sll t2, s4, s4
  div a3, t2, a1
  or t1, a2, a4
  lb t1, 88(gp)
  add s3, t0, t1
  and a5, a0, a4
  srl a4, a1, s4
  andi t1, t1, 831
  and t1, a3, a2
  mulhu a4, s3, t0
  sub t1, a0, a1
  sltiu a5, t1, -496
  div t1, a4, a2
  sll a2, a1, t2
  ori s4, t1, 1875
  add a3, t2, a4
  srl s4, t0, t1
  bne s2, s3, L19
  addi t1, a3, 63
L19:
  and a2, a3, a4
  or a3, t1, a0
  sra a3, a1, a4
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

