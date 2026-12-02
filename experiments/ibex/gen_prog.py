"""Random self-contained RV32IMC(+Zcmp unless --no-zcmp, +minstret) test programs for differential testing
against chipctx.iss. No traps, no misaligned accesses, forward branches only (always
terminates). Usage: python3 gen_prog.py SEED [N] [--no-zcmp] > prog.S"""
import random, sys

REGS = ["a0", "a1", "a2", "a3", "a4", "a5", "t0", "t1", "t2", "s2", "s3", "s4"]   # never sp/ra/s0/s1/gp/tp/t3-t6
ALU_R = ["add", "sub", "and", "or", "xor", "sll", "srl", "sra", "slt", "sltu"]
ALU_I = ["addi", "andi", "ori", "xori", "slti", "sltiu"]
SHI = ["slli", "srli", "srai"]
MUL = ["mul", "mulh", "mulhu", "mulhsu", "div", "divu", "rem", "remu"]
BR = ["beq", "bne", "blt", "bge", "bltu", "bgeu"]


def gen(seed, n=160, zcmp=True):
    R = random.Random(seed)
    out = ['  .include "common.inc"', "  .text", "  .globl start", "start:",
           "  li sp, 0x138000", "  li s11, 0", "  csrw mcountinhibit, zero", "  li gp, 0x120000"]
    for r in REGS:
        out.append(f"  li {r}, {R.randint(-2**31, 2**31 - 1)}")
    lbl = 0
    i = 0
    while i < n:
        c = R.random()
        rd, a, b = R.choice(REGS), R.choice(REGS), R.choice(REGS)
        if c < 0.30:
            out.append(f"  {R.choice(ALU_R)} {rd}, {a}, {b}")
        elif c < 0.45:
            out.append(f"  {R.choice(ALU_I)} {rd}, {a}, {R.randint(-2048, 2047)}")
        elif c < 0.50:
            out.append(f"  {R.choice(SHI)} {rd}, {a}, {R.randint(0, 31)}")
        elif c < 0.58:
            out.append(f"  {R.choice(MUL)} {rd}, {a}, {b}")
        elif c < 0.66:
            off = R.randrange(0, 256, 4)
            out.append(f"  sw {a}, {off}(gp)")
            if R.random() < 0.6:
                out.append(f"  lw {rd}, {R.randrange(0, 256, 4)}(gp)")
        elif c < 0.70:
            off = R.randrange(0, 256)
            op = R.choice(["sb", "lb", "lbu"])
            out.append(f"  {op} {rd if op != 'sb' else a}, {off}(gp)")
        elif c < 0.74:
            off = R.randrange(0, 256, 2)
            op = R.choice(["sh", "lh", "lhu"])
            out.append(f"  {op} {rd if op != 'sh' else a}, {off}(gp)")
        elif c < 0.84:
            lbl += 1
            out.append(f"  {R.choice(BR)} {a}, {b}, L{lbl}")
            for _ in range(R.randint(0, 3)):
                out.append(f"  addi {R.choice(REGS)}, {R.choice(REGS)}, {R.randint(-64, 63)}")
            out.append(f"L{lbl}:")
        elif c < 0.88:
            lbl += 1
            out.append(f"  j L{lbl}")
            if R.random() < 0.5 and zcmp:
                out.append(f"  cm.push {{ra, s0-s1}}, -16")
            out.append(f"  addi {rd}, {a}, 1")
            out.append(f"L{lbl}:")
        elif not zcmp:
            out.append(f"  {R.choice(ALU_R)} {rd}, {a}, {b}")
        else:
            nreg = R.choice(["ra", "ra, s0", "ra, s0-s1", "ra, s0-s2", "ra, s0-s4"])
            adj = {"ra": 16, "ra, s0": 16, "ra, s0-s1": 16, "ra, s0-s2": 16, "ra, s0-s4": 32}[nreg]
            out.append(f"  cm.push {{{nreg}}}, -{adj}")
            out.append(f"  addi {rd}, {a}, 3")
            out.append(f"  cm.pop {{{nreg}}}, {adj}")
        i += 1
    # make register state architecturally visible (stores) before halting
    for j, r in enumerate(REGS):
        out.append(f"  sw {r}, {256 + 4 * j}(gp)")
    out.append("  j finish")
    return "\n".join(out) + "\n"


if __name__ == "__main__":
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    print(gen(int(args[0]), int(args[1]) if len(args) > 1 else 160, zcmp="--no-zcmp" not in sys.argv))
