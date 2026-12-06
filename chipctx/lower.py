"""Lowering of replay units to the register IR of the native engine (native/engine.h).

Same subset and semantics as chipctx/compile.py (2-state integers, widths and signedness from slang's
types; anything else is Unsupported: at lowering time the unit is always executed in Python, at run
time that one execution is), plus constructs compile.py leaves to the reference evaluator:
`inside`, packed assignment patterns ('{a, b}, '{default: .., f: ..}), compound assignments (+= ...),
and ++ / -- as statements and for-loop steps. User functions are inlined (no recursion).

A program is (slots, consts, code, keys, stores, affs):
  slots   width of every register (constants are pre-filled registers, see consts)
  consts  [(slot, value)]
  code    flat [op, d, a, b, c] * n, opcodes as in native/engine.h
  keys    signal names referenced by LOAD / LOADE / STORE
  stores  [(kind, key index, width, root width, nonblocking, local slot)]: kind 0 signal, 1 element of
          an unpacked array (index in the STORE's d register), 2 block-local variable
  affs    [(mul, add)]: AFF computes int64(index) * mul + add (bit offsets of selects)
Differential tests against the reference evaluator: tests/test_native.py.
"""
import pyslang
from pyslang import ast
from chipctx.compile import case_item_constant, Unsupported, _width, _signed, _const_int, _range

EK, ST, SK = ast.ExpressionKind, ast.StatementKind, ast.SymbolKind

OP = dict(NOP=0, MOV=1, SEXT=2, NOT=3, NEG=4, LNOT=5, RAND=6, ROR=7, RXOR=8, RNAND=9, RNOR=10, RXNOR=11, POPC=12,
          ONEHOT=13, ONEHOT0=14, CLOG2=15, ADD=20, SUB=21, MUL=22, AND=23, OR=24, XOR=25, XNOR=26, EQ=27, NE=28,
          LTU=29, LEU=30, GTU=31, GEU=32, LTS=33, LES=34, GTS=35, GES=36, SHL=37, SHR=38, ASHR=39, DIVU=40,
          MODU=41, DIVS=42, MODS=43, POW=44, LEQV=45, SLICE=50, SLICEI=51, ZERO=52, INS=53, REPL=54, AFF=55,
          IADD=56, LOAD=60, LOADE=61, STORE=62, JMP=70, JZ=71, JNZ=72, FIN=73, LOOPG=74, RAISE=75, INEXACT=76)
globals().update(OP)

_INT32 = (1 << 31) - 1


class C:
    """a compile-time constant operand"""
    __slots__ = ("v", "w")

    def __init__(self, v, w):
        self.v, self.w = v, w


class K:
    """a constant bit offset (registers are plain ints)"""
    __slots__ = ("v",)

    def __init__(self, v):
        self.v = v


def _mask(w):
    return (1 << w) - 1


def _opname(op):
    return str(op).split(".")[-1]


