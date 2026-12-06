"""Compiled replay: each replayable unit (always block, continuous assignment, port binding) is
translated once into a Python function over plain integers, instead of being re-evaluated through
slang's constant evaluator on every edge.

Semantics are those of chipctx.dyn.Run (the reference implementation), restricted to what is used
in replay: the values written, which keys were written, and whether $finish ran. Values are
2-state integers. Anything outside the supported subset raises Unsupported, at compile time (the
unit always uses Run) or at run time (that execution falls back to Run): X/Z values, division by
zero, out-of-range selects, constructs not listed below.

Supported: blocking / nonblocking assignments to whole variables, packed selects (bit, part,
indexed part, struct member, nested), unpacked-array elements (whole or partially written),
concatenation targets; if / else, case / casez / casex (constant wildcards), for loops, block-local
variables, $finish; expressions: literals, parameters, enum values, variables, hierarchical
references, element / range / member selects, concatenation, replication, unary and binary
operators (signed where the operand types are signed), ?:, conversions, $signed / $unsigned /
$countones / $onehot / $onehot0 / $clog2, and calls of user functions whose bodies are in the subset.
Differential tests against Run: tests/test_compile.py.
"""
import pyslang
from pyslang import ast

EK, ST, SK = ast.ExpressionKind, ast.StatementKind, ast.SymbolKind


def case_item_constant(x):
    """the constant of a casez/casex item: slang leaves .constant unset in function bodies, where the
    item is still a literal"""
    if x.constant is not None:
        return x.constant
    if x.kind == ast.ExpressionKind.IntegerLiteral:
        return pyslang.ConstantValue(x.value)
    return None

class Unsupported(Exception):
    pass


class IntVal:
    """A 2-state value of known width; what compiled units produce (cheaper than ConstantValue)."""
    __slots__ = ("w", "v")

    def __init__(self, w, v):
        self.w, self.v = w, v

    def __str__(self):
        return f"{self.w}'h{self.v:x}"

    __repr__ = __str__

    def to_cv(self):
        return pyslang.ConstantValue(pyslang.SVInt(f"{self.w}'h{self.v:x}"))


def _width(t):
    try:
        w = t.bitWidth
        return w if w else None
    except Exception:
        return None


def _signed(t):
    try:
        return bool(t.isSigned)
    except Exception:
        return False


def _const_int(cv):
    """int of a slang ConstantValue that has no X/Z bits, else None."""
    from chipctx.dyn import Engine
    if cv is None:
        return None
    try:
        w, v, x, z = Engine._bits(cv)
    except Exception:
        return None
    if x or z:
        return None
    return v


def _range(t):
    for tt in (t, getattr(t, "canonicalType", None)):     # a typedef (e.g. an enum alias) has none itself
        if tt is None:
            continue
        try:
            r = tt.getFixedRange() if hasattr(tt, "getFixedRange") else tt.range
            return r.left, r.right
        except Exception:
            continue
    return None


