"""Minimal RV32IMC + Zcmp + Zicsr(counters) instruction-set simulator used as the golden
reference for automatic symptom detection: the first architectural event (register write
or store) where the RTL's RVFI stream disagrees with the ISA is the failing signal+cycle.

Covers what the bisect/ test programs use; anything else raises Unsupported (and the
comparison stops there, it never guesses).
"""
import struct

M32 = 0xFFFFFFFF


class _Illegal(Exception):
    pass


class _AccessFault(Exception):
    def __init__(self, cause, addr):
        self.cause, self.addr = cause, addr


class Unsupported(Exception):
    pass


def sx(v, bits):
    v &= (1 << bits) - 1
    return v - (1 << bits) if v >> (bits - 1) else v


def load_elf(path):
    data = open(path, "rb").read()
    assert data[:4] == b"\x7fELF" and data[4] == 1, "ELF32 only"
    e_phoff, = struct.unpack_from("<I", data, 28)
    e_phentsize, e_phnum = struct.unpack_from("<HH", data, 42)
    mem = {}
    for i in range(e_phnum):
        p_type, p_off, p_vaddr, p_paddr, p_filesz, p_memsz = struct.unpack_from("<IIIIII", data, e_phoff + i * e_phentsize)
        if p_type == 1:
            for j in range(p_filesz):
                mem[p_paddr + j] = data[p_off + j]
    return mem


ZCMP_RLIST = {4: [1], 5: [1, 8], 6: [1, 8, 9]}
for _n in range(7, 16):
    ZCMP_RLIST[_n] = [1, 8, 9] + list(range(18, 18 + _n - 6))
ZCMP_RLIST[15] = [1, 8, 9] + list(range(18, 28))     # {ra, s0-s11}: s10,s11 both included


def zcmp_stack_adj(rlist, spimm):
    base = {4: 16, 5: 16, 6: 16, 7: 16, 8: 32, 9: 32, 10: 32, 11: 32, 12: 48, 13: 48, 14: 48, 15: 64}[rlist]
    return base + 16 * spimm