class _Prog:
    def __init__(self, scope):
        self.slots, self.consts, self.code = [], [], []
        self.keys, self.kidx, self.stores, self.affs = [], {}, [], []
        self.cslot = {}
        self.locals = {}             # symbol -> slot
        self.scope = scope           # for compile-time evaluation of constant calls
        self.inlining = []           # functions being inlined (recursion guard)
        self.ret = None              # (return slot, [jump indices to the function's end])
        self.lvref = None            # left side of the compound assignment being lowered

    # --- registers, constants, code ---------------------------------------------------------
    def slot(self, w):
        self.slots.append(max(1, int(w)))
        return len(self.slots) - 1

    def cslot_of(self, v, w):
        w = max(1, int(w))
        v &= _mask(w)
        s = self.cslot.get((w, v))
        if s is None:
            s = self.cslot[(w, v)] = self.slot(w)
            self.consts.append((s, v))
        return s

    def reg(self, x):
        return self.cslot_of(x.v, x.w) if isinstance(x, C) else x

    def wid(self, x):
        return x.w if isinstance(x, C) else self.slots[x]

    def emit(self, op, d=-1, a=-1, b=-1, c=-1):
        self.code.append([op, d, a, b, c])
        return len(self.code) - 1

    def here(self):
        return len(self.code)

    def patch(self, i, target):
        self.code[i][4] = target

    def key(self, name):
        i = self.kidx.get(name)
        if i is None:
            i = self.kidx[name] = len(self.keys)
            self.keys.append(name)
        return i

    def aff(self, mul, add):
        self.affs.append((int(mul), int(add)))
        return len(self.affs) - 1

    def un(self, op, a, w):
        d = self.slot(w)
        self.emit(op, d, self.reg(a))
        return d

    def bin(self, op, a, b, w):
        d = self.slot(w)
        self.emit(op, d, self.reg(a), self.reg(b))
        return d

    def mov(self, a, w):
        return self.un(MOV, a, w)

    def to_index(self, x):
        """an offset operand (K or register holding an int64) -> register"""
        if isinstance(x, K):
            return self.cslot_of(x.v & _mask(64), 64)
        return x

    def result(self):
        flat = [v for ins in self.code for v in ins]
        return (list(self.slots), list(self.consts), flat, list(self.keys), list(self.stores), list(self.affs))

    # --- expressions (compile.py _Fn.ex) ----------------------------------------------------
    def ex(self, x):
        k = x.kind
        w = _width(x.type)
        if k == EK.UnbasedUnsizedIntegerLiteral:
            if w is None:
                raise Unsupported("unsized literal width")
            lv = str(x.literalValue).lower()
            if lv.endswith("1"):
                return C(_mask(w), w)
            if lv.endswith("0"):
                return C(0, w)
            return self.raise_at_run(w)          # 'x / 'z: only an execution that reaches it needs Python
        if k in (EK.IntegerLiteral, EK.RealLiteral, EK.StringLiteral):
            v = _const_int(x.constant)
            if v is None and k == EK.IntegerLiteral:
                try:
                    v = _const_int(pyslang.ConstantValue(x.value))
                except Exception:
                    v = None
            if w is None and k == EK.IntegerLiteral:
                try:
                    w = x.value.bitWidth
                except Exception:
                    w = None
            if w is not None and v is None and k == EK.IntegerLiteral:
                return self.raise_at_run(w)      # x / z digits: only an execution that reaches it needs Python
            if v is None or w is None:
                raise Unsupported("literal")
            return C(v & _mask(w), w)
        if k in (EK.NamedValue, EK.HierarchicalValue):
            s = x.symbol
            if s.kind in (SK.Parameter, SK.EnumValue, SK.Specparam):
                v = _const_int(s.value)
                if v is None or w is None:
                    raise Unsupported("parameter value")
                return C(v & _mask(w), w)
            if s in self.locals:
                return self.locals[s]
            if w is None:
                raise Unsupported("variable without fixed width")
            if getattr(s.type, "isUnpackedArray", False):
                raise Unsupported("whole unpacked array read")
            key = s.hierarchicalPath
            if not key:
                raise Unsupported("no path")
            d = self.slot(w)
            self.emit(LOAD, d, c=self.key(key))
            return d
        if k == EK.LValueReference:
            if self.lvref is None:
                raise Unsupported("lvalue reference outside a compound assignment")
            ref, self.lvref = self.lvref, None
            try:
                return self.ex(ref)
            finally:
                self.lvref = ref
        if w is None:
            raise Unsupported(f"no width for {k}")
        try:
            cv = x.constant
        except Exception:
            cv = None
        if cv is not None:
            v = _const_int(cv)
            if v is not None:
                return C(v & _mask(w), w)
        if k == EK.ElementSelect:
            base = x.value
            if base.kind in (EK.NamedValue, EK.HierarchicalValue) and getattr(base.symbol.type, "isUnpackedArray", False):
                if base.symbol in self.locals:
                    raise Unsupported("local unpacked array")
                idx = self.ex(x.selector)
                d = self.slot(w)
                self.emit(LOADE, d, self.reg(idx), c=self.key(base.symbol.hierarchicalPath))
                return d
            off, ww = self.sel_off(x)
            return self.slice(self.ex(base), off, ww)
        if k == EK.RangeSelect:
            off, ww = self.sel_off(x)
            return self.slice(self.ex(x.value), off, ww)
        if k == EK.MemberAccess:
            try:
                off = x.member.bitOffset
            except Exception:
                raise Unsupported("member offset")
            return self.slice(self.ex(x.value), K(off), w)
        if k == EK.Concatenation:
            parts = []
            for o in x.operands:
                ow = _width(o.type)
                if ow is None:
                    raise Unsupported("concat operand width")
                parts.append((self.ex(o), ow))
            return self.concat(parts, w)
        if k in (EK.SimpleAssignmentPattern, EK.StructuredAssignmentPattern):
            if not getattr(x.type, "isIntegral", False):
                raise Unsupported("unpacked assignment pattern")
            parts = []
            for o in x.elements:
                ow = _width(o.type)
                if ow is None:
                    raise Unsupported("pattern element width")
                parts.append((self.ex(o), ow))
            if sum(ow for _, ow in parts) != w:
                raise Unsupported("pattern width")
            return self.concat(parts, w)
        if k == EK.Replication:
            n = _const_int(x.count.constant) if x.count.constant is not None else None
            iw = _width(x.concat.type)
            if n is None or iw is None or n > _INT32:
                raise Unsupported("replication count")
            inner = self.ex(x.concat)
            d = self.slot(w)
            self.emit(REPL, d, self.reg(inner), c=n)
            return d
        if k == EK.UnaryOp:
            op = _opname(x.op)
            ow = _width(x.operand.type)
            if op in ("Preincrement", "Predecrement", "Postincrement", "Postdecrement"):
                raise Unsupported("increment inside an expression")
            o = self.ex(x.operand)
            table = dict(BitwiseNot=(NOT, w), LogicalNot=(LNOT, w), BitwiseAnd=(RAND, w), BitwiseOr=(ROR, w),
                         BitwiseXor=(RXOR, w), BitwiseNand=(RNAND, w), BitwiseNor=(RNOR, w), BitwiseXnor=(RXNOR, w),
                         Minus=(NEG, w), Plus=(MOV, w))
            if op not in table:
                raise Unsupported(f"unary {op}")
            if ow is None and op not in ("BitwiseNot", "LogicalNot", "Minus", "Plus"):
                raise Unsupported("reduction width")
            opc, rw = table[op]
            return self.un(opc, o, rw)
        if k == EK.BinaryOp:
            return self.binary(x, w)
        if k == EK.ConditionalOp:
            if len(x.conditions) != 1:
                raise Unsupported("multi-condition ?:")
            c = self.ex(x.conditions[0].expr)
            d = self.slot(w)
            j = self.emit(JZ, a=self.reg(c))
            self.emit(MOV, d, self.reg(self.ex(x.left)))
            j2 = self.emit(JMP)
            self.patch(j, self.here())
            self.emit(MOV, d, self.reg(self.ex(x.right)))
            self.patch(j2, self.here())
            return d
        if k == EK.Conversion:
            o = x.operand
            ow = _width(o.type)
            if ow is None:
                raise Unsupported("conversion from non-integral")
            code = self.ex(o)
            if w > ow and _signed(o.type):
                return self.un(SEXT, code, w)
            return self.mov(code, w)
        if k == EK.Call:
            return self.call(x, w)
        if k == EK.Inside:
            return self.inside(x)
        raise Unsupported(f"expression {k}")

    def raise_at_run(self, w):
        """a value replay cannot represent (2-state): executions that get here are handed to Python"""
        self.emit(RAISE)
        return self.slot(w)

    def concat(self, parts, w):
        d = self.slot(w)
        self.emit(ZERO, d)
        sh = 0
        for c, ow in reversed(parts):
            if sh > _INT32:
                raise Unsupported("concat too wide")
            self.emit(INS, d, self.reg(c), c=sh)
            sh += ow
        return d

    def slice(self, base, off, ww):
        d = self.slot(ww)
        b = self.reg(base)
        if isinstance(off, K):
            if -_INT32 <= off.v <= _INT32:
                self.emit(SLICEI, d, b, c=off.v)
            else:
                self.emit(SLICE, d, b, self.to_index(off))
        else:
            self.emit(SLICE, d, b, off)
        return d

    def binary(self, x, w):
        op = _opname(x.op)
        lt, rt = x.left.type, x.right.type
        lw, rw = _width(lt), _width(rt)
        sgn = _signed(lt) and _signed(rt)
        if op in ("LogicalAnd", "LogicalOr", "LogicalImplication"):
            # short-circuit, as Python's `and` / `or` in compile.py
            d = self.slot(w)
            a = self.ex(x.left)
            if op == "LogicalAnd":
                self.emit(MOV, d, self.reg(C(0, 1)))
                j = self.emit(JZ, a=self.reg(a))
            else:
                self.emit(MOV, d, self.reg(C(1, 1)))
                j = self.emit(JZ if op == "LogicalImplication" else JNZ, a=self.reg(a))
            b = self.ex(x.right)
            self.emit(ROR, d, self.reg(b))
            self.patch(j, self.here())
            return d
        a, b = self.ex(x.left), self.ex(x.right)
        arith = dict(Add=ADD, Subtract=SUB, Multiply=MUL, BinaryAnd=AND, BinaryOr=OR, BinaryXor=XOR, BinaryXnor=XNOR)
        if op in arith:
            return self.bin(arith[op], a, b, w)
        if op in ("Equality", "CaseEquality"):
            return self.bin(EQ, a, b, w)
        if op in ("Inequality", "CaseInequality"):
            return self.bin(NE, a, b, w)
        if op == "LogicalEquivalence":
            return self.bin(LEQV, a, b, w)
        cmp = dict(LessThan=(LTU, LTS), LessThanEqual=(LEU, LES), GreaterThan=(GTU, GTS), GreaterThanEqual=(GEU, GES))
        if op in cmp:
            return self.bin(cmp[op][1] if (sgn and lw and rw) else cmp[op][0], a, b, w)
        if op in ("LogicalShiftLeft", "ArithmeticShiftLeft"):
            return self.bin(SHL, a, b, w)
        if op == "LogicalShiftRight":
            return self.bin(SHR, a, b, w)
        if op == "ArithmeticShiftRight":
            return self.bin(ASHR if (_signed(lt) and lw) else SHR, a, b, w)
        if op in ("Divide", "Mod"):
            if sgn and lw and rw:
                return self.bin(DIVS if op == "Divide" else MODS, a, b, w)
            return self.bin(DIVU if op == "Divide" else MODU, a, b, w)
        if op == "Power":
            if sgn:
                raise Unsupported("signed power")
            return self.bin(POW, a, b, w)
        raise Unsupported(f"binary {op}")

    def inside(self, x):
        """`v inside {a, [lo:hi], ...}`: 1 if any item matches (2-state; wildcard bits in constant items)"""
        left = x.left
        lw = _width(left.type)
        if lw is None:
            raise Unsupported("inside operand width")
        sgn = _signed(left.type)
        v = self.reg(self.ex(left))
        d = self.slot(1)
        self.emit(MOV, d, self.reg(C(0, 1)))
        jumps = []
        for it in x.rangeList:
            if it.kind == EK.ValueRange:
                if _width(it.left.type) is None or _width(it.right.type) is None:
                    raise Unsupported("inside range bound")
                s2 = sgn and _signed(it.left.type) and _signed(it.right.type)
                lo, hi = self.ex(it.left), self.ex(it.right)
                t1 = self.bin(GES if s2 else GEU, v, lo, 1)
                t2 = self.bin(LES if s2 else LEU, v, hi, 1)
                t = self.bin(AND, t1, t2, 1)
            else:
                if getattr(it.type, "isUnpackedArray", False) or _width(it.type) is None:
                    raise Unsupported("inside item type")
                cv = None
                try:
                    cv = it.constant
                except Exception:
                    pass
                wild = None
                if cv is not None:
                    from chipctx.dyn import Engine
                    try:
                        iw, iv, xm, zm = Engine._bits(cv)
                        if xm or zm:
                            wild = (iw, iv, xm | zm)
                    except Exception:
                        pass
                if wild is not None:
                    iw, iv, dc = wild
                    ww = max(iw, lw)
                    care = _mask(ww) & ~dc
                    m = self.bin(AND, v, C(care, ww), ww)
                    t = self.bin(EQ, m, C(iv & care, ww), 1)
                else:
                    t = self.bin(EQ, v, self.ex(it), 1)
            jumps.append(self.emit(JNZ, a=t))
        j = self.emit(JMP)
        hit = self.here()
        self.emit(MOV, d, self.reg(C(1, 1)))
        self.patch(j, self.here())
        for i in jumps:
            self.patch(i, hit)
        return d

    def call(self, x, w):
        if x.isSystemCall:
            nm = x.subroutineName
            args = list(x.arguments)
            if nm in ("$signed", "$unsigned") and len(args) == 1:
                aw = _width(args[0].type)
                code = self.ex(args[0])
                if aw and w > aw and nm == "$signed":
                    return self.un(SEXT, code, w)
                return self.mov(code, w)
            if nm == "$countones" and len(args) == 1:
                return self.un(POPC, self.ex(args[0]), w)
            if nm == "$onehot" and len(args) == 1:
                return self.un(ONEHOT, self.ex(args[0]), w)
            if nm == "$onehot0" and len(args) == 1:
                return self.un(ONEHOT0, self.ex(args[0]), w)
            if nm == "$clog2" and len(args) == 1:
                return self.un(CLOG2, self.ex(args[0]), w)
            if nm == "$isunknown":
                return C(0, w)
            raise Unsupported(f"system function {nm}")
        sub = x.subroutine
        if sub is None:
            raise Unsupported("call without subroutine")
        argc = [self.ex(a) for a in x.arguments]
        if argc and all(isinstance(c, C) for c in argc) and self.scope is not None:
            # every argument is a compile-time constant: evaluate the call once, through slang
            try:
                ctx = ast.EvalContext(self.scope, ast.EvalFlags.RequireConstant)
                ctx.pushEmptyFrame()
                v = _const_int(x.eval(ctx))
            except Exception:
                v = None
            if v is not None:
                return C(v & _mask(w), w)
        key = sub.hierarchicalPath or sub.name
        if key in self.inlining:
            raise Unsupported("recursive function")
        formals = list(sub.arguments)
        if len(formals) != len(argc):
            raise Unsupported("argument count")
        for f in formals:
            if _opname(f.direction) != "In":
                raise Unsupported("function with output arguments")
        # inline: arguments by value, RV starts at 0, `return` jumps to the end
        vals = [self.mov(a, _width(f.type) or self.wid(a)) for a, f in zip(argc, formals)]
        saved = {}
        for f, s in zip(formals, vals):
            if _width(f.type) is None:
                raise Unsupported("argument type")
            saved[f] = self.locals.get(f)
            self.locals[f] = s
        rv = getattr(sub, "returnValVar", None)
        rw = _width(sub.returnType) if getattr(sub, "returnType", None) is not None else None
        rs = self.slot(rw or w)
        self.emit(ZERO, rs)
        if rv is not None:
            saved[rv] = self.locals.get(rv)
            self.locals[rv] = rs
        outer_ret = self.ret
        self.ret = (rs, [])
        self.inlining.append(key)
        try:
            self.stmt(sub.body, in_function=True)
            end = self.here()
            for j in self.ret[1]:
                self.patch(j, end)
        finally:
            self.inlining.pop()
            self.ret = outer_ret
            for s, old in saved.items():
                if old is None:
                    self.locals.pop(s, None)
                else:
                    self.locals[s] = old
        return self.mov(rs, w)

    def sel_off(self, x):
        """(offset: int or int64 register, width) of a packed select, from the lowest bit of the value"""
        t = x.value.type
        r = _range(t)
        if r is None:
            raise Unsupported("select on a type without a fixed range")
        left, right = r
        desc = left >= right
        if x.kind == EK.ElementSelect:
            ew = _width(x.type)
            i = self.ex(x.selector)
            mul, add = (ew, -right * ew) if desc else (-ew, right * ew)
            return self.affine(i, mul, add), ew
        tw = _width(t)
        ew = tw // (abs(left - right) + 1) if tw else 1
        sk = _opname(x.selectionKind)
        if sk == "Simple":
            a, b = _const_int(x.left.constant), _const_int(x.right.constant)
            if a is None or b is None:
                raise Unsupported("non-constant part select")
            lo = min(a - right, b - right) if desc else min(right - a, right - b)
            return K(lo * ew), (abs(a - b) + 1) * ew
        wd = _const_int(x.right.constant)
        if wd is None:
            raise Unsupported("indexed part select width")
        a = self.ex(x.left)
        if sk == "IndexedUp":
            mul, add = (1, -right) if desc else (-1, right - wd + 1)
        else:
            mul, add = (1, -wd + 1 - right) if desc else (-1, right)
        return self.affine(a, mul * ew, add * ew), wd * ew

    def affine(self, i, mul, add):
        if isinstance(i, C):
            return K(i.v * mul + add)
        d = self.slot(64)
        self.emit(AFF, d, i, c=self.aff(mul, add))
        return d

    def add_off(self, a, b):
        if isinstance(a, K) and isinstance(b, K):
            return K(a.v + b.v)
        d = self.slot(64)
        self.emit(IADD, d, self.to_index(a), self.to_index(b))
        return d

    # --- lvalues --------------------------------------------------------------------------
    def lv(self, x):
        """((kind, key, index operand | local slot), offset or None, width, root width)"""
        k = x.kind
        if k in (EK.NamedValue, EK.HierarchicalValue):
            s = x.symbol
            w = _width(s.type)
            if w is None:
                raise Unsupported("lvalue width")
            if getattr(s.type, "isUnpackedArray", False):
                raise Unsupported("whole unpacked array write")
            if s in self.locals:
                return ("local", None, self.locals[s]), None, w, w
            key = s.hierarchicalPath or f"local:{id(s)}"
            return ("sig", key, None), None, w, w
        if k == EK.ElementSelect and x.value.kind in (EK.NamedValue, EK.HierarchicalValue) \
                and getattr(x.value.symbol.type, "isUnpackedArray", False):
            ew = _width(x.type)
            if x.value.symbol in self.locals:
                raise Unsupported("local unpacked array")
            idx = self.ex(x.selector)
            return ("elem", x.value.symbol.hierarchicalPath, self.reg(idx)), None, ew, ew
        if k in (EK.ElementSelect, EK.RangeSelect):
            tgt, off0, ww, rootw = self.lv(x.value)
            off, w = self.sel_off(x)
            return tgt, (off if off0 is None else self.add_off(off0, off)), w, rootw
        if k == EK.MemberAccess:
            tgt, off0, ww, rootw = self.lv(x.value)
            off = K(x.member.bitOffset)
            return tgt, (off if off0 is None else self.add_off(off0, off)), _width(x.type), rootw
        raise Unsupported(f"lvalue {k}")

    def store(self, l, val, nb):
        (kind, key, extra), off, w, rootw = self.lv(l)
        if w is None or rootw is None:
            raise Unsupported("store width")
        b = -1 if off is None else self.to_index(off)
        if kind == "local":
            if off is None:
                self.emit(MOV, extra, self.reg(val))
                return
            self.stores.append((2, -1, w, rootw, False, extra))
            self.emit(STORE, -1, self.reg(val), b, len(self.stores) - 1)
            return
        if kind == "sig":
            self.stores.append((0, self.key(key), w, rootw, bool(nb), -1))
            self.emit(STORE, -1, self.reg(val), b, len(self.stores) - 1)
            return
        self.stores.append((1, self.key(key), w, rootw, bool(nb), -1))
        self.emit(STORE, extra, self.reg(val), b, len(self.stores) - 1)

    def nested_unpacked_target(self, l):
        """(array path, outer index) when `l` writes into an element of a multi-dimensional unpacked
        array (arr[i][j] = .., arr[i] = arr[i-1]): the reference evaluator keys such a write by the outer
        element arr[i] and cannot compute it, so it marks that key inexact (Run.assign). Else None."""
        x = l
        while x.kind in (EK.ElementSelect, EK.RangeSelect, EK.MemberAccess):
            v = x.value
            if x.kind == EK.ElementSelect and v.kind in (EK.NamedValue, EK.HierarchicalValue) \
                    and getattr(v.symbol.type, "isUnpackedArray", False):
                if v.symbol in self.locals or not getattr(x.type, "isUnpackedArray", False):
                    return None
                return v.symbol.hierarchicalPath, x.selector
            x = v
        return None

    def whole_unpacked(self, a, nb):
        """dst = src for a whole one-dimensional unpacked array, element by element, exactly the cases
        Run._assign_whole_unpacked handles: another array of the same range, a row arr2d[c] of a
        two-dimensional one, or an assignment pattern ('{a, b} / '{default: v}). False if not one."""
        from chipctx.dyn import Run
        l, r = a.left, a.right
        while r.kind == EK.Conversion:
            r = r.operand
        if a.isCompound or l.kind not in (EK.NamedValue, EK.HierarchicalValue) or l.symbol in self.locals:
            return False
        rng = Run._whole_unpacked(None, l)
        if rng is None:
            return False
        dst = l.symbol.hierarchicalPath
        ew = _width(l.symbol.type.elementType)
        if ew is None:
            raise Unsupported("unpacked element width")
        def put(i, v):
            self.stores.append((0, self.key(f"{dst}[{i}]"), ew, ew, bool(nb), -1))
            self.emit(STORE, -1, self.reg(v), -1, len(self.stores) - 1)
        if r.kind in (EK.SimpleAssignmentPattern, EK.StructuredAssignmentPattern):
            el = list(r.elements)
            t = l.symbol.type.range
            order = list(range(t.left, t.right + 1)) if t.left <= t.right else list(range(t.left, t.right - 1, -1))
            if len(el) != len(order):
                return False
            vals = [self.ex(x) for x in el]                # all read before any write, as Run does
            for i, v in zip(order, vals):
                put(i, v)
            return True
        src = Run._sub_array(r, rng)
        if src is None:
            if r.kind not in (EK.NamedValue, EK.HierarchicalValue) or Run._whole_unpacked(None, r) != rng:
                return False
            src = r.symbol.hierarchicalPath
        vals = []
        for i in rng:
            v = self.slot(ew)
            self.emit(LOAD, v, c=self.key(f"{src}[{i}]"))
            vals.append(v)
        for i, v in zip(rng, vals):
            put(i, v)
        return True

    def assign(self, a, nonblocking=None):
        nb = bool(getattr(a, "isNonBlocking", False)) if nonblocking is None else nonblocking
        l = a.left
        if l.kind in (EK.NamedValue, EK.HierarchicalValue) and self.whole_unpacked(a, nb):
            return
        nu = self.nested_unpacked_target(l) if l.kind != EK.Concatenation else None
        if nu is not None:
            base, sel = nu
            idx = self.ex(sel)
            if isinstance(idx, C):
                self.emit(INEXACT, c=self.key(f"{base}[{idx.v}]"))
            else:
                self.emit(INEXACT, a=idx, c=self.key(base))
            return
        if a.isCompound:
            self.lvref = l
            try:
                rhs = self.ex(a.right)
            finally:
                self.lvref = None
        else:
            rhs = self.ex(a.right)
        if l.kind == EK.Concatenation:
            t = self.reg(rhs)
            widths = [_width(o.type) for o in l.operands]
            if None in widths:
                raise Unsupported("concat lvalue width")
            sh = sum(widths)
            for o, ow in zip(l.operands, widths):
                sh -= ow
                self.store(o, self.slice(t, K(sh), ow), nb)
            return
        self.store(l, rhs, nb)

    def incdec(self, x):
        op = _opname(x.op)
        w = _width(x.operand.type)
        if w is None:
            raise Unsupported("increment width")
        cur = self.ex(x.operand)
        v = self.bin(ADD if "increment" in op else SUB, cur, C(1, w), w)
        self.store(x.operand, v, False)

    def is_incdec(self, x):
        return x.kind == EK.UnaryOp and _opname(x.op) in ("Preincrement", "Predecrement", "Postincrement", "Postdecrement")

    # --- statements -----------------------------------------------------------------------
    def stmt(self, st, in_function=False):
        k = st.kind
        if k == ST.List:
            for s in st.list:
                self.stmt(s, in_function)
        elif k == ST.Block:
            self.stmt(st.body, in_function)
        elif k == ST.Timed:
            self.stmt(st.stmt, in_function)
        elif k == ST.ExpressionStatement:
            x = st.expr
            if x.kind == EK.Assignment:
                self.assign(x)
            elif self.is_incdec(x):
                self.incdec(x)
            elif x.kind == EK.Call and x.isSystemCall:
                if x.subroutineName in ("$finish", "$stop", "$fatal"):
                    self.emit(FIN)
            else:
                raise Unsupported("expression statement")
        elif k == ST.Conditional:
            if len(st.conditions) != 1:
                raise Unsupported("multi-condition if")
            c = self.ex(st.conditions[0].expr)
            j = self.emit(JZ, a=self.reg(c))
            self.stmt(st.ifTrue, in_function)
            if st.ifFalse is not None:
                j2 = self.emit(JMP)
                self.patch(j, self.here())
                self.stmt(st.ifFalse, in_function)
                self.patch(j2, self.here())
            else:
                self.patch(j, self.here())
        elif k == ST.Case:
            self.case(st, in_function)
        elif k == ST.VariableDeclaration:
            s = st.symbol
            w = _width(s.type)
            if w is None or getattr(s.type, "isUnpackedArray", False):
                raise Unsupported("local variable type")
            init = getattr(s, "initializer", None)
            v = self.slot(w)
            self.emit(MOV, v, self.reg(self.ex(init) if init is not None else C(0, w)))
            self.locals[s] = v
        elif k == ST.ForLoop:
            for v in (st.loopVars or []):
                w = _width(v.type)
                if w is None:
                    raise Unsupported("loop variable type")
                s = self.slot(w)
                self.locals[v] = s
                self.emit(MOV, s, self.reg(self.ex(v.initializer)))
            for x in (st.initializers or []):
                if x.kind != EK.Assignment:
                    raise Unsupported("for initializer")
                self.assign(x, nonblocking=False)
            g = self.slot(64)
            self.emit(ZERO, g)
            top = self.here()
            jend = None
            if st.stopExpr is not None:
                jend = self.emit(JZ, a=self.reg(self.ex(st.stopExpr)))
            self.stmt(st.body, in_function)
            for x in (st.steps or []):
                if x.kind == EK.Assignment:
                    self.assign(x, nonblocking=False)
                elif self.is_incdec(x):
                    self.incdec(x)
                else:
                    raise Unsupported("for step")
            self.emit(LOOPG, g, c=4096)
            self.emit(JMP, c=top)
            if jend is not None:
                self.patch(jend, self.here())
        elif k == ST.Return and in_function:
            rs, jumps = self.ret
            if st.expr is not None:
                self.emit(MOV, rs, self.reg(self.ex(st.expr)))
            jumps.append(self.emit(JMP))
        elif k in (ST.Empty, ST.ImmediateAssertion, ST.ConcurrentAssertion, ST.ProceduralChecker):
            pass
        else:
            raise Unsupported(f"statement {k}")

    def case(self, st, in_function):
        cond = _opname(st.condition)
        if cond == "Inside":
            raise Unsupported("case inside")
        sel = self.reg(self.ex(st.expr))
        sw = self.slots[sel]
        ends = []
        for it in st.items:
            body_jumps = []
            for x in it.expressions:
                if cond in ("WildcardJustZ", "WildcardXOrZ"):
                    from chipctx.dyn import Engine
                    cv = case_item_constant(x)
                    if cv is None:
                        raise Unsupported("casez/casex with a non-constant item")
                    w, v, xm, zm = Engine._bits(cv)
                    dc = zm | (xm if cond == "WildcardXOrZ" else 0)
                    if xm and cond == "WildcardJustZ":
                        raise Unsupported("casez item with x bits")
                    ww = max(w, _width(st.expr.type) or w)
                    care = _mask(ww) & ~dc
                    m = self.bin(AND, sel, C(care, ww), ww)
                    t = self.bin(EQ, m, C(v & care, ww), 1)
                else:
                    t = self.bin(EQ, sel, self.ex(x), 1)
                body_jumps.append(self.emit(JNZ, a=t))
            skip = self.emit(JMP)
            for j in body_jumps:
                self.patch(j, self.here())
            self.stmt(it.stmt, in_function)
            ends.append(self.emit(JMP))
            self.patch(skip, self.here())
        if st.defaultCase is not None:
            self.stmt(st.defaultCase, in_function)
        for j in ends:
            self.patch(j, self.here())


