  .include "common.inc"
  .text
  .globl start
start:
  li sp, 0x138000
  li s11, 0
  csrw mcountinhibit, zero
  li gp, 0x120000
  li a0, 498067134
  li a1, 463137051
  li a2, -496766757
  li a3, 504648485
  li a4, 1629777751
  li a5, -527765740
  li t0, -1597516100
  li t1, 1332306365
  li t2, 815126168
  li s2, -1523201339
  li s3, 520127458
  li s4, 559062843
  lb a3, 170(gp)
  lb t2, 220(gp)
  sub a2, a5, a3
  sw a4, 64(gp)
  lw s3, 224(gp)
  sra a4, a5, s3
  sw t1, 104(gp)
  lw t2, 104(gp)
  sw s2, 188(gp)
  lw t2, 200(gp)
  sub t1, a2, a4
  blt t0, s4, L1
  addi s3, a2, -10
  addi a5, t1, -16
  addi s3, a2, -8
L1:
  remu a2, a2, s2
  rem a0, a1, a3
  add a1, a1, a2
  xori a5, a4, 1346
  blt a3, s3, L2
  addi a0, t1, -16
L2:
  bgeu s2, a3, L3
  addi a4, a1, -21
L3:
  sra s4, t0, s3
  or a4, a4, t0
  and t0, s4, a3
  sub s3, a1, t1
  bgeu s4, a2, L4
  addi a0, s4, -16
L4:
  lb a2, 206(gp)
  bne a5, t2, L5
  addi t1, s3, -1
  addi a2, s4, -62
  addi a4, s2, 7
L5:
  sub a2, t1, a3
  add t2, a3, t1
  sltu t1, t2, s2
  and a4, a4, a1
  sub t2, a1, s4
  and s3, s3, a3
  bne a2, t0, L6
  addi a2, a5, 56
  addi a4, a5, 2
  addi t1, a3, -11
L6:
  slli a3, t0, 21
  addi t2, s4, -1602
  bge a3, a0, L7
L7:
  add a4, t2, s4
  add t1, s4, t0
  sltiu t1, s4, -158
  or a2, a4, s4
  j L8
  addi s3, a3, 1
L8:
  slt t2, a4, a4
  and a3, a1, a0
  div a3, s3, s2
  bge a0, a3, L9
  addi s4, s2, -2
  addi s2, s2, -21
  addi s4, t0, 61
L9:
  bge t2, a0, L10
  addi t2, a1, -4
  addi a5, t0, -40
L10:
  bgeu a1, t0, L11
L11:
  srai a3, a5, 6
  add a5, t1, t2
  lh a3, 122(gp)
  addi a2, t2, 271
  bge a0, t1, L12
  addi t0, a0, -57
  addi s4, t1, 24
L12:
  blt a5, a4, L13
L13:
  or a3, a4, a5
  sub a5, a2, t0
  andi s3, a5, 1403
  lh a2, 206(gp)
  ori a2, t2, 1010
  or a1, s4, s2
  bge t0, s4, L14
  addi t2, a2, -37
L14:
  sw a2, 248(gp)
  srai s2, a2, 10
  bgeu s4, a3, L15
  addi s4, s4, -18
L15:
  srli a5, a1, 30
  sub t2, a1, s4
  srl a5, s3, s2
  slti s2, a5, -609
  xor s3, a5, s3
  and t1, a5, s3
  srl a4, s2, a1
  sltiu a5, s2, 324
  j L16
  addi s2, a4, 1
L16:
  add t2, s4, t0
  xori a1, a0, 720
  slli a0, a1, 14
  sltu s2, a2, t1
  sw a5, 244(gp)
  add t1, t1, a1
  j L17
  addi a4, t0, 1
L17:
  slli t0, t1, 18
  slli s4, a1, 30
  sltu t0, s3, a1
  j L18
  addi t1, s2, 1
L18:
  srai a0, s4, 25
  add a3, a3, a4
  bgeu a1, s3, L19
  addi a0, a3, -16
L19:
  sw s4, 88(gp)
  lw s4, 204(gp)
  sw s3, 144(gp)
  slt a2, a3, a0
  j L20
  addi a3, t2, 1
L20:
  sra a1, t0, s3
  or t0, s3, a2
  sltiu s4, s3, -1601
  sll a4, a1, s4
  sw a3, 84(gp)
  lw a0, 216(gp)
  j L21
  addi s4, a0, 1