class _Fn:
    """Code generation for one unit (or one user function)."""

    def __init__(self, comp, inst):
        self.c, self.inst = comp, inst
        self.lines = []
        self.n = 0
        self.consts = {}            # name -> python object referenced by the generated code
        self.declared = set()       # keys of block-local variables (not outputs)
        self.locals = {}            # function-local symbols -> python variable names
        self.scope = None           # a symbol in the unit's scope, for compile-time evaluation

    # --- helpers ------------------------------------------------------------------------
    def tmp(self):
        self.n += 1
        return f"t{self.n}"

    def const(self, obj):
        name = f"K{len(self.consts)}"
        self.consts[name] = obj
        return name

    def emit(self, ind, s):
        self.lines.append("    " * ind + s)

    @staticmethod
    def mask(w):
        return (1 << w) - 1

    def sext(self, code, w_from, w_to):
        """sign-extend a w_from-bit pattern to w_to bits"""
        if w_to <= w_from:
            return f"(({code}) & {self.mask(w_to)})"
        sb = 1 << (w_from - 1)
        return f"(((({code}) ^ {sb}) - {sb}) & {self.mask(w_to)})"

    def as_signed(self, code, w):
        sb = 1 << (w - 1)
        return f"((({code}) ^ {sb}) - {sb})"

    # --- expressions ----------------------------------------------------------------------
    def ex(self, x):
        """python expression (int, masked to the expression's width) for slang expression x"""
        k = x.kind
        w = _width(x.type)
        if k == EK.UnbasedUnsizedIntegerLiteral:            # '0 / '1 fill the context width
            if w is None:
                raise Unsupported("unsized literal width")
            lv = str(x.literalValue).lower()
            if lv.endswith("1"):
                return str(self.mask(w))
            if lv.endswith("0"):
                return "0"
            raise Unsupported("'x / 'z literal")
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
            if v is None or w is None:
                raise Unsupported(f"literal {str(x.syntax).strip()[:30] if x.syntax else k}")
            return str(v & self.mask(w))
        if k in (EK.NamedValue, EK.HierarchicalValue):
            s = x.symbol
            if s.kind in (SK.Parameter, SK.EnumValue, SK.Specparam):
                v = _const_int(s.value)
                if v is None or w is None:
                    raise Unsupported("parameter value")
                return str(v & self.mask(w))
            if s in self.locals:
                return self.locals[s]
            if w is None:
                raise Unsupported("variable without fixed width")
            try:
                if s.type.isUnpackedArray:
                    raise Unsupported("whole unpacked array read")
            except Unsupported:
                raise
            except Exception:
                pass
            key = s.hierarchicalPath
            if not key:
                raise Unsupported("no path")
            return f"G({self.const(key)}, {w})"
        if w is None:
            raise Unsupported(f"no width for {k}")
        # anything slang folded to a constant (and that is not a variable read)
        try:
            cv = x.constant
        except Exception:
            cv = None
        if cv is not None:
            v = _const_int(cv)
            if v is not None:
                return str(v & self.mask(w))
        if k == EK.ElementSelect:
            base = x.value
            if base.kind in (EK.NamedValue, EK.HierarchicalValue) and getattr(base.symbol.type, "isUnpackedArray", False):
                if base.symbol in self.locals:
                    raise Unsupported("local unpacked array")
                idx = self.ex(x.selector)
                return f"GE({self.const(base.symbol.hierarchicalPath)}, {idx}, {w})"
            off, ww = self.sel_off(x)
            return f"(({self.ex(base)} >> ({off})) & {self.mask(ww)})"
        if k == EK.RangeSelect:
            off, ww = self.sel_off(x)
            return f"(({self.ex(x.value)} >> ({off})) & {self.mask(ww)})"
        if k == EK.MemberAccess:
            try:
                off = x.member.bitOffset
            except Exception:
                raise Unsupported("member offset")
            return f"(({self.ex(x.value)} >> {off}) & {self.mask(w)})"
        if k == EK.Concatenation:
            parts = []
            for o in x.operands:
                ow = _width(o.type)
                if ow is None:
                    raise Unsupported("concat operand width")
                parts.append((self.ex(o), ow))
            code, sh = "0", 0
            for c, ow in reversed(parts):
                code = f"({code} | (({c}) << {sh}))" if sh else f"({c})"
                sh += ow
            return f"(({code}) & {self.mask(w)})"
        if k == EK.Replication:
            n = _const_int(x.count.constant) if x.count.constant is not None else None
            iw = _width(x.concat.type)
            if n is None or iw is None:
                raise Unsupported("replication count")
            inner = self.ex(x.concat)
            t = self.tmp()
            return f"(lambda {t}: sum({t} << ({iw} * i) for i in range({n})))({inner})"
        if k == EK.UnaryOp:
            op = str(x.op).split(".")[-1]
            ow = _width(x.operand.type)
            o = self.ex(x.operand)
            m = self.mask(ow) if ow else None
            if op == "BitwiseNot":
                return f"((~({o})) & {self.mask(w)})"
            if op == "LogicalNot":
                return f"int(({o}) == 0)"
            if op == "BitwiseAnd":
                return f"int(({o}) == {m})"
            if op == "BitwiseOr":
                return f"int(({o}) != 0)"
            if op == "BitwiseXor":
                return f"(bin({o}).count('1') & 1)"
            if op == "BitwiseNand":
                return f"int(({o}) != {m})"
            if op == "BitwiseNor":
                return f"int(({o}) == 0)"
            if op == "BitwiseXnor":
                return f"(1 - (bin({o}).count('1') & 1))"
            if op == "Minus":
                return f"((-({o})) & {self.mask(w)})"
            if op == "Plus":
                return f"(({o}) & {self.mask(w)})"
            raise Unsupported(f"unary {op}")
        if k == EK.BinaryOp:
            op = str(x.op).split(".")[-1]
            lt, rt = x.left.type, x.right.type
            lw, rw = _width(lt), _width(rt)
            a, b = self.ex(x.left), self.ex(x.right)
            M = self.mask(w)
            sgn = _signed(lt) and _signed(rt)
            arith = {"Add": "+", "Subtract": "-", "Multiply": "*", "BinaryAnd": "&", "BinaryOr": "|", "BinaryXor": "^"}
            if op in arith:
                return f"((({a}) {arith[op]} ({b})) & {M})"
            if op == "BinaryXnor":
                return f"((~(({a}) ^ ({b}))) & {M})"
            if op in ("Equality", "CaseEquality"):
                return f"int(({a}) == ({b}))"
            if op in ("Inequality", "CaseInequality"):
                return f"int(({a}) != ({b}))"
            if op in ("LogicalAnd", "LogicalOr"):
                return f"int(bool({a}) {'and' if op == 'LogicalAnd' else 'or'} bool({b}))"
            if op == "LogicalImplication":
                return f"int((not ({a})) or bool({b}))"
            if op == "LogicalEquivalence":
                return f"int(bool({a}) == bool({b}))"
            cmp = {"LessThan": "<", "LessThanEqual": "<=", "GreaterThan": ">", "GreaterThanEqual": ">="}
            if op in cmp:
                if sgn and lw and rw:
                    return f"int({self.as_signed(a, lw)} {cmp[op]} {self.as_signed(b, rw)})"
                return f"int(({a}) {cmp[op]} ({b}))"
            if op in ("LogicalShiftLeft", "ArithmeticShiftLeft"):
                return f"((({a}) << ({b})) & {M})" if True else ""
            if op == "LogicalShiftRight":
                return f"(({a}) >> ({b}))"
            if op == "ArithmeticShiftRight":
                if _signed(lt) and lw:
                    return f"(({self.as_signed(a, lw)} >> ({b})) & {M})"
                return f"(({a}) >> ({b}))"
            if op in ("Divide", "Mod"):
                if sgn and lw and rw:
                    fn = "SDIV" if op == "Divide" else "SMOD"
                    return f"({fn}({self.as_signed(a, lw)}, {self.as_signed(b, rw)}) & {M})"
                return f"(({'UDIV' if op == 'Divide' else 'UMOD'})(({a}), ({b})) & {M})"
            if op == "Power":
                return f"(pow(({a}), ({b}), {1 << w}) & {M})" if not sgn else self._unsup("signed power")
            raise Unsupported(f"binary {op}")
        if k == EK.ConditionalOp:
            if len(x.conditions) != 1:
                raise Unsupported("multi-condition ?:")
            c = self.ex(x.conditions[0].expr)
            return f"(({self.ex(x.left)}) if ({c}) else ({self.ex(x.right)}))"
        if k == EK.Conversion:
            o = x.operand
            ow = _width(o.type)
            if ow is None:
                raise Unsupported("conversion from non-integral")
            code = self.ex(o)
            if w > ow and _signed(o.type):
                return self.sext(code, ow, w)
            return f"(({code}) & {self.mask(w)})"
        if k == EK.Call:
            return self.call(x, w)
        raise Unsupported(f"expression {k}")

    def _unsup(self, what):
        raise Unsupported(what)

    def call(self, x, w):
        if x.isSystemCall:
            nm = x.subroutineName
            args = list(x.arguments)
            if nm in ("$signed", "$unsigned") and len(args) == 1:
                aw = _width(args[0].type)
                code = self.ex(args[0])
                if aw and w > aw and nm == "$signed":
                    return self.sext(code, aw, w)
                return f"(({code}) & {self.mask(w)})"
            if nm == "$countones" and len(args) == 1:
                return f"(bin({self.ex(args[0])}).count('1') & {self.mask(w)})"
            if nm == "$onehot" and len(args) == 1:
                return f"int(bin({self.ex(args[0])}).count('1') == 1)"
            if nm == "$onehot0" and len(args) == 1:
                return f"int(bin({self.ex(args[0])}).count('1') <= 1)"
            if nm == "$clog2" and len(args) == 1:
                return f"((lambda v: (v - 1).bit_length() if v > 1 else 0)({self.ex(args[0])}) & {self.mask(w)})"
            if nm == "$isunknown":
                return "0"
            raise Unsupported(f"system function {nm}")
        sub = x.subroutine
        if sub is None:
            raise Unsupported("call without subroutine")
        argc = [self.ex(a) for a in x.arguments]
        if all(c.isdigit() for c in argc) and self.scope is not None:
            # every argument is a compile-time constant: evaluate the call once, through slang
            try:
                ctx = ast.EvalContext(self.scope, ast.EvalFlags.RequireConstant)
                ctx.pushEmptyFrame()
                v = _const_int(x.eval(ctx))
            except Exception:
                v = None
            if v is not None:
                return str(v & self.mask(w))
        fname = self.c.function(sub)
        args = []
        for a, f in zip(x.arguments, sub.arguments):
            if str(f.direction).split(".")[-1] != "In":
                raise Unsupported("function with output arguments")
            args.append(self.ex(a))
        return f"({fname}(G, GE, CUR, EK, L, N, WD, FIN{''.join(', ' + x for x in args)}) & {self.mask(w)})"

    def sel_off(self, x):
        """(python offset expression, width) of a packed ElementSelect / RangeSelect relative to the
        lowest bit of the selected value"""
        t = x.value.type
        r = _range(t)
        if r is None:
            raise Unsupported("select on a type without a fixed range")
        left, right = r
        desc = left >= right
        if x.kind == EK.ElementSelect:
            ew = _width(x.type)
            i = self.ex(x.selector)
            pos = f"(({i}) - {right})" if desc else f"({right} - ({i}))"
            return f"({pos} * {ew})", ew
        # element width: 1 for a plain vector, the sub-array width for packed multidimensional arrays
        tw = _width(t)
        ew = tw // (abs(left - right) + 1) if tw else 1
        sk = str(x.selectionKind).split(".")[-1]
        if sk == "Simple":
            a, b = _const_int(x.left.constant), _const_int(x.right.constant)
            if a is None or b is None:
                raise Unsupported("non-constant part select")
            lo = min(a - right, b - right) if desc else min(right - a, right - b)
            return str(lo * ew), (abs(a - b) + 1) * ew
        wd = _const_int(x.right.constant)
        if wd is None:
            raise Unsupported("indexed part select width")
        a = self.ex(x.left)
        if sk == "IndexedUp":
            lo = f"(({a}) - {right})" if desc else f"({right} - (({a}) + {wd} - 1))"
        else:
            lo = f"(({a}) - {wd} + 1 - {right})" if desc else f"({right} - ({a}))"
        return (f"(({lo}) * {ew})" if ew != 1 else lo), wd * ew

    # --- lvalues --------------------------------------------------------------------------
    def lv(self, x):
        """(key code, key is dynamic?, offset code or None, width, root width) for an lvalue"""
        k = x.kind
        if k in (EK.NamedValue, EK.HierarchicalValue):
            s = x.symbol
            w = _width(s.type)
            if w is None:
                raise Unsupported("lvalue width")
            if getattr(s.type, "isUnpackedArray", False):
                raise Unsupported("whole unpacked array write")
            if s in self.locals:
                return ("LOCAL", self.locals[s]), None, w, w
            key = s.hierarchicalPath or f"local:{id(s)}"
            return (self.const(key), False), None, w, w
        if k == EK.ElementSelect and x.value.kind in (EK.NamedValue, EK.HierarchicalValue) \
                and getattr(x.value.symbol.type, "isUnpackedArray", False):
            ew = _width(x.type)
            idx = self.ex(x.selector)
            return (f"EK({self.const(x.value.symbol.hierarchicalPath)}, {idx})", True), None, ew, ew
        if k in (EK.ElementSelect, EK.RangeSelect):
            key, off0, ww, rootw = self.lv(x.value)
            off, w = self.sel_off(x)
            total = off if off0 is None else f"(({off0}) + ({off}))"
            return key, total, w, rootw
        if k == EK.MemberAccess:
            key, off0, ww, rootw = self.lv(x.value)
            off = str(x.member.bitOffset)
            return key, (off if off0 is None else f"(({off0}) + {off})"), _width(x.type), rootw
        raise Unsupported(f"lvalue {k}")

    def assign(self, ind, a, nonblocking=None):
        if a.isCompound:
            raise Unsupported("compound assignment")
        nb = bool(getattr(a, "isNonBlocking", False)) if nonblocking is None else nonblocking
        l = a.left
        rhs = self.ex(a.right)
        if l.kind == EK.Concatenation:
            t = self.tmp()
            self.emit(ind, f"{t} = {rhs}")
            widths = [_width(o.type) for o in l.operands]
            if None in widths:
                raise Unsupported("concat lvalue width")
            sh = sum(widths)
            for o, ow in zip(l.operands, widths):
                sh -= ow
                self.store(ind, o, f"(({t} >> {sh}) & {self.mask(ow)})", nb)
            return
        self.store(ind, l, rhs, nb)

    def store(self, ind, l, val, nb):
        (key, dyn), off, w, rootw = self.lv(l)
        if key == "LOCAL":
            var = dyn
            if off is None:
                self.emit(ind, f"{var} = ({val}) & {self.mask(w)}")
            else:
                o = self.tmp(); self.emit(ind, f"{o} = {off}")
                self.emit(ind, f"if {o} < 0 or {o} + {w} > {rootw}: raise UNS")
                self.emit(ind, f"{var} = ({var} & ~({self.mask(w)} << {o})) | ((({val}) & {self.mask(w)}) << {o})")
            return
        kv = self.tmp()
        self.emit(ind, f"{kv} = {key}")
        if off is None:
            self.emit(ind, f"{'N' if nb else 'L'}[{kv}] = ({val}) & {self.mask(w)}; WD[{kv}] = {w}")
            return
        o = self.tmp()
        self.emit(ind, f"{o} = {off}")
        self.emit(ind, f"if {o} < 0 or {o} + {w} > {rootw}: raise UNS")
        if nb:
            base = f"(N[{kv}] if {kv} in N else CUR({kv}, {rootw}))"
            tgt = "N"
        else:
            base = f"CUR({kv}, {rootw})"
            tgt = "L"
        self.emit(ind, f"{tgt}[{kv}] = ({base} & ~({self.mask(w)} << {o})) | ((({val}) & {self.mask(w)}) << {o}); WD[{kv}] = {rootw}")

    # --- statements ------------------------------------------------------------------------
    def stmt(self, ind, st, in_function=False):
        k = st.kind
        if k == ST.List:
            if not len(st.list):
                self.emit(ind, "pass")
            for s in st.list:
                self.stmt(ind, s, in_function)
        elif k == ST.Block:
            self.stmt(ind, st.body, in_function)
        elif k == ST.Timed:
            self.stmt(ind, st.stmt, in_function)
        elif k == ST.ExpressionStatement:
            x = st.expr
            if x.kind == EK.Assignment:
                self.assign(ind, x)
            elif x.kind == EK.Call and x.isSystemCall:
                if x.subroutineName in ("$finish", "$stop", "$fatal"):
                    self.emit(ind, "FIN[0] = True")
                else:
                    self.emit(ind, "pass")
            else:
                raise Unsupported("expression statement")
        elif k == ST.Conditional:
            if len(st.conditions) != 1:
                raise Unsupported("multi-condition if")
            self.emit(ind, f"if {self.ex(st.conditions[0].expr)}:")
            self.stmt(ind + 1, st.ifTrue, in_function)
            if self.lines[-1].strip().endswith(":"):
                self.emit(ind + 1, "pass")
            if st.ifFalse is not None:
                self.emit(ind, "else:")
                self.stmt(ind + 1, st.ifFalse, in_function)
                if self.lines[-1].strip() == "else:":
                    self.emit(ind + 1, "pass")
        elif k == ST.Case:
            self.case(ind, st, in_function)
        elif k == ST.VariableDeclaration:
            s = st.symbol
            w = _width(s.type)
            if w is None or getattr(s.type, "isUnpackedArray", False):
                raise Unsupported("local variable type")
            var = f"v{len(self.locals)}"
            self.locals[s] = var
            init = getattr(s, "initializer", None)
            self.emit(ind, f"{var} = {self.ex(init) if init is not None else '0'}")
        elif k == ST.ForLoop:
            for v in (st.loopVars or []):
                w = _width(v.type)
                if w is None:
                    raise Unsupported("loop variable type")
                var = f"v{len(self.locals)}"
                self.locals[v] = var
                self.emit(ind, f"{var} = {self.ex(v.initializer)}")
            for x in (st.initializers or []):
                if x.kind != EK.Assignment:
                    raise Unsupported("for initializer")
                self.assign(ind, x, nonblocking=False)
            g = self.tmp()
            self.emit(ind, f"{g} = 0")
            self.emit(ind, "while True:")
            if st.stopExpr is not None:
                self.emit(ind + 1, f"if not ({self.ex(st.stopExpr)}): break")
            self.stmt(ind + 1, st.body, in_function)
            for x in (st.steps or []):
                if x.kind != EK.Assignment:
                    raise Unsupported("for step")
                self.assign(ind + 1, x, nonblocking=False)
            self.emit(ind + 1, f"{g} += 1")
            self.emit(ind + 1, f"if {g} > 4096: raise UNS")
        elif k == ST.Return and in_function:
            self.emit(ind, f"return {self.ex(st.expr)}" if st.expr is not None else "return RET[0]")
        elif k in (ST.Empty, ST.ImmediateAssertion, ST.ConcurrentAssertion, ST.ProceduralChecker):
            self.emit(ind, "pass")
        else:
            raise Unsupported(f"statement {k}")

    def case(self, ind, st, in_function):
        cond = str(st.condition).split(".")[-1]
        if cond == "Inside":
            raise Unsupported("case inside")
        sel = self.tmp()
        self.emit(ind, f"{sel} = {self.ex(st.expr)}")
        first = True
        for it in st.items:
            tests = []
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
                    care = self.mask(max(w, _width(st.expr.type) or w)) & ~dc
                    tests.append(f"(({sel}) & {care}) == {v & care}")
                else:
                    tests.append(f"({sel}) == ({self.ex(x)})")
            self.emit(ind, f"{'if' if first else 'elif'} {' or '.join(tests) or 'False'}:")
            first = False
            n0 = len(self.lines)
            self.stmt(ind + 1, it.stmt, in_function)
            if len(self.lines) == n0:
                self.emit(ind + 1, "pass")
        if st.defaultCase is not None:
            if first:
                self.stmt(ind, st.defaultCase, in_function)
            else:
                self.emit(ind, "else:")
                n0 = len(self.lines)
                self.stmt(ind + 1, st.defaultCase, in_function)
                if len(self.lines) == n0:
                    self.emit(ind + 1, "pass")