def lower_unit(engine, uid):
    """IR program for unit `uid` of a chipctx.dyn.Engine; raises Unsupported"""
    u = engine.units[uid]
    t = u["t"]
    f = _Prog(u.get("sym"))
    kind = t[0]
    if kind == "proc":
        f.stmt(t[1].body)
    elif kind == "assign":
        f.assign(t[1].assignment, nonblocking=False)
    elif kind == "netinit":
        m, init = t[1], t[2]
        w = _width(m.type)
        if w is None:
            raise Unsupported("netinit width")
        f.stores.append((0, f.key(m.hierarchicalPath), w, w, False, -1))
        f.emit(STORE, -1, f.reg(f.ex(init)), -1, len(f.stores) - 1)
    elif kind == "port":
        _, direction, isym, x = t
        from chipctx.dyn import Run
        rng = Run._whole_unpacked(isym, x)
        if rng is not None:
            # a whole unpacked array connected to a port: element by element (Run.execute)
            src, dst = (x.symbol.hierarchicalPath, isym.hierarchicalPath) if direction == "In" else \
                (isym.hierarchicalPath, x.symbol.hierarchicalPath)
            try:
                ws, wd = _width(x.symbol.type.elementType), _width(isym.type.elementType)
            except Exception:
                raise Unsupported("port element type")
            if ws is None or ws != wd:
                raise Unsupported("port element width")
            for i in rng:
                v = f.slot(ws)
                f.emit(LOAD, v, c=f.key(f"{src}[{i}]"))
                f.stores.append((0, f.key(f"{dst}[{i}]"), ws, ws, False, -1))
                f.emit(STORE, -1, v, -1, len(f.stores) - 1)
            return f.result()
        w = _width(isym.type)
        if w is None or getattr(isym.type, "isUnpackedArray", False):
            raise Unsupported("port type")
        if direction == "In":
            f.stores.append((0, f.key(isym.hierarchicalPath), w, w, False, -1))
            f.emit(STORE, -1, f.reg(f.ex(x)), -1, len(f.stores) - 1)
        else:
            tgt = x.left if x.kind == EK.Assignment else x
            v = f.slot(w)
            f.emit(LOAD, v, c=f.key(isym.hierarchicalPath))
            if tgt.kind == EK.Concatenation:
                widths = [_width(o.type) for o in tgt.operands]
                if None in widths:
                    raise Unsupported("concat port width")
                sh = sum(widths)
                for o, ow in zip(tgt.operands, widths):
                    sh -= ow
                    f.store(o, f.slice(v, K(sh), ow), False)
            else:
                f.store(tgt, v, False)
    else:
        raise Unsupported(f"unit kind {kind}")
    return f.result()