L21:
  sh a4, 68(gp)
  lb t1, 186(gp)
  bne a5, t0, L22
  addi a5, t2, 47
  addi s4, a0, 34
  addi t1, s2, 43
L22:
  j L23
  addi a3, a1, 1
L23:
  sltu t1, s4, t0
  lbu a3, 159(gp)
  srli t2, t0, 13
  sw a5, 32(gp)
  lw a3, 128(gp)
  sb a4, 82(gp)
  sll a4, a1, s3
  sll a4, a3, s2
  sltiu t1, t1, 1040
  sltu a0, s4, a1
  slt s4, t0, a3
  sub t1, a4, a2
  sra t0, a1, t2
  xori s4, a1, 1147
  remu a3, s2, t0
  or a4, a5, s2
  or s4, a3, a0
  xori a5, a4, -1001
  sh s3, 222(gp)
  bne a3, t0, L24
L24:
  lh a4, 182(gp)
  blt a0, a1, L25
  addi a0, a0, 31
  addi s2, a1, -64
  addi a4, s4, 10
L25:
  xor a5, a2, t2
  sra t2, t2, a3
  sw a0, 64(gp)
  lw s4, 176(gp)
  beq a4, s2, L26
L26:
  add t1, a2, s4
  j L27
  addi a2, t0, 1
L27:
  sw s2, 72(gp)
  rem a3, s3, t2
  bne s2, t0, L28
L28:
  bltu a4, a4, L29
  addi s2, s4, -30
L29:
  bltu s2, a2, L30
  addi a2, s3, 5
L30:
  mulhsu t0, s2, a5
  slt a1, a2, t2
  sll t1, t0, a4
  sub t2, t2, s3
  div s2, t1, a0
  sw s4, 192(gp)
  addi a4, s2, -1725
  add s4, s4, a2
  addi a3, a0, 376
  bgeu a1, a2, L31
L31:
  xori a0, a0, 1024
  add s3, t0, t0
  sb a1, 221(gp)
  sw a1, 116(gp)
  lw s2, 20(gp)
  srli a0, t1, 27
  sra a1, t2, a5
  srl t2, a1, s3
  and a0, a2, a5
  xor s2, a5, a4
  mulh s4, a3, t2
  sltiu a2, t1, -1027
  mulhu a3, a0, s3
  beq t0, t2, L32
  addi a5, a4, 33
L32:
  xori s4, t0, 1937
  remu a4, a0, a3
  xori t1, a1, 409
  and s4, s2, s2
  j L33
  addi a2, s4, 1
L33:
  addi a0, s2, 201
  slti t2, a4, 934
  j L34
  addi a4, t1, 1
L34:
  beq s3, t0, L35
  addi a2, t1, 24
  addi a0, a0, 15
  addi s3, a0, -42
L35:
  sw s2, 0(gp)
  add a0, s4, s4
  and a1, t1, a1
  add a1, a4, t1
  j L36
  addi s2, a3, 1
L36:
  sw s4, 16(gp)
  and s2, s2, a2
  srl t2, s3, a4
  xor a2, s4, a5
  sll s3, t2, a2
  sw a1, 244(gp)
  lw s2, 84(gp)
  sra t0, a0, t1
  ori s3, s4, -1863
  sw s4, 60(gp)
  lw t0, 120(gp)
  slt t2, s3, a3
  sh s4, 40(gp)
  sltu a1, a1, a5
  slti s3, s4, -537
  sub t0, s3, s2
  bne a5, a1, L37
  addi a4, a0, -60
  addi t0, a0, 5
L37:
  xor a2, a2, s3
  beq a3, a4, L38
  addi s2, a1, -37
L38:
  sw t2, 116(gp)
  slti t1, a5, 1699
  j L39
  addi a0, t0, 1
L39:
  sb a1, 3(gp)
  sh t2, 150(gp)
  sltiu t0, t0, -1248
  sub t2, a5, s3
  srai a1, a5, 0
  mulhu a0, a5, t1
  add s4, a2, a1
  sub s4, t0, a1
  j L40
  addi a5, t2, 1
L40:
  sub a4, a2, a0
  slt t0, a4, s2
  xori s3, s4, -1287
  ori a0, a1, 2010
  xor s2, t1, t1
  mulh t2, a3, a0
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