class Compiler:
    """Per-engine cache of compiled units and functions."""

    def __init__(self, engine):
        self.e = engine
        self.units = {}
        self.funcs = {}             # subroutine path -> (python name, code object globals entry)
        self.fn_globals = {}
        self.fn_reasons = {}
        self.stats = {"compiled": 0, "unsupported": 0}
        self.reasons = {}

    def function(self, sub):
        key = sub.hierarchicalPath or sub.name
        if key in self.funcs:
            if self.funcs[key] is None:
                raise Unsupported("recursive or unsupported function")
            return self.funcs[key]
        self.funcs[key] = None
        try:
            return self._function(sub, key)
        except Unsupported as ex:
            self.fn_reasons[key] = str(ex)
            raise Unsupported(f"function {sub.name}: {ex}")

    def _function(self, sub, key):
        f = _Fn(self, key)
        args = list(sub.arguments)
        names = []
        for a in args:
            var = f"v{len(f.locals)}"
            f.locals[a] = var
            names.append(var)
        rv = getattr(sub, "returnValVar", None)
        if rv is not None:
            f.locals[rv] = "RV"
        f.emit(1, "RV = 0")
        body = sub.body
        f.stmt(1, body, in_function=True)
        f.emit(1, "return RV")
        name = f"F{len(self.fn_globals)}"
        src = f"def {name}(G, GE, CUR, EK, L, N, WD, FIN{''.join(', ' + n for n in names)}):\n" + "\n".join(
            l.replace("RET[0]", "RV") for l in f.lines)
        g = self._globals(f)
        exec(compile(src, f"<fn {key}>", "exec"), g)
        self.fn_globals[name] = g[name]
        self.funcs[key] = name
        return name

    def _globals(self, f):
        from chipctx.dyn import Engine   # noqa: F401
        g = dict(f.consts)
        g.update(self.fn_globals)
        g.update(UNS=Unsupported, UDIV=_udiv, UMOD=_umod, SDIV=_sdiv, SMOD=_smod)
        return g

    def unit(self, uid):
        if uid in self.units:
            return self.units[uid]
        fn = None
        try:
            fn = self._compile(uid)
            self.stats["compiled"] += 1
        except Unsupported as ex:
            self.stats["unsupported"] += 1
            self.reasons[uid] = str(ex)
        except Exception as ex:
            self.stats["unsupported"] += 1
            self.reasons[uid] = f"error: {ex}"
        self.units[uid] = fn
        return fn

    def _compile(self, uid):
        u = self.e.units[uid]
        t = u["t"]
        f = _Fn(self, u["inst"])
        f.scope = u.get("sym")
        kind = t[0]
        if kind == "proc":
            f.stmt(1, t[1].body)
        elif kind == "assign":
            f.assign(1, t[1].assignment, nonblocking=False)
        elif kind == "netinit":
            m, init = t[1], t[2]
            w = _width(m.type)
            if w is None:
                raise Unsupported("netinit width")
            f.emit(1, f"L[{f.const(m.hierarchicalPath)}] = ({f.ex(init)}) & {f.mask(w)}; WD[{f.const(m.hierarchicalPath)}] = {w}")
        elif kind == "port":
            _, direction, isym, x = t
            if direction == "In":
                w = _width(isym.type)
                if w is None or getattr(isym.type, "isUnpackedArray", False):
                    raise Unsupported("port type")
                kc = f.const(isym.hierarchicalPath)
                f.emit(1, f"L[{kc}] = ({f.ex(x)}) & {f.mask(w)}; WD[{kc}] = {w}")
            else:
                w = _width(isym.type)
                if w is None or getattr(isym.type, "isUnpackedArray", False):
                    raise Unsupported("port type")
                tgt = x.left if x.kind == EK.Assignment else x
                if tgt.kind == EK.Concatenation:
                    t2 = f.tmp()
                    f.emit(1, f"{t2} = G({f.const(isym.hierarchicalPath)}, {w})")
                    widths = [_width(o.type) for o in tgt.operands]
                    if None in widths:
                        raise Unsupported("concat port width")
                    sh = sum(widths)
                    for o, ow in zip(tgt.operands, widths):
                        sh -= ow
                        f.store(1, o, f"(({t2} >> {sh}) & {f.mask(ow)})", False)
                else:
                    f.store(1, tgt, f"G({f.const(isym.hierarchicalPath)}, {w})", False)
        else:
            raise Unsupported(f"unit kind {kind}")
        if not f.lines:
            f.emit(1, "pass")
        src = "def U(G, GE, CUR, EK, L, N, WD, FIN):\n" + "\n".join(f.lines) + "\n"
        g = self._globals(f)
        exec(compile(src, f"<unit {self.e._unit_name(uid)}>", "exec"), g)
        return _Compiled(g["U"], f.declared, src)