class ISS:
    def __init__(self, elf, pc=0x100080, halt_addr=0x20008):
        self.mem = load_elf(elf)
        self.x = [0] * 32
        self.pc = pc
        self.halt_addr = halt_addr
        self.instret = 0
        self.mcountinhibit = 0
        # machine-mode trap state (Ibex: vectored mtvec at the boot address; exceptions go to the base)
        self.mtvec_base = 0x100000
        self.mstatus_mie = 0; self.mstatus_mpie = 0
        self.mscratch = 0; self.mepc = 0; self.mcause = 0; self.mtval = 0
        self.trapped = False
        self.mapped = [(0x100000, 0x200000), (0x20000, 0x20010), (0x30000, 0x30010)]   # RAM, sim ctrl, timer
        self.halted = False
        self.events = []      # (kind, a, b): ("x", rd, val) | ("st", addr, (val, mask))
        self.ev_pc = []       # PC of the instruction that produced each event
        self.cur_pc = pc

    # memory ------------------------------------------------------------------
    def rd(self, a, n):
        return sum(self.mem.get(a + i, 0) << (8 * i) for i in range(n))

    def wr(self, a, v, n):
        # canonical store event: (exact byte address, (value of the n stored bytes, n))
        self.events.append(("st", a, (v & ((1 << (8 * n)) - 1), n)))
        self.ev_pc.append(self.cur_pc)
        if a == self.halt_addr:
            self.halted = True
        for i in range(n):
            self.mem[a + i] = (v >> (8 * i)) & 0xFF

    def setx(self, r, v):
        if r:
            self.x[r] = v & M32
            self.events.append(("x", r, v & M32))
            self.ev_pc.append(self.cur_pc)

    # CSRs --------------------------------------------------------------------
    TRAP_CSRS = (0x340, 0x341, 0x342, 0x343)        # mscratch, mepc, mcause, mtval
    UNIMPLEMENTED = (0x5C0, 0x7FF, 0xBFF)           # CSR numbers Ibex does not implement: illegal

    def csr_read(self, c):
        if c in (0xB02, 0xC02):
            return self.instret & M32
        if c in (0xB82, 0xC82):
            return (self.instret >> 32) & M32
        if c == 0x320:
            return self.mcountinhibit
        if c == 0x340: return self.mscratch
        if c == 0x341: return self.mepc
        if c == 0x342: return self.mcause
        if c == 0x343: return self.mtval
        if c in self.UNIMPLEMENTED:
            raise _Illegal()
        raise Unsupported(f"csr {c:#x}")

    def csr_write(self, c, v):
        if c == 0xB02:
            self.instret = (self.instret & ~M32) | v; return True
        if c == 0xB82:
            self.instret = (self.instret & M32) | (v << 32); return True
        if c == 0x320:
            self.mcountinhibit = v & 0x5; return False
        if c == 0x340: self.mscratch = v; return False
        if c == 0x341: self.mepc = v & ~1; return False
        if c == 0x343: self.mtval = v; return False
        if c in self.UNIMPLEMENTED:
            raise _Illegal()
        raise Unsupported(f"csr write {c:#x}")

    def trap(self, cause, tval):
        """synchronous exception in M-mode: the instruction does not retire"""
        self.mepc, self.mcause, self.mtval = self.cur_pc, cause, tval & M32
        self.mstatus_mpie, self.mstatus_mie = self.mstatus_mie, 0
        self.pc = self.mtvec_base
        self.trapped = True

    def check_access(self, a, n, cause, store_val=None):
        """Ibex splits an access crossing a word boundary into two word transactions. A fault on the first
        reports the access address; a fault on the second reports that word's aligned address, after the
        first half of a store has already been written."""
        w0, w1 = a & ~3, (a + n - 1) & ~3
        if not self.is_mapped(w0, 4):
            raise _AccessFault(cause, a)
        if w1 != w0 and not self.is_mapped(w1, 4):
            if store_val is not None:
                k = w1 - a                                  # bytes that fit in the first word
                for i in range(k):
                    self.mem[a + i] = (store_val >> (8 * i)) & 0xFF
            raise _AccessFault(cause, w1)

    def is_mapped(self, a, n):
        return any(lo <= a and a + n <= hi for lo, hi in self.mapped)

    # execution ---------------------------------------------------------------
    def step(self):
        pc = self.pc
        self.cur_pc = pc
        h = self.rd(pc, 2)
        self.trapped = False
        n_ev = len(self.events)
        try:
            if h & 3 != 3:
                if h == 0:
                    raise _Illegal()                  # c.unimp / all-zero half-word
                wrote_instret = self.exec_c(h)
            else:
                i = self.rd(pc, 4)
                if (i & 0x7F) == 0x7F:
                    raise _Illegal()
                wrote_instret = self.exec_32(i)
        except _Illegal:
            del self.events[n_ev:]; del self.ev_pc[n_ev:]
            self.trap(2, h if h & 3 != 3 else self.rd(pc, 4))
            return
        except _AccessFault as f:
            del self.events[n_ev:]; del self.ev_pc[n_ev:]
            self.trap(f.cause, f.addr)
            return
        if self.trapped:
            return                                  # ecall / ebreak: no retirement
        if not wrote_instret and not (self.mcountinhibit & 4):
            self.instret += 1

    def run(self, max_steps=100000):
        n = 0
        while not self.halted and n < max_steps:
            self.step(); n += 1
        return self.events

    def exec_32(self, i):
        x, pc = self.x, self.pc
        op = i & 0x7F; rd = (i >> 7) & 31; f3 = (i >> 12) & 7; rs1 = (i >> 15) & 31; rs2 = (i >> 20) & 31; f7 = i >> 25
        immi = sx(i >> 20, 12)
        nxt = pc + 4
        wrote = False
        if op == 0x37:   self.setx(rd, i & 0xFFFFF000)
        elif op == 0x17: self.setx(rd, pc + (i & 0xFFFFF000))
        elif op == 0x6F:
            imm = sx(((i >> 31) << 20) | (((i >> 12) & 0xFF) << 12) | (((i >> 20) & 1) << 11) | (((i >> 21) & 0x3FF) << 1), 21)
            self.setx(rd, pc + 4); nxt = (pc + imm) & M32
        elif op == 0x67:
            t = (x[rs1] + immi) & ~1 & M32; self.setx(rd, pc + 4); nxt = t
        elif op == 0x63:
            imm = sx(((i >> 31) << 12) | (((i >> 7) & 1) << 11) | (((i >> 25) & 0x3F) << 5) | (((i >> 8) & 0xF) << 1), 13)
            a, b = x[rs1], x[rs2]
            take = {0: a == b, 1: a != b, 4: sx(a, 32) < sx(b, 32), 5: sx(a, 32) >= sx(b, 32), 6: a < b, 7: a >= b}[f3]
            if take: nxt = (pc + imm) & M32
        elif op == 0x03:
            a = (x[rs1] + immi) & M32
            n = {0: 1, 1: 2, 2: 4, 4: 1, 5: 2}[f3]
            self.check_access(a, n, 5)
            v = self.rd(a, n)
            if f3 in (0, 1): v = sx(v, 8 * n) & M32
            self.setx(rd, v)
        elif op == 0x23:
            imm = sx(((i >> 25) << 5) | ((i >> 7) & 31), 12)
            a, n = (x[rs1] + imm) & M32, {0: 1, 1: 2, 2: 4}[f3]
            self.check_access(a, n, 7, x[rs2])
            self.wr(a, x[rs2], n)
        elif op == 0x13:
            a = x[rs1]; sh = (i >> 20) & 31
            v = {0: a + immi, 2: int(sx(a, 32) < immi), 3: int(a < (immi & M32)), 4: a ^ immi, 6: a | immi, 7: a & immi,
                 1: a << sh, 5: (sx(a, 32) >> sh) if f7 & 0x20 else (a >> sh)}[f3]
            self.setx(rd, v)
        elif op == 0x33:
            a, b = x[rs1], x[rs2]
            if f7 == 1:
                sa, sb = sx(a, 32), sx(b, 32)
                if f3 == 0: v = a * b
                elif f3 == 1: v = (sa * sb) >> 32
                elif f3 == 2: v = (sa * b) >> 32
                elif f3 == 3: v = (a * b) >> 32
                elif f3 == 4: v = M32 if b == 0 else (-(2 ** 31) if (sa == -(2 ** 31) and sb == -1) else int(sa / sb))
                elif f3 == 5: v = M32 if b == 0 else a // b
                elif f3 == 6: v = a if b == 0 else (0 if (sa == -(2 ** 31) and sb == -1) else sa - sb * int(sa / sb))
                else: v = a if b == 0 else a % b
            else:
                sh = b & 31
                v = {(0, 0): a + b, (0, 0x20): a - b, (1, 0): a << sh, (2, 0): int(sx(a, 32) < sx(b, 32)),
                     (3, 0): int(a < b), (4, 0): a ^ b, (5, 0): a >> sh, (5, 0x20): sx(a, 32) >> sh,
                     (6, 0): a | b, (7, 0): a & b}[(f3, f7)]
            self.setx(rd, v)
        elif op == 0x73 and f3 == 0:
            if i == 0x00000073:
                self.trap(11, 0); return False              # ecall (M-mode)
            if i == 0x00100073:
                self.trap(3, 0); return False               # ebreak (no debug module)
            if i == 0x30200073:                              # mret
                nxt = self.mepc
                self.mstatus_mie, self.mstatus_mpie = self.mstatus_mpie, 1
            else:
                raise Unsupported(f"system {i:#010x}")
        elif op == 0x73 and f3:
            c = i >> 20
            src = rs1 if f3 >= 5 else x[rs1]
            old = self.csr_read(c)
            do_write = not (f3 in (2, 3, 6, 7) and rs1 == 0)
            new = {1: src, 2: old | src, 3: old & ~src, 5: src, 6: old | src, 7: old & ~src}[f3]
            self.setx(rd, old)
            if do_write:
                wrote = self.csr_write(c, new & M32)
        elif op == 0x0F:
            pass
        else:
            raise Unsupported(f"insn {i:#010x} at {pc:#x}")
        self.pc = nxt & M32
        return wrote

    def exec_c(self, h):
        x, pc = self.x, self.pc
        q = h & 3; f3 = h >> 13
        r = lambda v: 8 + (v & 7)
        nxt = pc + 2
        if q == 0:
            rd_ = r(h >> 2); rs1_ = r(h >> 7)
            if f3 == 0:
                imm = (((h >> 7) & 0xF) << 6) | (((h >> 11) & 3) << 4) | (((h >> 5) & 1) << 3) | (((h >> 6) & 1) << 2)
                if imm == 0: raise Unsupported("c.illegal")
                self.setx(rd_, x[2] + imm)
            elif f3 == 2:
                imm = (((h >> 10) & 7) << 3) | (((h >> 6) & 1) << 2) | (((h >> 5) & 1) << 6)
                self.setx(rd_, self.rd((x[rs1_] + imm) & M32, 4))
            elif f3 == 6:
                imm = (((h >> 10) & 7) << 3) | (((h >> 6) & 1) << 2) | (((h >> 5) & 1) << 6)
                self.wr((x[rs1_] + imm) & M32, x[rd_], 4)
            else:
                raise Unsupported(f"c0 {h:#06x}")
        elif q == 1:
            rd = (h >> 7) & 31
            imm6 = sx((((h >> 12) & 1) << 5) | ((h >> 2) & 31), 6)
            if f3 == 0:   self.setx(rd, x[rd] + imm6)
            elif f3 in (1, 5):
                imm = sx((((h >> 12) & 1) << 11) | (((h >> 8) & 1) << 10) | (((h >> 9) & 3) << 8) | (((h >> 6) & 1) << 7) |
                         (((h >> 7) & 1) << 6) | (((h >> 2) & 1) << 5) | (((h >> 11) & 1) << 4) | (((h >> 3) & 7) << 1), 12)
                if f3 == 1: self.setx(1, pc + 2)
                nxt = (pc + imm) & M32
            elif f3 == 2: self.setx(rd, imm6)
            elif f3 == 3:
                if rd == 2:
                    imm = sx((((h >> 12) & 1) << 9) | (((h >> 3) & 3) << 7) | (((h >> 5) & 1) << 6) | (((h >> 2) & 1) << 5) | (((h >> 6) & 1) << 4), 10)
                    self.setx(2, x[2] + imm)
                else:
                    self.setx(rd, (imm6 << 12) & M32)
            elif f3 == 4:
                rs = r(h >> 7); f2 = (h >> 10) & 3; sh = (((h >> 12) & 1) << 5) | ((h >> 2) & 31)
                if f2 == 0: self.setx(rs, x[rs] >> sh)
                elif f2 == 1: self.setx(rs, sx(x[rs], 32) >> sh)
                elif f2 == 2: self.setx(rs, x[rs] & (imm6 & M32))
                else:
                    b = x[r(h >> 2)]; a = x[rs]
                    op = (((h >> 12) & 1) << 2) | ((h >> 5) & 3)
                    v = {0: a - b, 1: a ^ b, 2: a | b, 3: a & b}.get(op)
                    if v is None: raise Unsupported(f"c.alu {h:#06x}")
                    self.setx(rs, v)
            elif f3 in (6, 7):
                rs = r(h >> 7)
                imm = sx((((h >> 12) & 1) << 8) | (((h >> 5) & 3) << 6) | (((h >> 2) & 1) << 5) | (((h >> 10) & 3) << 3) | (((h >> 3) & 3) << 1), 9)
                if (x[rs] == 0) == (f3 == 6): nxt = (pc + imm) & M32
        else:
            rd = (h >> 7) & 31; rs2 = (h >> 2) & 31
            if f3 == 0: self.setx(rd, x[rd] << ((((h >> 12) & 1) << 5) | rs2))
            elif f3 == 2:
                imm = (((h >> 12) & 1) << 5) | (((h >> 4) & 7) << 2) | (((h >> 2) & 3) << 6)
                self.setx(rd, self.rd((x[2] + imm) & M32, 4))
            elif f3 == 4:
                b12 = (h >> 12) & 1
                if not b12 and rs2 == 0: nxt = x[rd] & ~1
                elif not b12: self.setx(rd, x[rs2])
                elif rs2 == 0 and rd == 0:
                    self.trap(3, 0); return False               # c.ebreak
                elif rs2 == 0: t = x[rd] & ~1; self.setx(1, pc + 2); nxt = t
                else: self.setx(rd, x[rd] + x[rs2])
            elif f3 == 6:
                imm = (((h >> 9) & 0xF) << 2) | (((h >> 7) & 3) << 6)
                self.wr((x[2] + imm) & M32, x[rs2], 4)
            elif f3 == 5:
                return self.exec_zcmp(h)
            else:
                raise Unsupported(f"c2 {h:#06x}")
        self.pc = nxt & M32
        return False

    def exec_zcmp(self, h):
        x = self.x
        top = (h >> 8) & 0x1F
        if top in (0b11000, 0b11010, 0b11100, 0b11110):
            rlist = (h >> 4) & 0xF; spimm = (h >> 2) & 3
            if rlist < 4: raise Unsupported("zcmp reserved rlist")
            regs = ZCMP_RLIST[rlist]; adj = zcmp_stack_adj(rlist, spimm)
            sp = x[2]
            if top == 0b11000:      # cm.push: top register first, at sp-4, sp-8, ...
                for n, reg in enumerate(reversed(regs)):
                    self.wr((sp - 4 * (n + 1)) & M32, x[reg], 4)
                self.setx(2, sp - adj)
                self.pc += 2
            else:                   # cm.pop*: load top register first from new_sp-4, ...
                nsp = (sp + adj) & M32
                for n, reg in enumerate(reversed(regs)):
                    self.setx(reg, self.rd((nsp - 4 * (n + 1)) & M32, 4))
                self.setx(2, nsp)
                if top == 0b11100:
                    self.setx(10, 0)
                if top in (0b11100, 0b11110):
                    self.pc = x[1] & ~1 & M32
                else:
                    self.pc += 2
            return False
        raise Unsupported(f"zcmp {h:#06x}")