def _udiv(a, b):
    if b == 0:
        raise Unsupported("division by zero")
    return a // b


def _umod(a, b):
    if b == 0:
        raise Unsupported("division by zero")
    return a % b


def _sdiv(a, b):
    if b == 0:
        raise Unsupported("division by zero")
    q = abs(a) // abs(b)
    return q if (a >= 0) == (b >= 0) else -q


def _smod(a, b):
    if b == 0:
        raise Unsupported("division by zero")
    r = abs(a) % abs(b)
    return r if a >= 0 else -r


class _Compiled:
    __slots__ = ("fn", "declared", "src")

    def __init__(self, fn, declared, src):
        self.fn, self.declared, self.src = fn, declared, src


class FastRun:
    """Result of one compiled execution, with the attributes replay uses from Run."""
    __slots__ = ("values", "final", "finished", "fallback", "inexact", "inexact_keys")

    def __init__(self):
        self.fallback = False
        self.inexact = False
        self.inexact_keys = ()
        self.finished = False


def run_compiled(eng, uid, comp, kread, override):
    """Execute compiled unit `comp` reading state `kread` (with replay overrides). Raises
    Unsupported when this execution needs the reference evaluator (X values, etc.)."""
    seq = eng.units[uid]["seq"]
    cache = {}
    L, N, WD, FIN = {}, {}, {}, [False]

    def G(key, w):
        if key in L:
            return L[key]
        v = cache.get(key)
        if v is None:
            if seq and eng.is_clock(key):
                raw = eng.vcd.at_edge(key, kread + 1)
                if raw is None or "x" in raw or "z" in raw:
                    raise Unsupported("clock value")
                v = int(raw, 2)
            else:
                ov = override.get(key) if override else None
                v = eng.value_int(key, kread) if ov is None else eng.int_of(ov)
                if v is None:
                    raise Unsupported(f"no 2-state value for {key}")
            cache[key] = v
        return v & ((1 << w) - 1)

    def EKF(base, idx):
        return f"{base}[{idx}]"

    def GE(base, idx, w):
        return G(f"{base}[{idx}]", w)

    def CUR(key, w):
        return G(key, w)

    comp.fn(G, GE, CUR, EKF, L, N, WD, FIN)
    r = FastRun()
    vals = {}
    for key, v in L.items():
        vals[key] = IntVal(WD[key], v)
    for key, v in N.items():
        vals[key] = IntVal(WD[key], v)
    r.values = vals
    r.final = vals
    r.finished = FIN[0]
    return r
