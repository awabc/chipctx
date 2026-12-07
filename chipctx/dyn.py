"""Dynamic causal slicing of a failing simulation ("why-slice").

Given the elaborated design graph (with AST handles), a VCD of the failing run and a
symptom (signal, cycle), walk causality *backwards through the actual execution*:

  (x, k) is explained by the unit that wrote x in cycle k. We re-execute that unit with
  slang's constant evaluator, binding every signal it reads to its recorded value
  (comb: S(k); clocked: S(k-1)). The re-execution tells us which assignments actually
  ran and which branch/case decisions were taken. x's explanation is the assignment that
  produced its final value, the decisions that guarded it, the decisions whose *untaken*
  branch could have written x (relevant-slicing "potential" dependences, so omission
  bugs are kept), and transitively the intra-block definitions it read. Every external
  read becomes a new (signal, cycle) to explain.

Whenever exact re-execution is impossible (an unknown statement kind, a condition that
evaluates to X or to something that cannot be bound, e.g. an unpacked array), that unit at
that cycle falls back to the static over-approximation (all reads explain all writes).
The fallback rate is reported.
"""
import collections
import pyslang
from chipctx.compile import Compiler, IntVal, run_compiled
from pyslang import ast

EK, ST, SK = ast.ExpressionKind, ast.StatementKind, ast.SymbolKind


def _copy_cv(cv):
    if cv is None:
        return None
    try:
        v = cv.value if hasattr(cv, "value") else cv
        if isinstance(v, pyslang.SVInt):
            return pyslang.ConstantValue(pyslang.SVInt(str(v)) if "'" in str(v) else v)
    except Exception:
        pass
    return cv


def locid(rng):
    s = rng.start if hasattr(rng, "start") else rng
    return (str(s.buffer), s.offset)


def base_key(k):
    return k.split("|")[0]


def is_elem(key):
    """is `key` an unpacked-array element (mem[5])? Brackets earlier in the path are generate scopes
    (gen_cntrs[19].x), not elements."""
    return "[" in key.rsplit(".", 1)[-1]


def elem_base(key):
    """the array of an element key (a.gen[2].mem[5] -> a.gen[2].mem); other keys unchanged"""
    head, _, last = key.rpartition(".")
    if "[" not in last:
        return key
    last = last.split("[")[0]
    return f"{head}.{last}" if head else last


class _Unknown(Exception):
    pass


_MISSING = object()


class _CVDict:
    """read-only view of replay overrides that hands slang ConstantValues (compiled units produce IntVal)"""
    __slots__ = ("d", "c")

    def __init__(self, d):
        self.d, self.c = d, {}

    def __contains__(self, k):
        return k in self.d

    def __getitem__(self, k):
        v = self.d[k]
        if type(v) is IntVal:
            cv = self.c.get(k)
            if cv is None:
                cv = self.c[k] = v.to_cv()
            return cv
        return v

    def get(self, k, default=None):
        return self[k] if k in self.d else default

    def items(self):
        return ((k, self[k]) for k in self.d)

    def __iter__(self):
        return iter(self.d)

    def __len__(self):
        return len(self.d)


class Run:
    """One re-execution of a unit, reading values of cycle `kread`."""

    def __init__(self, eng, uid, kread, override=None):
        self.e, self.uid, self.k = eng, uid, kread
        self.override = _CVDict(override) if override else {}
        u = eng.units[uid]
        self.unit, self.seq, self.inst = u["t"], u["seq"], u["inst"]
        self.defs = []                      # (driver id | None, ext keys, local def ids)
        self.deflines = []                  # executed source lines of each def (dynamic rendering)
        self.partial_defs = set()           # partial writes (x[i] = ..): links of a bit-merge chain
        self.nb_pending, self.nb_final = {}, {}   # nonblocking writes land at the end of the block
        self.final = {}                     # key -> def id
        self.pot = collections.defaultdict(list)
        self.values = {}                    # key -> ConstantValue (final, this run)
        self.declared = set()
        self.ctrl = []
        self.finished = False
        self.inexact = False                # a statement's value was taken from the recording, not computed
        self.inexact_keys = set()
        self.fallback = False
        self.ctx = None
        sym = u["sym"]
        try:
            # RequireConstant makes slang execute design functions (calls) instead of refusing them
            self.ctx = ast.EvalContext(sym, ast.EvalFlags.RequireConstant)
            self.ctx.pushEmptyFrame()
        except Exception:
            self.fallback = True
        self.bound = set()
        self._rk = {}
        try:
            if not self.fallback:
                self.execute()
        except _Unknown:
            self.fallback = True
        except RecursionError:
            self.fallback = True

    # --- values -----------------------------------------------------------------
    def bind(self, sym, key):
        if key in self.bound or key in self.final or key in self.declared:
            return
        self.bound.add(key)
        if self.seq and self.e.is_clock(key):
            # a clocked process reads its clock (or another clock) as data: at the edge it sees the
            # post-edge value, not the state before the edge
            raw = self.e.vcd.at_edge(key, self.k + 1)
            cv = pyslang.ConstantValue(pyslang.SVInt(f"{len(raw)}'b{raw}")) if raw else None
            if cv is not None:
                try:
                    self.ctx.createLocal(sym, cv)
                except Exception:
                    pass
            return
        cv = self.override[key] if key in self.override else self.e.value(key, self.k, sym)
        if cv is not None:
            try:
                self.ctx.createLocal(sym, cv)
            except Exception:
                pass

    def ev(self, expr):
        r = expr.eval(self.ctx)
        if r is None or str(r) == "<unset>":
            if self._has_unpacked(expr):
                w, v, x = self.ev2(expr)
                if x:
                    raise _Unknown()
                return pyslang.ConstantValue(pyslang.SVInt(f"{max(w, 1)}'h{v:x}"))
            raise _Unknown()
        return r

    # --- fallback evaluator for expressions that read unpacked-array elements --------------
    @staticmethod
    def _is_unp_sel(x):
        return (x.kind == EK.ElementSelect and x.value.kind in (EK.NamedValue, EK.HierarchicalValue)
                and getattr(x.value.symbol.type, "isUnpackedArray", False))

    def _has_unpacked(self, expr):
        """does the expression need the fallback evaluator: unpacked-array element reads, or hierarchical
        references (slang's constant evaluator does not resolve those through bound locals)?"""
        found = []
        def cb(x):
            try:
                if Run._is_unp_sel(x) or x.kind == EK.HierarchicalValue:
                    found.append(1)
            except Exception:
                pass
            return True
        try:
            expr.visit(cb)
        except Exception:
            return False
        return bool(found)

    def ev2(self, x):
        """(width, value, xmask) for x; slang does every array-free subexpression."""
        k = x.kind
        try:
            w = x.type.bitWidth
        except Exception:
            w = 0
        M = (1 << w) - 1 if w else -1
        if not self._has_unpacked(x):
            bw, bv, bx, bz = Engine._bits(self.ev(x))
            return bw, bv, bx | bz
        if k == EK.HierarchicalValue:
            key = x.symbol.hierarchicalPath
            self.bound.add(key)
            cv = self.override[key] if key in self.override else self.e.value(key, self.k, x.symbol)
            if cv is None:
                raise _Unknown()
            bw, bv, bx, bz = Engine._bits(cv)
            return bw, bv, bx | bz
        if Run._is_unp_sel(x):
            ek = self._elem(x.value.symbol.hierarchicalPath, x.selector)
            if not is_elem(ek):
                raise _Unknown()
            self.bound.add(ek)
            cv = self.override.get(ek) or self.e.value(ek, self.k)
            if cv is None:
                raise _Unknown()
            bw, bv, bx, bz = Engine._bits(cv)
            return bw, bv, bx | bz
        if k == EK.Conversion:
            ow, ov, ox = self.ev2(x.operand)
            if w > ow and getattr(x.operand.type, "isSigned", False) and ov >> (ow - 1) & 1:
                ov |= M & ~((1 << ow) - 1)
            return w, ov & M, ox & M
        if k == EK.ConditionalOp:
            cw, cv, cx = self.ev2(x.conditions[0].expr)
            if cx:
                raise _Unknown()
            return self.ev2(x.left if cv else x.right)
        if k in (EK.RangeSelect, EK.ElementSelect):
            bw, bv, bx = self.ev2(x.value)
            if k == EK.RangeSelect:
                hi = Engine._bits(self.ev(x.left))[1]; lo = Engine._bits(self.ev(x.right))[1]
                hi, lo = max(hi, lo), min(hi, lo)
            else:
                hi = lo = Engine._bits(self.ev(x.selector))[1]
                ew = w or 1
                lo, hi = lo * ew, lo * ew + ew - 1
            m = (1 << (hi - lo + 1)) - 1
            return hi - lo + 1, (bv >> lo) & m, (bx >> lo) & m
        if k == EK.MemberAccess:
            bw, bv, bx = self.ev2(x.value)
            off = x.member.bitOffset
            m = (1 << w) - 1
            return w, (bv >> off) & m, (bx >> off) & m
        if k == EK.Concatenation:
            v = xm = 0; tw = 0
            for o in x.operands:
                ow, ov, ox = self.ev2(o)
                v = (v << ow) | ov; xm = (xm << ow) | ox; tw += ow
            return tw, v, xm
        if k == EK.Replication:
            n = Engine._bits(self.ev(x.count))[1]
            iw, iv, ix = self.ev2(x.concat)
            v = xm = 0
            for _ in range(n):
                v = (v << iw) | iv; xm = (xm << iw) | ix
            return iw * n, v, xm
        if k == EK.UnaryOp:
            ow, ov, ox = self.ev2(x.operand)
            op = str(x.op).split(".")[-1]
            if ox:
                raise _Unknown()
            om = (1 << ow) - 1
            r = {"BitwiseNot": ~ov & om, "LogicalNot": int(ov == 0), "BitwiseAnd": int(ov == om),
                 "BitwiseOr": int(ov != 0), "BitwiseXor": bin(ov).count("1") & 1, "Minus": -ov, "Plus": ov,
                 "BitwiseNand": int(ov != om), "BitwiseNor": int(ov == 0), "BitwiseXnor": 1 - (bin(ov).count("1") & 1)}.get(op)
            if r is None:
                raise _Unknown()
            return w, r & M, 0
        if k == EK.BinaryOp:
            lw, lv, lx = self.ev2(x.left); rw, rv, rx = self.ev2(x.right)
            if lx or rx:
                raise _Unknown()
            op = str(x.op).split(".")[-1]
            f = {"Add": lambda a, b: a + b, "Subtract": lambda a, b: a - b, "BinaryAnd": lambda a, b: a & b,
                 "BinaryOr": lambda a, b: a | b, "BinaryXor": lambda a, b: a ^ b, "Multiply": lambda a, b: a * b,
                 "Equality": lambda a, b: int(a == b), "Inequality": lambda a, b: int(a != b),
                 "CaseEquality": lambda a, b: int(a == b), "CaseInequality": lambda a, b: int(a != b),
                 "LogicalAnd": lambda a, b: int(bool(a) and bool(b)), "LogicalOr": lambda a, b: int(bool(a) or bool(b)),
                 "LessThan": lambda a, b: int(a < b), "LessThanEqual": lambda a, b: int(a <= b),
                 "GreaterThan": lambda a, b: int(a > b), "GreaterThanEqual": lambda a, b: int(a >= b),
                 "LogicalShiftLeft": lambda a, b: a << b, "LogicalShiftRight": lambda a, b: a >> b,
                 "ArithmeticShiftLeft": lambda a, b: a << b,
                 "ArithmeticShiftRight": lambda a, b: ((a - (1 << lw) if getattr(x.left.type, "isSigned", False) and a >> (lw - 1) & 1 else a) >> b),
                 "Divide": lambda a, b: a // b if b else None, "Mod": lambda a, b: a % b if b else None}.get(op)
            if f is None:
                raise _Unknown()
            r = f(lv, rv)
            if r is None:
                raise _Unknown()
            return w, r & M, 0
        raise _Unknown()

    # --- reads with binding -------------------------------------------------------
    def reads(self, expr):
        """bind every value the expression reads; return (ext keys, local def ids)."""
        ext, loc = set(), set()
        if expr is None:
            return ext, loc
        skip = set()
        e = self.e

        def cb(x):
            try:
                k = x.kind
            except Exception:
                return True
            if k == EK.ElementSelect:
                base = x.value
                if base.kind in (EK.NamedValue, EK.HierarchicalValue) and base.symbol is not None:
                    try:
                        unp = base.symbol.type.isUnpackedArray
                    except Exception:
                        unp = False
                    if unp:
                        skip.add(locid(base.sourceRange))
                        se, sl = self.reads(x.selector)
                        ext.update(se); loc.update(sl)
                        key = base.symbol.hierarchicalPath
                        ek = self._elem(key, x.selector)
                        if ek in self.final:
                            loc.add(self.final[ek]); self._rk[ek] = (None, self.final[ek])
                        else:
                            ext.add(ek); self._rk[ek] = (None, None)
                        return True
            if k in (EK.NamedValue, EK.HierarchicalValue):
                if locid(x.sourceRange) in skip:
                    return True
                s = x.symbol
                if s is None or s.kind not in (SK.Variable, SK.Net, SK.FormalArgument):
                    return True
                key = s.hierarchicalPath
                if not key:
                    return True
                if key in self.final:
                    loc.add(self.final[key]); self._rk[key] = (s, self.final[key])
                elif key in self.declared:
                    pass
                else:
                    try:
                        if s.type.isUnpackedArray:
                            ext.add(key); self._rk[key] = (None, None); return True
                    except Exception:
                        pass
                    self.bind(s, key)
                    ext.add(key); self._rk[key] = (s, None)
            return True
        expr.visit(cb)
        return ext, loc

    def reads_rk(self, expr):
        self._rk = {}
        ext, loc = self.reads(expr)
        return ext, loc, dict(self._rk)

    # --- but-for pruning ------------------------------------------------------------------
    def _sensitive(self, expr, sym, base, decision):
        cur = self.ctx.findLocal(sym)
        if cur is None:
            return True
        try:
            v = cur.value
            if not isinstance(v, pyslang.SVInt) or v.hasUnknown:
                return True
            v = pyslang.SVInt(f"{v.bitWidth}'{'s' if v.isSigned else ''}h0") ^ v       # copy
        except Exception:
            return True
        w, sg = v.bitWidth, v.isSigned
        mk = lambda val: pyslang.SVInt(f"{w}'{'s' if sg else ''}h{val:x}")
        cands = [~v]
        if w > 1:
            cands += [v ^ mk(1), v ^ mk(1 << (w - 1))]
        if w > 4:
            cands.append(v ^ mk(int("01" * w, 2) & ((1 << w) - 1)))
        changed = False
        for c in cands:
            self.ctx.createLocal(sym, pyslang.ConstantValue(c))
            try:
                r = expr.eval(self.ctx)
                if r is None or str(r) == "<unset>":
                    changed = True
                elif decision:
                    changed = bool(r.isTrue()) != base
                else:
                    changed = str(r) != base
            except Exception:
                changed = True
            if changed:
                break
        self.ctx.createLocal(sym, pyslang.ConstantValue(v))
        return changed

    def prune(self, expr, ext, loc, rk, base, decision=False):
        """keep only reads whose single perturbation changes the result (but-for cause);
        if none does (a joint cause, e.g. OR of two 1s), keep all."""
        if not self.e.prune or base is None or not rk:
            return ext, loc
        rel = {k for k, (sym, o) in rk.items() if sym is None or self._sensitive(expr, sym, base, decision)}
        self.e.stats["reads"] += len(rk); self.e.stats["reads_kept"] += len(rel) if rel else len(rk)
        if not rel:
            return ext, loc
        locs_rk = {o for k, (sym, o) in rk.items() if o is not None}
        ext2 = {k for k in ext if k in rel or k not in rk}
        loc2 = (set(loc) - locs_rk) | {o for k, (sym, o) in rk.items() if o is not None and k in rel}
        return ext2, loc2

    def _elem(self, key, selector):
        try:
            w, v, xm, zm = Engine._bits(self.ev(selector))
            if xm or zm:
                return key
            return f"{key}[{v}]"
        except Exception:
            return key

    def new_def(self, drv, ext, loc, lines=None):
        self.defs.append((drv, frozenset(ext), frozenset(loc) | frozenset(self.ctrl)))
        self.deflines.append(lines if lines is not None else
                             (frozenset(self.e.g.drivers[drv].lines) if drv is not None else frozenset()))
        return len(self.defs) - 1

    def _src(self, *exprs):
        memo = self.e._src_memo
        out = set()
        b = getattr(self.e.g, "_builder", None)
        for x in exprs:
            try:
                rng = x.sourceRange
                lid = (locid(rng.start), locid(rng.end))
                ls = memo.get(lid)
                if ls is None:
                    ls = memo[lid] = frozenset(b._lines(rng))
                out |= ls
            except Exception:
                pass
        return frozenset(out)

    # --- lvalues -------------------------------------------------------------------
    def lhs_keys(self, lhs):
        """(written keys, index-read ext, index-read loc, simple?)"""
        keys, ext, loc = [], set(), set()
        def walk(x):
            k = x.kind
            if k in (EK.NamedValue, EK.HierarchicalValue):
                keys.append((x.symbol, x.symbol.hierarchicalPath)); return
            if k == EK.ElementSelect:
                base = x.value
                if base.kind in (EK.NamedValue, EK.HierarchicalValue):
                    try:
                        unp = base.symbol.type.isUnpackedArray
                    except Exception:
                        unp = False
                    if unp:
                        se, sl = self.reads(x.selector); ext.update(se); loc.update(sl)
                        keys.append((None, self._elem(base.symbol.hierarchicalPath, x.selector))); return
                se, sl = self.reads(x.selector); ext.update(se); loc.update(sl)
                walk(base); return
            if k == EK.RangeSelect:
                for a in (x.left, x.right):
                    se, sl = self.reads(a); ext.update(se); loc.update(sl)
                walk(x.value); return
            if k == EK.MemberAccess:
                walk(x.value); return
            if k == EK.Concatenation:
                for o in x.operands:
                    walk(o)
                return
            if k == EK.Conversion:
                walk(x.operand); return
            raise _Unknown()
        walk(lhs)
        return keys, ext, loc

    # --- statements ------------------------------------------------------------------
    def writes_of(self, st):
        return self.e.writes_of(st)

    def assign(self, a):
        if self._assign_whole_unpacked(a):
            return
        keys, iext, iloc = self.lhs_keys(a.left)
        ext, loc, rk = self.reads_rk(a.right)
        if self.e.prune and not a.isCompound:
            try:
                base = str(self.ev(a.right))
            except _Unknown:
                base = None
            ext, loc = self.prune(a.right, ext, loc, rk, base)
        ext |= iext; loc |= iloc
        partial = a.left.kind not in (EK.NamedValue, EK.HierarchicalValue)
        if a.isCompound or partial:
            # compound ops read the old value; a partial write (x[i] = .., s.f = ..) keeps the other bits
            for s, key in keys:
                if key in self.final:
                    loc.add(self.final[key])
                elif a.isCompound or self.seq:
                    ext.add(key)
        simple = all(s is not None for s, _ in keys)
        for s, key in keys:
            if s is not None:
                self.bind(s, key)      # partial writes need the old value
        nb = bool(getattr(a, "isNonBlocking", False))
        snap = {}
        if nb:
            # nonblocking: compute the merged new value now, but later statements of this block
            # must keep reading the OLD value; the write lands when the block finishes
            for s_, key in keys:
                if s_ is not None:
                    cur = self.ctx.findLocal(s_)
                    snap[key] = (s_, _copy_cv(cur))
                    if key in self.nb_pending:
                        self.ctx.createLocal(s_, self.nb_pending[key][1])
            prev_final = {key: self.final.get(key) for _, key in keys}
        val_ok = True
        rr = a.right
        while rr.kind == EK.Conversion:
            rr = rr.operand
        chain = []                       # packed selects applied on top of the element
        while rr.kind in (EK.RangeSelect, EK.ElementSelect) and not (
                rr.kind == EK.ElementSelect and rr.value.kind in (EK.NamedValue, EK.HierarchicalValue)
                and getattr(rr.value.symbol.type, "isUnpackedArray", False)):
            chain.append(rr); rr = rr.value
            while rr.kind == EK.Conversion:
                rr = rr.operand
        elem_read = None
        if rr.kind == EK.ElementSelect and rr.value.kind in (EK.NamedValue, EK.HierarchicalValue):
            try:
                if rr.value.symbol.type.isUnpackedArray:
                    elem_read = self._elem(rr.value.symbol.hierarchicalPath, rr.selector)
            except Exception:
                elem_read = None
        try:
            if elem_read is not None and is_elem(elem_read):
                cv = self.override.get(elem_read) or self.e.value(elem_read, self.k)
                if cv is None or len(keys) != 1:
                    raise _Unknown()
                self.bound.add(elem_read)
                w, v, xm, zm = Engine._bits(cv)
                for c in reversed(chain):
                    if c.kind == EK.RangeSelect:
                        hi = Engine._bits(self.ev(c.left))[1]; lo = Engine._bits(self.ev(c.right))[1]
                        hi, lo = max(hi, lo), min(hi, lo)
                    else:
                        hi = lo = Engine._bits(self.ev(c.selector))[1]
                    if xm or zm:
                        raise _Unknown()
                    w = hi - lo + 1; v = (v >> lo) & ((1 << w) - 1)
                cv = pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{v:x}"))
                if keys[0][0] is None:
                    rv = cv                      # element <- element (e.g. pipeline stage arrays)
                    if a.left.kind in (EK.RangeSelect, EK.ElementSelect) and not Run._is_unp_sel(a.left):
                        rv = self._merge_elem_partial(a.left, keys[0][1], rv, nb)
                elif a.left.kind in (EK.NamedValue, EK.HierarchicalValue):
                    tw = keys[0][0].type.bitWidth
                    if tw and tw != w:
                        cv = pyslang.ConstantValue(pyslang.SVInt(f"{tw}'h{v & ((1 << tw) - 1):x}"))
                    self.ctx.createLocal(keys[0][0], cv)
                elif a.left.kind in (EK.RangeSelect, EK.ElementSelect) and \
                        a.left.value.kind in (EK.NamedValue, EK.HierarchicalValue):
                    # x[sel] = arr[i]...: merge into x
                    s0 = keys[0][0]
                    lo, width = self._sel_range(a.left)
                    old = self.ctx.findLocal(s0)
                    if old is None:
                        raise _Unknown()
                    ow, ov, ox, oz = Engine._bits(pyslang.ConstantValue(old) if not isinstance(old, pyslang.ConstantValue) else old)
                    if ox or oz or lo < 0 or lo + width > ow:
                        raise _Unknown()
                    m = ((1 << width) - 1) << lo
                    self.ctx.createLocal(s0, pyslang.ConstantValue(pyslang.SVInt(f"{ow}'h{(ov & ~m) | ((v << lo) & m):x}")))
                else:
                    raise _Unknown()
            elif simple and not ext and not loc and keys and keys[0][0] is not None \
                    and a.left.kind in (EK.NamedValue, EK.HierarchicalValue):
                # reads no signal: a constant (e.g. a mask computed by a design function); cache it
                ck = (self.inst, locid(a.right.sourceRange))
                cv0 = self.e._const.get(ck)
                if cv0 is None:
                    cv0 = self.e._const[ck] = self.ev(a.right)
                self.ctx.createLocal(keys[0][0], cv0)
            elif simple:
                r0 = a.eval(self.ctx)
                if r0 is None or str(r0) == "<unset>":
                    if len(keys) == 1 and a.left.kind in (EK.NamedValue, EK.HierarchicalValue):
                        self.ctx.createLocal(keys[0][0], self.ev(a.right))
                    elif len(keys) == 1 and a.left.kind in (EK.RangeSelect, EK.ElementSelect) \
                            and a.left.value.kind in (EK.NamedValue, EK.HierarchicalValue) and not a.isCompound:
                        # x[sel] = expr where expr needs the fallback evaluator: merge by hand
                        s0 = keys[0][0]
                        lo, width = self._sel_range(a.left)
                        old = self.ctx.findLocal(s0)
                        if old is None:
                            raise _Unknown()
                        ow, ov, ox, oz = Engine._bits(pyslang.ConstantValue(old) if not isinstance(old, pyslang.ConstantValue) else old)
                        _, v, vx, vz = Engine._bits(self.ev(a.right))
                        if ox or oz or vx or vz or lo < 0 or lo + width > ow:
                            raise _Unknown()
                        m = ((1 << width) - 1) << lo
                        self.ctx.createLocal(s0, pyslang.ConstantValue(pyslang.SVInt(f"{ow}'h{(ov & ~m) | ((v << lo) & m):x}")))
                    else:
                        raise _Unknown()
            else:
                rv = self.ev(a.right)
                if len(keys) == 1 and keys[0][0] is None and a.left.kind in (EK.RangeSelect, EK.ElementSelect, EK.MemberAccess) \
                        and not Run._is_unp_sel(a.left):
                    rv = self._merge_elem_partial(a.left, keys[0][1], rv, nb)
        except _Unknown:
            val_ok = False
        drv = self.e.asg2drv.get((self.inst, locid(a.sourceRange)))
        d = self.new_def(drv, ext, loc, lines=self._src(a))
        if partial:
            self.partial_defs.add(d)
        if nb:
            self._nb_finish = (keys, snap, prev_final, d)
        for s, key in keys:
            self.final[key] = d
            if not val_ok:
                self.inexact = True            # replay cannot trust this run's values for these keys
                self.inexact_keys.add(key)
                # value unknown (e.g. reads an unpacked array): use the recorded value
                cv = self.e.value(key, self.k + (1 if self.seq else 0), s)
                if cv is not None and s is not None:
                    try:
                        self.ctx.createLocal(s, cv)
                    except Exception:
                        pass
                if cv is not None:
                    self.values[key] = cv
            else:
                if s is not None and getattr(s.type, "isUnpackedArray", False):
                    self.inexact = True                # a whole-array value: element keys are not updated
                    self.inexact_keys.add(key)
                elif s is not None:
                    v = self.ctx.findLocal(s)
                    if v is not None:
                        self.values[key] = pyslang.ConstantValue(v) if not isinstance(v, pyslang.ConstantValue) else v
                else:
                    self.values[key] = rv
        if nb:
            # turn the write into a pending one and restore the old values for the rest of the block
            for s_, key in keys:
                newv = self.values.get(key)
                if newv is not None:
                    self.nb_pending[key] = (s_, _copy_cv(newv))
                self.nb_final[key] = d
                pf = prev_final.get(key)
                if pf is None:
                    self.final.pop(key, None)
                else:
                    self.final[key] = pf
                self.values.pop(key, None)
                if key in snap and snap[key][1] is not None:
                    self.ctx.createLocal(snap[key][0], snap[key][1])

    def _apply_nb(self):
        for key, (s_, v) in self.nb_pending.items():
            if s_ is not None and v is not None:
                try:
                    self.ctx.createLocal(s_, v)
                except Exception:
                    pass
            if v is not None:
                self.values[key] = v
        self.final.update(self.nb_final)

    def decide(self, exprs):
        ext, loc = set(), set()
        vals = []
        for x in exprs:
            se, sl, rk = self.reads_rk(x)
            v = self.ev(x)
            try:
                truth = bool(v.isTrue()) if not v.hasUnknown() else None
            except Exception:
                truth = None
            se, sl = self.prune(x, se, sl, rk, truth, decision=True)
            ext |= se; loc |= sl
            vals.append(v)
        return self.new_def(None, ext, loc, lines=self._src(*exprs)), vals

    def stmt(self, st):
        k = st.kind
        if k == ST.List:
            for s in st.list:
                self.stmt(s)
        elif k == ST.Block:
            self.stmt(st.body)
        elif k == ST.Timed:
            self.stmt(st.stmt)
        elif k == ST.ExpressionStatement:
            x = st.expr
            if x.kind == EK.Assignment:
                self.assign(x)
            elif x.kind == EK.Call and x.isSystemCall:
                if x.subroutineName in ("$finish", "$stop", "$fatal"):
                    self.finished = True           # the simulation ends at this edge
            else:
                raise _Unknown()
        elif k == ST.Conditional:
            c, vals = self.decide([cc.expr for cc in st.conditions])
            if any(v.hasUnknown() if callable(getattr(v, "hasUnknown", None)) else False for v in vals):
                raise _Unknown()
            taken = all(v.isTrue() for v in vals)
            other = st.ifFalse if taken else st.ifTrue
            if other is not None:
                for key in self.writes_of(other):
                    self.pot[key].append(c)
            self.ctrl.append(c)
            if taken:
                self.stmt(st.ifTrue)
            elif st.ifFalse is not None:
                self.stmt(st.ifFalse)
            self.ctrl.pop()
        elif k == ST.Case:
            self.case(st)
        elif k == ST.VariableDeclaration:
            s = st.symbol
            key = s.hierarchicalPath or f"local:{locid(s.location)}"
            self.declared.add(key)
            init = getattr(s, "initializer", None)
            ext, loc = self.reads(init) if init is not None else (set(), set())
            cv = self.ev(init) if init is not None else None
            try:
                self.ctx.createLocal(s, cv) if cv is not None else self.ctx.createLocal(s, pyslang.ConstantValue(pyslang.SVInt(max(1, s.type.bitWidth), 0, False)))
            except Exception:
                raise _Unknown()
            d = self.new_def(None, ext, loc)
            self.final[key] = d
        elif k == ST.ForLoop:
            for v in (st.loopVars or []):
                key = v.hierarchicalPath or f"local:{locid(v.location)}"
                self.declared.add(key)
                init = v.initializer
                ext, loc = self.reads(init)
                self.ctx.createLocal(v, self.ev(init))
                self.final[key] = self.new_def(None, ext, loc)
            for x in (st.initializers or []):
                if x.kind == EK.Assignment:
                    self.assign(x)
            n = 0
            while True:
                c, vals = self.decide([st.stopExpr]) if st.stopExpr is not None else (None, [None])
                if st.stopExpr is not None and not vals[0].isTrue():
                    break
                if c is not None:
                    self.ctrl.append(c)
                self.stmt(st.body)
                for x in (st.steps or []):
                    if x.kind == EK.Assignment:
                        self.assign(x)
                    else:
                        ext, loc = self.reads(x)
                        self.ev(x)
                        for key in list(ext):
                            pass
                if c is not None:
                    self.ctrl.pop()
                n += 1
                if n > 4096:
                    raise _Unknown()
        elif k in (ST.Empty, ST.ImmediateAssertion, ST.ConcurrentAssertion, ST.ProceduralChecker):
            pass
        else:
            raise _Unknown()

    def case(self, st):
        sel_ext, sel_loc = self.reads(st.expr)
        sv = self.ev(st.expr)
        ext, loc = set(sel_ext), set(sel_loc)
        cond = str(st.condition).split(".")[-1]
        chosen, hit = None, None
        for i, it in enumerate(st.items):
            for x in it.expressions:
                se, sl = self.reads(x); ext |= se; loc |= sl
                if self.e.case_match(sv, self.ev(x), cond):
                    chosen, hit = i, x
                    break
            if chosen is not None:
                break
        c = self.new_def(None, ext, loc, lines=self._src(st.expr, *( [hit] if hit is not None else [])))
        bodies = [it.stmt for it in st.items] + ([st.defaultCase] if st.defaultCase is not None else [])
        take = chosen if chosen is not None else (len(st.items) if st.defaultCase is not None else None)
        for j, b in enumerate(bodies):
            if j != take:
                for key in self.writes_of(b):
                    self.pot[key].append(c)
        self.ctrl.append(c)
        if take is not None:
            self.stmt(bodies[take])
        self.ctrl.pop()

    # --- execution entry ---------------------------------------------------------------
    def execute(self):
        t = self.unit
        kind = t[0]
        if kind == "proc":
            self.stmt(t[1].body)
            self._apply_nb()
        elif kind == "assign":
            self.assign(t[1].assignment)
        elif kind == "netinit":
            m, init = t[1], t[2]
            key = m.hierarchicalPath
            ext, loc = self.reads(init)
            d = self.new_def(self.e.unit_drv(self.uid), ext, loc)
            self.final[key] = d
            self.values[key] = self.ev(init)
        elif kind == "port":
            _, direction, isym, x = t
            drv = self.e.unit_drv(self.uid)
            if direction == "In":
                key = isym.hierarchicalPath
                rng = self._whole_unpacked(isym, x)
                if rng is not None:                  # whole unpacked array: element by element
                    src = x.symbol.hierarchicalPath
                    d = self.new_def(drv, {src}, set())
                    for i in rng:
                        sk, dk = f"{src}[{i}]", f"{key}[{i}]"
                        v = self.override[sk] if sk in self.override else self.e.value(sk, self.k)
                        self.final[dk] = d
                        if v is not None:
                            self.values[dk] = v
                    return
                ext, loc = self.reads(x)
                d = self.new_def(drv, ext, loc)
                self.final[key] = d
                try:
                    self.values[key] = self.ev(x)
                except _Unknown:
                    pass
            else:
                ikey = isym.hierarchicalPath
                rng = self._whole_unpacked(isym, x)
                if rng is not None:                  # whole unpacked array: element by element
                    dst = x.symbol.hierarchicalPath
                    d = self.new_def(drv, {ikey}, set())
                    for i in rng:
                        sk, dk = f"{ikey}[{i}]", f"{dst}[{i}]"
                        v = self.override[sk] if sk in self.override else self.e.value(sk, self.k)
                        self.final[dk] = d
                        if v is not None:
                            self.values[dk] = v
                    return
                self.bind(isym, ikey)
                keys, iext, iloc = self.lhs_keys(x)
                d = self.new_def(drv, {ikey} | iext, iloc)
                for s, key in keys:
                    self.final[key] = d
                v = self.override[ikey] if ikey in self.override else self.e.value(ikey, self.k, isym)
                if v is not None:
                    self._port_out_values(x, keys, v)
        else:
            raise _Unknown()

    def _sel_range(self, sel):
        """(lo, width) of a one-level packed select (x[i], x[a:b], x[a +: w], x[a -: w], x.field) relative to
        the lowest bit of the selected value's packed range."""
        if sel.kind == EK.MemberAccess:
            return sel.member.bitOffset, sel.type.bitWidth     # slang: bit offset from the LSB
        t = sel.value.type
        rng = t.getFixedRange() if hasattr(t, "getFixedRange") else t.range
        lower = min(rng.left, rng.right)
        if rng.left < rng.right:
            raise _Unknown()                    # ascending packed ranges: not modelled here
        if sel.kind == EK.ElementSelect:
            w = sel.type.bitWidth
            i = Engine._bits(self.ev(sel.selector))[1]
            return (i - lower) * w, w
        ew = t.bitWidth // (abs(rng.left - rng.right) + 1)   # element width (packed multidimensional arrays)
        sk = str(sel.selectionKind).split(".")[-1]
        a, b = Engine._bits(self.ev(sel.left))[1], Engine._bits(self.ev(sel.right))[1]
        if sk == "Simple":
            return (min(a, b) - lower) * ew, (abs(a - b) + 1) * ew
        if sk == "IndexedUp":
            return (a - lower) * ew, b * ew
        return (a - b + 1 - lower) * ew, b * ew

    def _merge_elem_partial(self, lhs, key, rv, nb):
        """x[a][sel] <= v for an unpacked element x[a]: merge v into the element's value. Successive
        nonblocking partial writes in one block (byte lanes) accumulate on the pending value."""
        x = lhs.value
        while x.kind == EK.Conversion:
            x = x.operand
        if not Run._is_unp_sel(x):
            raise _Unknown()                          # deeper select chains: not modelled
        lo, width = self._sel_range(lhs)
        if nb and key in self.nb_pending:
            old = self.nb_pending[key][1]
        elif key in self.values:
            old = self.values[key]
        else:
            old = self.override[key] if key in self.override else self.e.value(key, self.k)
        if old is None:
            raise _Unknown()
        ew, ov, ox, oz = Engine._bits(old)
        _, v, vx, vz = Engine._bits(rv)
        if vx or vz or lo < 0 or lo + width > ew:
            raise _Unknown()
        m = ((1 << width) - 1) << lo
        nv = (ov & ~m) | ((v << lo) & m)
        return pyslang.ConstantValue(pyslang.SVInt(f"{ew}'h{nv:x}"))

    def _unpacked_slice(self, x):
        """(array key, [indices]) for a whole unpacked array or a constant slice x[a:b] of one, else None"""
        if x.kind in (EK.NamedValue, EK.HierarchicalValue):
            rng = Run._whole_unpacked(None, x)
            if rng is None:
                return None
            t = x.symbol.type.range
            idx = list(range(t.left, t.right + 1)) if t.left <= t.right else list(range(t.left, t.right - 1, -1))
            return x.symbol.hierarchicalPath, idx
        if x.kind == EK.RangeSelect and x.value.kind in (EK.NamedValue, EK.HierarchicalValue) and \
                getattr(x.value.symbol.type, "isUnpackedArray", False):
            try:
                sk = str(x.selectionKind).split(".")[-1]
                a_, b_ = Engine._bits(self.ev(x.left))[1], Engine._bits(self.ev(x.right))[1]
            except Exception:
                return None
            if sk == "Simple":
                idx = list(range(a_, b_ + 1)) if a_ <= b_ else list(range(a_, b_ - 1, -1))
            elif sk == "IndexedUp":
                idx = list(range(a_, a_ + b_))
            else:
                idx = list(range(a_, a_ - b_, -1))
            return x.value.symbol.hierarchicalPath, idx
        return None

    def _assign_whole_unpacked(self, a):
        """dst = src for unpacked arrays (whole arrays or constant slices): element by element."""
        l, r = a.left, a.right
        while r.kind == EK.Conversion:
            r = r.operand
        if not a.isCompound and l.kind == EK.RangeSelect:
            ls, rs = self._unpacked_slice(l), self._unpacked_slice(r)
            if ls is not None:
                if rs is None or len(rs[1]) != len(ls[1]):
                    raise _Unknown()
                nb = bool(getattr(a, "isNonBlocking", False))
                drv = self.e.asg2drv.get((self.inst, locid(a.sourceRange)))
                d = self.new_def(drv, {f"{rs[0]}[{i}]" for i in rs[1]}, set(), lines=self._src(a))
                for di, si in zip(ls[1], rs[1]):
                    sk, dk = f"{rs[0]}[{si}]", f"{ls[0]}[{di}]"
                    v = self.values.get(sk) if (sk in self.values and not nb) else \
                        (self.override[sk] if sk in self.override else self.e.value(sk, self.k))
                    if v is None:
                        raise _Unknown()
                    if nb:
                        self.nb_pending[dk] = (None, _copy_cv(v)); self.nb_final[dk] = d
                    else:
                        self.values[dk] = v; self.final[dk] = d
                return True
        if a.isCompound or l.kind not in (EK.NamedValue, EK.HierarchicalValue):
            return False
        rng = Run._whole_unpacked(None, l)
        if rng is None:
            return False
        nb = bool(getattr(a, "isNonBlocking", False))
        drv = self.e.asg2drv.get((self.inst, locid(a.sourceRange)))
        dst = l.symbol.hierarchicalPath
        if r.kind in (EK.SimpleAssignmentPattern, EK.StructuredAssignmentPattern):
            # dst = '{e0, e1, ...} or '{default: v}: slang expands both into elements in declared order
            el = list(r.elements)
            t = l.symbol.type.range
            order = list(range(t.left, t.right + 1)) if t.left <= t.right else list(range(t.left, t.right - 1, -1))
            if len(el) != len(order):
                return False
            ext, loc = set(), set()
            for x in el:
                e_, l_ = self.reads(x); ext |= e_; loc |= l_
            d = self.new_def(drv, ext, loc, lines=self._src(a))
            for i, x in zip(order, el):
                v = self.ev(x)
                dk = f"{dst}[{i}]"
                if nb:
                    self.nb_pending[dk] = (None, _copy_cv(v)); self.nb_final[dk] = d
                else:
                    self.values[dk] = v; self.final[dk] = d
            return True
        sub = Run._sub_array(r, rng)
        if sub is not None:
            src = sub                                  # dst = arr2d[c]: element keys arr2d[c][i]
        elif r.kind not in (EK.NamedValue, EK.HierarchicalValue) or Run._whole_unpacked(None, r) != rng:
            return False
        else:
            src = r.symbol.hierarchicalPath
        d = self.new_def(drv, {f"{src}[{i}]" for i in rng}, set(), lines=self._src(a))
        for i in rng:
            sk, dk = f"{src}[{i}]", f"{dst}[{i}]"
            if sk in self.values and not nb:
                v = self.values[sk]
            else:
                v = self.override[sk] if sk in self.override else self.e.value(sk, self.k)
            if v is None:
                raise _Unknown()
            if nb:
                self.nb_pending[dk] = (None, _copy_cv(v)); self.nb_final[dk] = d
            else:
                self.values[dk] = v; self.final[dk] = d
        return True

    @staticmethod
    def _sub_array(x, rng):
        """'arr[c]' for x = arr[c], a constant index into a two-dimensional unpacked array whose rows have
        the range `rng` (element keys arr[c][i], as recordings name them); else None"""
        if x.kind != EK.ElementSelect or x.value.kind not in (EK.NamedValue, EK.HierarchicalValue):
            return None
        try:
            t = x.value.symbol.type
            if not (t.isUnpackedArray and x.type.isUnpackedArray) or getattr(x.type.elementType, "isUnpackedArray", False):
                return None
            c = x.selector.constant
            if c is None:
                return None
            row = x.type.range
            lo, hi = min(row.left, row.right), max(row.left, row.right)
            if list(rng) != list(range(lo, hi + 1)):
                return None
            w, v, xm, zm = Engine._bits(c)
            if xm or zm:
                return None
            return f"{x.value.symbol.hierarchicalPath}[{v}]"
        except Exception:
            return None

    @staticmethod
    def _whole_unpacked(isym, x):
        """element indices when a port of unpacked-array type is connected to a whole array variable"""
        try:
            if x.kind not in (EK.NamedValue, EK.HierarchicalValue) or not x.symbol.type.isUnpackedArray:
                return None
            r = x.symbol.type.range
            lo, hi = min(r.left, r.right), max(r.left, r.right)
            return range(lo, hi + 1) if hi - lo < 4096 else None
        except Exception:
            return None

    def _port_out_values(self, x, keys, v):
        """Values an output-port binding writes into its connection expression `x`: a whole variable,
        a whole unpacked-array element, a constant part-select of a vector (merged into the vector), or a
        concatenation of whole variables (split by width). Anything else: unknown."""
        k = x.kind
        unp_elem = False
        if k == EK.ElementSelect and x.value.kind in (EK.NamedValue, EK.HierarchicalValue):
            try:
                unp_elem = bool(x.value.symbol.type.isUnpackedArray)
            except Exception:
                unp_elem = False
        if len(keys) == 1 and (k in (EK.NamedValue, EK.HierarchicalValue) or unp_elem):
            self.values[keys[0][1]] = v
            return
        if k == EK.Conversion and len(keys) == 1:
            self.values[keys[0][1]] = v
            return
        try:
            w, val, xm, zm = Engine._bits(v)
        except Exception:
            raise _Unknown()
        if k in (EK.ElementSelect, EK.RangeSelect) and len(keys) == 1 and keys[0][0] is not None \
                and x.value.kind in (EK.NamedValue, EK.HierarchicalValue):
            sym, key = keys[0]
            try:
                rng = sym.type.getFixedRange() if hasattr(sym.type, "getFixedRange") else sym.type.range
                lower = min(rng.left, rng.right)
                if k == EK.ElementSelect:
                    i = Engine._bits(self.ev(x.selector))[1]
                    width = x.type.bitWidth
                    lo = (i - lower) * width
                else:
                    sk = str(x.selectionKind).split(".")[-1]
                    a, b = Engine._bits(self.ev(x.left))[1], Engine._bits(self.ev(x.right))[1]
                    ew = sym.type.bitWidth // (abs(rng.left - rng.right) + 1)
                    if sk == "Simple":
                        lo, width = (min(a, b) - lower) * ew, (abs(a - b) + 1) * ew
                    elif sk == "IndexedUp":
                        lo, width = (a - lower) * ew, b * ew
                    else:
                        lo, width = (a - b + 1 - lower) * ew, b * ew
                if xm or zm or width != w or lo < 0:
                    raise _Unknown()
                cur = self.override[key] if key in self.override else self.e.value(key, self.k, sym)
                cw, cval, cx, cz = Engine._bits(cur)
                if cx or cz or lo + width > cw:
                    raise _Unknown()
                m = ((1 << width) - 1) << lo
                nv = (cval & ~m) | ((val << lo) & m)
                self.values[key] = pyslang.ConstantValue(pyslang.SVInt(f"{cw}'h{nv:x}"))
                return
            except _Unknown:
                raise
            except Exception:
                raise _Unknown()
        if k == EK.Concatenation and all(s is not None for s, _ in keys) and not (xm or zm):
            ws = [s.type.bitWidth for s, _ in keys]
            if sum(ws) == w and all(o.kind in (EK.NamedValue, EK.HierarchicalValue) for o in x.operands):
                off = w
                for (s, key), bw in zip(keys, ws):
                    off -= bw
                    self.values[key] = pyslang.ConstantValue(pyslang.SVInt(f"{bw}'h{(val >> off) & ((1 << bw) - 1):x}"))
                return
        raise _Unknown()

    def value_of(self, key):
        """value of `key` produced by this run (held flops keep their bound value)."""
        if self.fallback:
            return None
        if key in self.values:
            return self.values[key]
        if key not in self.final:
            if key in self.override:
                return self.override[key]
            return self.e.value(key, self.k)
        return None

    def read_syms(self):
        """keys this run bound from outside (candidates for value replacement)."""
        return set(self.bound) - set(self.final) - self.declared

    # --- explanation of one written key -----------------------------------------------------
    def explain_path(self, key, rk):
        """drivers on the def-chains from `key`'s final def (and potential decisions) down to
        the definitions that read `rk` directly."""
        start = ([self.final[key]] if key in self.final else []) + self.pot.get(key, [])
        parent, q, hits = {}, collections.deque(start), []
        for d in start:
            parent.setdefault(d, None)
        while q:
            d = q.popleft()
            drv, e_, l_ = self.defs[d]
            if rk in e_:
                hits.append(d)
            for nd in l_:
                if nd not in parent:
                    parent[nd] = d; q.append(nd)
        on = set()
        for h in hits:
            while h is not None and h not in on:
                on.add(h); h = parent[h]
        # a partial write that is only a link of the bit-merge chain (does not read rk) adds nothing
        shown_defs = [d for d in on if d in hits or d not in self.partial_defs]
        self._last_path_lines = frozenset().union(*[self.deflines[d] for d in shown_defs]) if shown_defs else frozenset()
        out = []
        for d in sorted(on, key=lambda x: -x):
            drv = self.defs[d][0]
            if drv is not None and drv not in out:
                out.append(drv)
        return out

    def explain_lines(self, key):
        start = ([self.final[key]] if key in self.final else []) + self.pot.get(key, [])
        seen, q, out = set(), collections.deque(start), set()
        while q:
            d = q.popleft()
            if d in seen:
                continue
            seen.add(d)
            out |= self.deflines[d]
            q.extend(self.defs[d][2])
        return out

    def explain(self, key):
        """(driver ids in causal order, external keys read, held?)"""
        if self.fallback:
            u = self.e.units[self.uid]
            return sorted(u["drv"]), set(u["reads"]), False
        start = []
        if key in self.final:
            start.append(self.final[key])
        start += self.pot.get(key, [])
        drvs, ext, seen = [], set(), set()
        q = collections.deque(start)
        while q:
            d = q.popleft()
            if d in seen:
                continue
            seen.add(d)
            drv, e_, l_ = self.defs[d]
            if drv is not None and drv not in drvs:
                drvs.append(drv)
            ext |= e_
            q.extend(l_)
        held = key not in self.final
        return drvs, ext, held


class Engine:
    def __init__(self, g, vcd, cycle_window=200, prune=False, trusted=None, order="bfs"):
        self.g, self.vcd, self.prune = g, vcd, prune
        self.trusted, self.order_mode = trusted, order
        self.path_only = True
        self.climb = True
        self.unguided = True
        self.why_nodes = []
        self._node_of, self._nov = {}, {}
        self.env, self.env_addr_keys = {}, set()
        self.fix_lines = set()
        self.fix_set = set()
        self.units, self.writers, self.asg2drv = {}, collections.defaultdict(set), {}
        self.elem_writers = collections.defaultdict(set)
        self._wcache, self.cache, self.vmemo = {}, {}, {}
        self.stats = collections.Counter()
        self.cycle_window = cycle_window
        self._computing = set()
        self._src_memo = {}
        self.fast = True
        self.native = True                 # replay in the C++ core when it is built (chipctx/native.py)
        self._lowered, self._lower_reasons = {}, {}
        self._fill_cache = {}
        self.new_keys = set()          # signals a patch added (no recording can have them)
        self.full_from = None          # replay: from this state on, every replayable unit runs (past the recording)
        self._rel_version = 0
        self.compiler = Compiler(self)
        self._imemo, self._rcache = {}, {}
        self._mw, self._mi = {}, {}
        self._clock_codes, self._clock_epoch = set(), None
        self._auto, self._sinks = {}, None
        self.mem_init = {}
        self._wlog, self._tick_sets, self._tick_epoch = {}, {}, None
        self._prim = {}
        self._obs = {}
        self._const = {}
        for d in g.drivers:
            if d.unit is None or d.kind in ("param", "fn", "inst", "init"):
                continue
            scope = d.unit[1].hierarchicalPath if d.unit[0] in ("proc", "assign", "netinit") else d.inst
            uid = self.uid_of(d.unit, scope)
            u = self.units.get(uid)
            if u is None:
                t = d.unit
                sym = t[1] if t[0] in ("proc", "assign", "netinit") else t[2]
                u = self.units[uid] = dict(t=t, seq=d.seq, drv=set(), reads=set(), sym=sym, inst=scope,
                                           kind=d.kind, clk=self._clock_of(t) if d.seq else None,
                                           rec=getattr(d, "recorded", ""))
            u["drv"].add(d.id)
            u["reads"] |= {base_key(x) for x in d.deps if not x.startswith(("inst:", "fn:"))}
            for n in d.lhs:
                self.writers[base_key(n)].add(uid)
            if d.ast is not None:
                self.asg2drv[(scope, locid(d.ast.sourceRange))] = d.id
            # writers of individual unpacked-array elements with a constant index
            lhs_x = d.ast.left if d.ast is not None and d.ast.kind == EK.Assignment else (d.unit[3] if d.unit[0] == "port" and d.unit[1] == "Out" else None)
            ek = self._const_elem(lhs_x)
            if ek:
                self.elem_writers[ek].add(uid)
        # validity horizon of replay and the spec's cone of influence (see refresh_relevance)
        self.recorded = list(getattr(g, "recorded", []))
        self.refresh_relevance()
        self.horizon = None

    def is_automatic(self, key):
        """Automatic (loop-local / block-local) variables have no value between executions: replay
        never tracks them as changed state (and same-named loop variables share one VCD signal)."""
        r = self._auto.get(key)
        if r is None:
            sym = self.g.symbols.get(base_key(key))
            try:
                r = "Automatic" in str(sym.lifetime) if sym is not None else False
            except Exception:
                r = False
            self._auto[key] = r
        return r

    def refresh_relevance(self):
        """The spec's cone of influence, at assignment granularity: R = what the spec reads (declared
        spec_keys, else the DUT's ports) plus the testbench's top-level signals, closed backwards over the
        dependences of every assignment that writes something in R, and over the reads of every recorded
        process whose writes are in R (or that can end the run: those reads become horizon keys).
        Units writing nothing in R are sinks; values outside R may be unknown without losing exactness."""
        dp = getattr(self, "dut_path", None)
        declared = getattr(self, "spec_keys", None)
        R = set(elem_base(k) for k in declared) if declared else set()
        if not declared:
            for path, inst in self.g.instances.items():
                if path == dp or (dp is None and "." not in path):
                    R |= {k2 for _, _, k2 in inst["ports"] if k2}
        tops = [p for p in self.g.instances if "." not in p]
        for key in self.g.nodes:
            if any(key.startswith(t + ".") and "." not in key[len(t) + 1:] for t in tops):
                R.add(key)
        rec = [r for r in self.recorded if r.get("affects", True)]
        B = lambda xs: frozenset(elem_base(base_key(x)) for x in xs)
        # (keys written, keys read) per assignment, normalized once: the closure below only tests sets
        drivers = [(B(d.lhs), B(x for x in d.deps if not x.startswith(("inst:", "fn:"))))
                   for d in self.g.drivers if d.kind not in ("param", "fn", "inst")]
        recs = [(bool(r.get("ends_run")) or r["reads"] is None, B(r["writes"]), B(r["reads"] or ())) for r in rec]
        affecting = set()
        changed = True
        while changed:
            changed = False
            for lhs, deps in drivers:
                if not lhs.isdisjoint(R) and not deps <= R:
                    R |= deps; changed = True
            for i, (always_in, writes, reads) in enumerate(recs):
                if i in affecting:
                    continue
                if always_in or not writes.isdisjoint(R):
                    affecting.add(i); changed = True
                    R |= reads
        self._relevant = R
        self._rel_version = getattr(self, "_rel_version", 0) + 1
        self._hz_keys, self._hz_scopes = set(), set()
        for i in affecting:
            r = rec[i]
            if r["reads"] is None:
                self._hz_scopes.add(r["inst"] + ".")
            else:
                self._hz_keys |= {elem_base(base_key(x)) for x in r["reads"]}
        self._sinks = None
        self._auto = getattr(self, "_auto", {})

    def relevant(self, key):
        return elem_base(key) in self._relevant

    def run_trusted(self, uid, r):
        """Can replay use run r of unit uid? Not if a value it could not compute is in the spec's cone."""
        if r.fallback:
            return uid in self.sink_units()
        return not any(self.relevant(k) for k in r.inexact_keys)

    def sink_units(self):
        """Units that write nothing in the spec's cone of influence (trace printers, unused RVFI fields)."""
        if self._sinks is None:
            self._readers()
            self._sinks = {u for u in self.units if not self.units[u].get("rec")
                           and not any(self.relevant(k) for k in self._wr.get(u, ()))}
        return self._sinks

    def is_clock(self, key):
        """is `key` (or an alias sharing its waveform) one of the timeline's clocks?"""
        if self._clock_epoch is not self.vcd.edge_of:
            self._clock_codes = {self.vcd.code_of.get(c) for c in self.vcd.clocks} - {None} if hasattr(self.vcd, "clocks") else set()
            self._clock_epoch = self.vcd.edge_of
        return self.vcd.code_of.get(key) in self._clock_codes

    # --- compiled execution (chipctx.compile) ---------------------------------------------------
    def int_of(self, v):
        if type(v) is IntVal:
            return v.v
        if v is None:
            return None
        try:
            w, val, x, z = Engine._bits(v)
        except Exception:
            return None
        return None if (x or z) else val

    def value_int(self, key, k):
        """2-state int of `key` in the recording at state k, or None (X/Z or unknown)"""
        mk = (key, k)
        r = self._imemo.get(mk, _MISSING)
        if r is not _MISSING:
            return r
        if mk in self._computing:
            return None                    # re-entered while being computed (do not memoise)
        raw = self.vcd.raw(key, k)
        if raw is not None:
            r = None if ("x" in raw or "z" in raw) else int(raw, 2)
        elif is_elem(key) and k >= -1 and self._mem_writers(key):
            r = self._mem_int(key, k)
        else:
            cv = self.value(key, k)
            r = self.int_of(cv) if cv is not None else None
        self._imemo[mk] = r
        return r

    def _mem_writers(self, key):
        base = elem_base(key)
        ws = self._mw.get(base)
        if ws is None:
            ws = self._mw[base] = sorted((w for w in self.writer_units(key) if self.units[w]["seq"]), key=str)
        return ws

    def _mem_int(self, key, k):
        """int value of memory word `key` at state k (latest write by any writer; else its initial value)"""
        v = self._mem_value(self._mem_writers(key), key, k)
        return self.int_of(v) if v is not None else None

    def _exec(self, uid, kread, override):
        """one execution of unit uid for replay: compiled when possible, else the reference Run"""
        if self.fast:
            comp = self.compiler.unit(uid)
            if comp is not None:
                try:
                    r = run_compiled(self, uid, comp, kread, override)
                    self.stats["fast_runs"] += 1
                    return r
                except Exception:
                    self.stats["fast_fallback_runs"] += 1
        return Run(self, uid, kread, override=override)

    def _exec_rec(self, uid, kread):
        """cached execution on recorded values (no overrides)"""
        ck = (uid, kread)
        r = self._rcache.get(ck)
        if r is None:
            r = self._rcache[ck] = self._exec(uid, kread, None) if self.fast else self.run(uid, kread)
        return r

    def _wr_keys(self, uid):
        self._readers()
        return self._wr.get(uid, ())

    def _unit_name(self, uid):
        try:
            f, l = sorted(self.g.drivers[self.unit_drv(uid)].lines)[0]
            return f"{f.rsplit('/', 1)[-1]}:{l}"
        except Exception:
            return str(uid[:2])

    def horizon_hit(self, key):
        """is `key` read by a process replay cannot re-execute?"""
        b = elem_base(base_key(key))
        if b in self._hz_keys:
            return True
        return any(b.startswith(sc) and "." not in b[len(sc):] for sc in self._hz_scopes)

    @staticmethod
    def _clock_of(t):
        """hierarchical path of the posedge signal in a clocked block's event control."""
        if t[0] != "proc":
            return None
        body = t[1].body
        if body.kind != ST.Timed:
            return None
        found = []
        def walk(tm):
            k = str(tm.kind).split(".")[-1]
            if k == "SignalEvent":
                e = str(tm.edge).split(".")[-1]
                x = tm.expr
                if x.kind in (EK.NamedValue, EK.HierarchicalValue) and e in ("PosEdge", "BothEdges"):
                    found.append((e, x.symbol.hierarchicalPath))
            elif k == "EventList":
                for ev in tm.events:
                    walk(ev)
            elif k == "ImplicitEvent":
                pass
        try:
            walk(body.timing)
        except Exception:
            return None
        if not found:
            return None
        # the clock is the posedge signal that looks like a clock (async resets are also edges)
        for e, p in found:
            if "clk" in p.rsplit(".", 1)[-1].lower() or "clock" in p.lower():
                return p
        return found[0][1]

    def ticks(self, uid, k):
        """did the clock of clocked unit `uid` rise at edge k?"""
        if self._tick_epoch is not self.vcd.edge_of:          # set_clocks() rebuilt the timeline
            self._tick_sets, self._tick_epoch = {}, self.vcd.edge_of
        es = self._tick_sets.get(uid, 0)
        if es == 0:
            c = self.units[uid].get("clk")
            code = self.vcd.code_of.get(c) if c is not None else None
            es = self._tick_sets[uid] = self.vcd.edge_of.get(code) if code is not None else None
        return True if es is None else k in es

    def add_memory_port(self, rdata_key, addr_key, req_key, gnt_key, rvalid_key, image, word=4):
        """Model a testbench memory: rdata at a cycle with rvalid = image[addr] of the oldest
        granted request. Lets the search invert 'rdata should be X' into 'addr should be A'."""
        v = self.vcd
        def inv(k, want_cv, mask):
            try:
                _, want, _, _ = Engine._bits(want_cv)
            except Exception:
                return None
            if v.int(rvalid_key, k) != 1:
                return None
            j = k - 1
            while j >= 0 and not (v.int(req_key, j) == 1 and v.int(gnt_key, j) == 1):
                j -= 1
            if j < 0:
                return None
            cur = v.int(addr_key, j)
            m = mask if mask is not None else 0xFFFFFFFF
            cands = [a for a in image if (image[a] & m) == (want & m)]
            if not cands or cur is None:
                return None
            a = min(cands, key=lambda x: abs(x - cur))
            return addr_key, j, pyslang.ConstantValue(pyslang.SVInt(f"32'h{a:x}"))
        self.env[rdata_key] = inv
        self.env_addr_keys.add(addr_key)

    def mark_inputs_early(self, others=()):
        """DUT input ports are driven by the testbench; a change at an edge's exact timestamp
        is visible to flops at that edge (blocking TB assignment in the same time step).
        `others`: further recordings (e.g. the reference run) that must use the same rule."""
        dp = getattr(self, "dut_path", None)
        if not dp:
            return 0
        clk = {self.vcd.code_of.get(c) for c in self.clocks()}
        # inputs that are the DUT's own outputs looped back (same net) change after edges
        outc = {self.vcd.code_of.get(k2) for _, d, k2 in self.g.instances[dp]["ports"] if d == "Out"}
        n = 0
        for _, d, k2 in self.g.instances[dp]["ports"]:
            if d == "In" and k2 in self.vcd.code_of and self.vcd.code_of[k2] not in clk | outc:
                if not self._stimulus_only(k2):
                    continue      # derived from DUT state through testbench logic: changes after edges
                self.vcd.early.add(self.vcd.code_of[k2]); n += 1
                for o in others:
                    if k2 in o.code_of:
                        o.early.add(o.code_of[k2])
        # combinational functions of stimulus alone change at the stimulus' timestamps too
        memo = {}
        for key, uids in self.writers.items():
            if not uids or key not in self.vcd.code_of or self.vcd.code_of[key] in clk | outc:
                continue
            us = [self.units[u] for u in uids]
            if any(u.get("rec") or u["seq"] or u.get("kind") == "latch" for u in us):
                continue
            if self._stimulus_only(key, memo=memo):
                self.vcd.early.add(self.vcd.code_of[key]); n += 1
                for o in others:
                    if key in o.code_of:
                        o.early.add(o.code_of[key])
        return n

    def _stimulus_only(self, key, depth=0, memo=None):
        """Is `key` a function of testbench stimulus alone (recorded processes, constants), reached only
        through combinational logic? Such values change at the stimulus' own timestamps, which may
        coincide with an edge (the 'early' rule). Anything computed through a flop, latch or DUT
        output changes after an edge instead."""
        memo = {} if memo is None else memo
        if key in memo:
            return memo[key]
        memo[key] = True                         # combinational cycles: assume stimulus until shown otherwise
        res = True
        if depth > 60:
            res = False
        else:
            for uid in self.writer_units(key):
                u = self.units[uid]
                if u.get("rec"):
                    continue
                if u["seq"] or u.get("kind") == "latch":
                    res = False; break
                if not all(self._stimulus_only(r, depth + 1, memo) for r in u["reads"]
                           if not r.startswith(("inst:", "fn:")) and r != key):
                    res = False; break
        memo[key] = res
        return res

    def state_only(self):
        """Pretend the waveform holds only state (flop/latch outputs), primary inputs and clocks:
        hide every signal driven purely combinationally. The engine recomputes those by
        re-execution, so a large design only needs its registers dumped."""
        comb_only = set()
        for key, uids in self.writers.items():
            if uids and all(not self.units[u]["seq"] and self.units[u].get("kind") != "latch" for u in uids):
                comb_only.add(key)
        keep_codes = {self.vcd.code_of[c] for c in self.clocks() if c in self.vcd.code_of}
        hidden = 0
        for name in list(self.vcd.code_of):
            if name in comb_only and not self.is_primary(name) and self.vcd.code_of[name] not in keep_codes:
                del self.vcd.code_of[name]; hidden += 1
        # aliases share codes: drop names whose code now only belongs to hidden signals
        live = set(self.vcd.code_of.values())
        total = len(self.vcd.width)
        self.stats["hidden_signals"] = hidden
        return hidden, len(live), total

    def clocks(self):
        return sorted({u["clk"] for u in self.units.values() if u.get("clk")})

    @staticmethod
    def _const_elem(x):
        try:
            while x is not None and x.kind in (EK.RangeSelect, EK.MemberAccess) :
                x = x.value
            if x is None or x.kind != EK.ElementSelect:
                return None
            b = x.value
            if b.kind not in (EK.NamedValue, EK.HierarchicalValue) or not b.symbol.type.isUnpackedArray:
                return None
            c = x.selector.constant
            if c is None:
                return None
            return f"{b.symbol.hierarchicalPath}[{Engine._bits(c)[1]}]"
        except Exception:
            return None

    def uid_of(self, t, inst):
        # source locations repeat across instances of a module: identity includes the instance
        if t[0] == "port":
            return ("port", t[1], t[2].hierarchicalPath, locid(t[3].sourceRange))
        return (t[0], locid(t[1].location), inst, t[1].hierarchicalPath if t[0] == "netinit" else "")

    def unit_drv(self, uid):
        return min(self.units[uid]["drv"])

    def writes_of(self, st):
        lid = locid(st.sourceRange)
        if lid in self._wcache:
            return self._wcache[lid]
        out = set()

        def root(x):
            k = x.kind
            if k in (EK.NamedValue, EK.HierarchicalValue):
                out.add(x.symbol.hierarchicalPath)
            elif k in (EK.ElementSelect, EK.RangeSelect, EK.MemberAccess):
                root(x.value)
            elif k == EK.Concatenation:
                for o in x.operands:
                    root(o)
            elif k == EK.Conversion:
                root(x.operand)

        def cb(x):
            try:
                if x.kind == EK.Assignment:
                    root(x.left)
            except Exception:
                pass
            return True
        try:
            st.visit(cb)
        except Exception:
            pass
        self._wcache[lid] = out
        return out

    @staticmethod
    def _bits(cv):
        if type(cv) is IntVal:
            return cv.w, cv.v, 0, 0
        s = str(cv)
        if "..." in s and not isinstance(cv, str):
            # wide values print abbreviated: render every digit
            try:
                s = cv.value.toString(pyslang.LiteralBase.Hex, True, 1 << 24)
            except Exception:
                s = cv.toString(pyslang.LiteralBase.Hex, True, 1 << 24)
        if "'" not in s:
            v = int(s); return 32, v & 0xFFFFFFFF, 0, 0
        if s.startswith("-"):                       # negative signed literal: two's complement
            w0, v0, x0, z0 = Engine._bits(s[1:])
            return w0, (-v0) & ((1 << w0) - 1), x0, z0
        w, rest = s.split("'", 1)
        rest = rest.lstrip("s")
        base, digs = rest[0], rest[1:]
        w = int(w)
        if base == "b":
            val = int(digs.replace("x", "0").replace("z", "0").replace("?", "0") or "0", 2)
            xm = int("".join("1" if ch in "x" else "0" for ch in digs) or "0", 2)
            zm = int("".join("1" if ch in "z?" else "0" for ch in digs) or "0", 2)
            return w, val, xm, zm
        if base == "h":
            if any(ch in "xz?" for ch in digs):
                return w, 0, (1 << w) - 1, 0
            return w, int(digs, 16), 0, 0
        if base == "d":
            return w, int(digs), 0, 0
        if base == "o":
            return w, int(digs, 8), 0, 0
        return w, int(digs), 0, 0

    def case_match(self, sel, item, cond):
        w1, v1, x1, z1 = self._bits(sel)
        w2, v2, x2, z2 = self._bits(item)
        if cond == "WildcardJustZ":
            care = ~(z1 | z2)
            return (v1 & care) == (v2 & care) and not ((x1 | x2) & care)
        if cond == "WildcardXOrZ":
            care = ~(z1 | z2 | x1 | x2)
            return (v1 & care) == (v2 & care)
        if cond == "Inside":
            return v1 == v2 and x1 == x2
        return v1 == v2 and x1 == x2 and z1 == z2

    # --- values -----------------------------------------------------------------------------
    def value(self, key, k, sym=None):
        mk = (key, k)
        if mk in self.vmemo:
            return self.vmemo[mk]
        if mk in self._computing:
            return None                    # re-entered while being computed: unknown here, never memoised
        cv = None
        raw = self.vcd.raw(key, k)
        if raw is not None:
            signed = False
            try:
                signed = bool(sym.type.isSigned) if sym is not None else False
            except Exception:
                pass
            try:
                cv = pyslang.ConstantValue(pyslang.SVInt(f"{len(raw)}'{'s' if signed else ''}b{raw}"))
            except Exception:
                cv = None
            self.stats["v_vcd"] += 1
        elif mk not in self._computing and k >= -1:          # -1: the initial state, before the first edge
            self._computing.add(mk)
            try:
                ws = self.writer_units(key)
                if ws and not is_elem(key) and \
                        all(not self.units[u]["seq"] and self.units[u].get("kind") != "latch" for u in ws):
                    # combinational: compose what each writer writes. A partial write (x[i] = ..,
                    # assign x[i] = .. in a generate loop) must not read the value being computed.
                    cv = self._compose_comb(ws, key, k)
                    ws = ()
                for uid in ws:
                    u = self.units[uid]
                    if u["seq"] or u.get("kind") == "latch":
                        cv = self._scan_back(uid, key, k)
                    else:
                        r = self._exec_rec(uid, k)
                        cv = r.values.get(key)
                        if type(cv) is IntVal:
                            cv = cv.to_cv()
                    if cv is not None:
                        break
            finally:
                self._computing.discard(mk)
            self.stats["v_computed" if cv is not None else "v_unknown"] += 1
        if cv is None and k >= -1 and key in self.new_keys and not self.vcd.has(key) and mk not in self._computing:
            cv = self._unrecorded_comb_zero(key)       # only a signal the patch adds: never a guess for a dropped one
        if type(cv) is IntVal:
            cv = cv.to_cv()                # value() hands slang ConstantValues to its callers
        self.vmemo[mk] = cv
        return cv

    def _compose_comb(self, uids, key, k):
        """Value of an unrecorded signal written by combinational units, possibly slice by slice
        (assign x[i] = .. in a generate loop): each unit runs twice, with all its outputs first all
        zeros, then all ones; the bits of `key` that agree are the ones it writes. Filling every output
        also keeps an always_comb block that drives many outputs from rebuilding its siblings by
        running itself again. None if a writer cannot run, a written bit is unknown, or some bit is
        written by no unit."""
        sym = self.g.symbols.get(key)
        try:
            w = sym.type.bitWidth
        except Exception:
            return None
        if not w or getattr(sym.type, "isUnpackedArray", False):
            return None
        full = (1 << w) - 1
        out = covered = 0
        for uid in uids:
            got = []
            for ones in (False, True):
                r = self._exec(uid, k, self._fill_outputs(uid, key, w, ones))
                v = r.values.get(key)
                if r.fallback or key not in r.final or v is None or key in r.inexact_keys:
                    return None
                ww, vv, xm, zm = Engine._bits(v)
                got.append((vv & full, (xm | zm) & full))
            (v0, u0), (v1, u1) = got
            mine = ~(v0 ^ v1) & full                  # bits this unit sets regardless of the old value
            if (u0 | u1) & mine:
                return None
            out |= v0 & mine
            covered |= mine
        if covered != full:
            return None
        return pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{out:x}"))

    def _fill_outputs(self, uid, key, w, ones):
        """{key written by unit uid: all zeros or all ones} (whole-variable keys of known width)"""
        fo = self._fill_cache.get((uid, ones))
        if fo is None:
            fo = {}
            for x in self._wr_keys(uid):
                if is_elem(x):
                    continue
                sym = self.g.symbols.get(x)
                try:
                    ww = sym.type.bitWidth
                    if not ww or getattr(sym.type, "isUnpackedArray", False):
                        continue
                except Exception:
                    continue
                fo[x] = pyslang.ConstantValue(pyslang.SVInt(f"{ww}'h{((1 << ww) - 1) if ones else 0:x}"))
            self._fill_cache[(uid, ones)] = fo
        if key not in fo:
            fo = dict(fo)
            fo[key] = pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{((1 << w) - 1) if ones else 0:x}"))
        return fo

    def _unrecorded_comb_zero(self, key):
        """A signal a patch added (self.new_keys, set by chipctx.validate.patch_units) that only combinational units drive,
        slice by slice: those units are all new, so replay re-executes every one of them in each state's
        fixpoint and composes the full value; the bits a unit does not write start from 0."""
        ws = self.writer_units(key)
        if not ws or any(self.units[u]["seq"] or self.units[u].get("kind") == "latch" for u in ws):
            return None
        sym = self.g.symbols.get(key)
        try:
            w = sym.type.bitWidth
        except Exception:
            return None
        if not w or getattr(sym.type, "isUnpackedArray", False):
            return None
        return pyslang.ConstantValue(pyslang.SVInt(f"{w}'h0"))

    def _scan_back(self, uid, key, k, limit=200000):
        """Value of a state element (flop, latch, memory word) that is not traced: walk back to
        the last cycle where its writer actually wrote it. Memories never need to be dumped."""
        u = self.units[uid]
        if u["seq"] and is_elem(key) and not self.vcd.has(key):
            # a memory word: the latest write by ANY of its writers (e.g. two RAM ports), not just this one
            ws = sorted((w for w in self.writer_units(key) if self.units[w]["seq"]), key=str) or [uid]
            return self._mem_value(ws, key, k)
        j, path = k, []
        cv = None
        while j >= 0 and len(path) < limit:
            if (key, j) in self.vmemo and self.vmemo[(key, j)] is not None:
                cv = self.vmemo[(key, j)]; break
            raw = self.vcd.raw(key, j) if j != k else None
            if raw is not None:
                cv = self.value(key, j); break
            path.append(j)
            if u["seq"]:
                if self.ticks(uid, j) and j >= 1:
                    r = self._exec_rec(uid, j - 1)
                    if key in r.final and not r.fallback:
                        cv = r.values.get(key); cv = cv.to_cv() if type(cv) is IntVal else cv; break
            else:                                   # latch: transparent when it writes
                r = self._exec_rec(uid, j)
                if key in r.final and not r.fallback:
                    cv = r.values.get(key); cv = cv.to_cv() if type(cv) is IntVal else cv; break
            j -= 1
        for jj in path:
            self.vmemo[(key, jj)] = cv
        self.stats["scan_steps"] += len(path)
        return cv

    def _mem_value(self, uids, key, k):
        """Memory word `key` at state k: the value written by the latest write at an edge <= k among its
        writer units. Uses a write log per writer unit (one execution per edge, built once)."""
        import bisect as _b
        best = None                                  # (edge, uid)
        for uid in uids:
            log = self._wlog.get(uid)
            if log is None:
                log = self._wlog[uid] = {"upto": 1, "keys": collections.defaultdict(list)}
            j = log["upto"]
            while j <= k:
                if self.ticks(uid, j):
                    r = self._exec_rec(uid, j - 1)
                    if not r.fallback:
                        for kk in r.final:
                            if is_elem(kk):
                                log["keys"][kk].append(j)
                j += 1
            log["upto"] = max(log["upto"], j)
            js = log["keys"].get(key)
            i = _b.bisect_right(js, k) - 1 if js else -1
            if i >= 0 and (best is None or js[i] > best[0]):
                best = (js[i], uid)
        self.stats["scan_steps"] += 1
        if best is None:
            return self.mem_initial(key)
        return self._exec_rec(best[1], best[0] - 1).values.get(key)     # IntVal or ConstantValue

    def init_memory(self, key, image, width, depth=None):
        """Initial contents of memory `key` (loaded before time 0 by $readmemh / DPI / a backdoor, which
        replay does not re-execute): image = {word index: int}. Words outside the image start at 0."""
        self.mem_init[key] = (dict(image), width, depth)

    def mem_initial(self, key):
        r = self._mi.get(key, _MISSING)
        if r is _MISSING:
            r = self._mi[key] = self._mem_initial(key)
        return r

    def _mem_initial(self, key):
        """Value of a memory word before any write: its initial image, else zero (2-state simulators such
        as Verilator zero-initialise; checked by null replay) for untraced unpacked arrays."""
        base = elem_base(key)
        idx = key[len(base):] if base != key else ""
        idx = idx[1:] if idx.startswith("[") else idx
        m = self.mem_init.get(base)
        if m is None and idx and not self.vcd.has(key):
            sym = self.g.symbols.get(base)
            try:
                if sym is not None and sym.type.isUnpackedArray:
                    w = sym.type.elementType.bitWidth
                    return pyslang.ConstantValue(pyslang.SVInt(f"{w}'h0"))
            except Exception:
                return None
        if m is None or not idx:
            return None
        try:
            i = int(idx.rstrip("]"))
        except ValueError:
            return None
        image, w, depth = m
        v = image.get(i % depth if depth else i, 0)
        return pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{v:x}"))

    def run(self, uid, kread):
        ck = (uid, kread)
        r = self.cache.get(ck)
        if r is None:
            r = self.cache[ck] = Run(self, uid, kread)
            self.stats["runs"] += 1
            self.stats["fallback"] += r.fallback
        return r

    # --- temporal value replacement ("which input carried the error") -----------------------
    @staticmethod
    def same(a, b):
        mask = None
        if isinstance(b, tuple):
            b, mask = b
        if a is None or b is None:
            return False
        if mask is not None:
            try:
                wa, va, xa, za = Engine._bits(a); wb, vb, xb, zb = Engine._bits(b)
            except Exception:
                return False
            return not ((xa | za) & mask) and (va & mask) == (vb & mask)
        try:
            wa, va, xa, za = Engine._bits(a); wb, vb, xb, zb = Engine._bits(b)
        except Exception:
            return str(a) == str(b)
        if xa or xb or za or zb:
            return False
        return va == vb

    def candidates(self, key, k, cur, width_hint=None, W=None, limit=24, out_cur=None, out_exp=None):
        """Replacement values for input `key`: algebraic deltas that would carry the expected
        output change (copy / mux-data: exp itself; add: x + (exp - y); xor/mask: x ^ (exp ^ y)),
        every value for narrow signals, then values `key` actually took in other cycles of
        this run (most frequent first)."""
        alg = []
        try:
            wx, vx, xx, zx = Engine._bits(cur) if cur is not None else (None, 0, 1, 0)
            if cur is not None and not (xx or zx):
                mkx = lambda v: pyslang.ConstantValue(pyslang.SVInt(f"{wx}'h{v & ((1 << wx) - 1):x}"))
                if wx <= 4:
                    alg += [mkx(v) for v in range(1 << wx) if v != vx]
                if out_cur is not None and out_exp is not None:
                    e_cv, e_mask = out_exp if isinstance(out_exp, tuple) else (out_exp, None)
                    wy, vy, xy, zy = Engine._bits(out_cur); we, ve, xe, ze = Engine._bits(e_cv)
                    if not (xy or zy):
                        dv, dx = ve - vy, ve ^ vy
                        vs = [ve, vx + dv, vx ^ dx]
                        for sh in (1, 2, 3):                 # the input may be a shifted / re-sliced form
                            vs += [vx + (dv << sh), vx ^ (dx << sh), vx + (dv >> sh), vx ^ (dx >> sh),
                                   ve << sh, ve >> sh]
                        for v in vs:
                            if (v & ((1 << wx) - 1)) != vx:
                                alg.append(mkx(v))
        except Exception:
            pass
        W = W or self.cycle_window
        code = self.vcd.code_of.get(key)
        out, seen = [], set()
        cur_s = self.vcd.raw(key, k)
        if code is not None:
            cnt = collections.Counter()
            for kk in range(max(0, k - W), min(self.vcd.ncycles, k + W + 1)):
                r = self.vcd.raw(key, kk)
                if r is not None and r != cur_s and "x" not in r and "z" not in r:
                    cnt[r] += 1
            for r, _ in cnt.most_common(limit):
                out.append(pyslang.ConstantValue(pyslang.SVInt(f"{len(r)}'b{r}")))
            if cur_s is not None and len(cur_s) == 1 and cur_s in "01" and not out:
                out.append(pyslang.ConstantValue(pyslang.SVInt(f"1'b{'1' if cur_s == '0' else '0'}")))
        else:
            cnt, rep_ = collections.Counter(), {}
            cs = str(cur) if cur is not None else None
            Wc = min(W, 48)
            for kk in range(max(0, k - Wc), min(self.vcd.ncycles, k + Wc + 1)):
                v = self.value(key, kk)
                if v is not None and str(v) != cs and not (callable(getattr(v, "hasUnknown", None)) and v.hasUnknown()):
                    cnt[str(v)] += 1; rep_[str(v)] = v
            out = [rep_[x] for x, _ in cnt.most_common(limit)]
        seen_s, res = set(), []
        for c in alg + out:
            if str(c) not in seen_s:
                seen_s.add(str(c)); res.append(c)
        return res

    def is_primary(self, key):
        """Testbench-driven DUT inputs (clock, reset, memory read data, ...) are ground truth:
        never 'repair' them. DUT = the instance named by self.dut (default: ibex_top)."""
        if key in self._prim:
            return self._prim[key]
        res = False
        dp = getattr(self, "dut_path", None)
        if dp:
            if not key.startswith(dp + "."):
                res = True                                  # testbench
            elif "." not in key[len(dp) + 1:]:
                res = any(k2 == key and dr == "In" for _, dr, k2 in self.g.instances[dp]["ports"])
            self._prim[key] = res
            return res
        dut = getattr(self, "dut", None)
        for path, inst in self.g.instances.items():
            if inst.get("module") == (dut or "ibex_top"):
                if key.startswith(path + ".") and "." not in key[len(path) + 1:]:
                    res = any(k2 == key and dr == "In" for _, dr, k2 in inst["ports"])
                elif not key.startswith(path + "."):
                    # outside the DUT altogether (testbench)
                    res = res or key.count(".") <= 1
                break
        self._prim[key] = res
        return res

    def _is_copy(self, uid):
        t = self.units[uid]["t"]
        if t[0] == "port":
            return True
        x = None
        if t[0] == "assign":
            x = t[1].assignment.right
        elif t[0] == "netinit":
            x = t[2]
        if x is None:
            return False
        while x.kind in (EK.Conversion, EK.RangeSelect, EK.ElementSelect, EK.MemberAccess) and x.kind != EK.NamedValue:
            x = x.operand if x.kind == EK.Conversion else x.value
        return x.kind in (EK.NamedValue, EK.HierarchicalValue)

    def _dist(self, out, exp):
        cv, mask = exp if isinstance(exp, tuple) else (exp, None)
        try:
            w1, a, x1, z1 = Engine._bits(out); w2, b, x2, z2 = Engine._bits(cv)
        except Exception:
            return None
        if x1 or z1:
            return None
        m = mask if mask is not None else (1 << max(w1, w2)) - 1
        return bin((a ^ b) & m).count("1")

    def hill_climb(self, uid, kr, rk, cur, key, exp, rounds=4):
        """invert the unit locally: greedily flip single input bits towards the expected output."""
        try:
            w, v, xm, zm = Engine._bits(cur)
        except Exception:
            return None
        if xm or zm or w > 64:
            return None
        mk = lambda val: pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{val & ((1 << w) - 1):x}"))
        d0 = self._dist(self.run_ov(uid, kr, {rk: mk(v)}).value_of(key), exp)
        if d0 is None:
            return None
        for _ in range(rounds):
            best = (d0, None)
            for b in range(w):
                c = v ^ (1 << b)
                d = self._dist(self.run_ov(uid, kr, {rk: mk(c)}).value_of(key), exp)
                if d is not None and d < best[0]:
                    best = (d, c)
            self.stats["climb_steps"] += 1
            if best[1] is None:
                return None
            d0, v = best
            if d0 == 0:
                return mk(v)
        return None

    def care_mask(self, uid, kr, rk, cv, key, exp):
        """bits of the repairing value cv that matter for repairing `key`."""
        w, v, xm, zm = Engine._bits(cv)
        if w > 64:
            return None
        mask = 0
        for b in range(w):
            alt = pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{(v ^ (1 << b)):x}"))
            if not self.same(self.run_ov(uid, kr, {rk: alt}).value_of(key), exp):
                mask |= 1 << b
        return mask or None

    def observed(self, key, k, W=None):
        """integer values `key` takes in cycles around k (the run's own value statistics)."""
        W = W or self.cycle_window
        ck = (key, k // 64)
        if ck in self._obs:
            return self._obs[ck]
        vals = set()
        if self.vcd.has(key):
            for kk in range(max(0, k - W), min(self.vcd.ncycles, k + W + 1)):
                v = self.vcd.int(key, kk)
                if v is not None:
                    vals.add(v)
        else:
            for kk in range(max(0, k - 48), min(self.vcd.ncycles, k + 49)):
                cv = self.value(key, kk)
                if cv is not None:
                    try:
                        w, v, x, z = Engine._bits(cv)
                        if not (x or z):
                            vals.add(v)
                    except Exception:
                        pass
        self._obs[ck] = vals
        return vals

    def surprise(self, key, k, ex):
        """0 if the expected value (on its care bits) occurs on this signal elsewhere in the
        run, else 1."""
        cv, mask = ex if isinstance(ex, tuple) else (ex, None)
        try:
            w, v, x, z = Engine._bits(cv)
        except Exception:
            return 1
        m = mask if mask is not None else (1 << w) - 1
        return 0 if any((o & m) == (v & m) for o in self.observed(key, k)) else 1

    def run_ov(self, uid, kread, override):
        ck = (uid, kread, tuple(sorted((k, str(v)) for k, v in override.items())))
        r = self.cache.get(ck)
        if r is None:
            r = self.cache[ck] = Run(self, uid, kread, override=override)
            self.stats["ov_runs"] += 1
        return r

    def repair(self, targets, k0, max_nodes=4000):
        """targets: [(key, expected ConstantValue)]. Follow, backwards in time, only the
        inputs whose replacement by a value they took elsewhere in the run makes the
        output equal its expected value. Returns (driver order, info, terminal nodes):
        a terminal is a wrong (key, cycle) none of whose single inputs can repair it,
        i.e. where the error is *introduced* given its inputs."""
        import heapq, itertools
        order, info, terminals = [], {}, []
        self._dc = getattr(self, "_dc", {})
        tie = itertools.count()
        q = [((0, 0) if self.order_mode == "surprise" else 0, next(tie), key, k0, exp, 0, 0, None) for key, exp in targets]
        self.rnodes = []                 # narrative: one record per explained (signal, cycle)
        seen = set()
        kmin = k0 - self.cycle_window
        while q and len(seen) < max_nodes:
            _, _, key, k, exp, depth, cost, parent = heapq.heappop(q)
            sk = (key, k, str(exp[0]) + str(exp[1]) if isinstance(exp, tuple) else str(exp))
            if sk in seen or k < kmin or k < 0:
                continue
            seen.add(sk)
            units = list(self.writer_units(key))
            if not units:
                terminals.append((key, k, "no writer")); continue
            progressed = False
            for uid in units:
                u = self.units[uid]
                if u["seq"] and not self.ticks(uid, k):
                    # this flop's clock did not rise at edge k: it simply held its value
                    hp = (cost, depth + 1) if self.order_mode == "surprise" else depth + 1
                    heapq.heappush(q, (hp, next(tie), key, k - 1, exp, depth + 1, cost, parent)); progressed = True
                    continue
                kr = k - 1 if u["seq"] else k
                if kr < 0:
                    continue
                base = self.run(uid, kr)
                drvs, ext, held = base.explain(key)
                if base.fallback:
                    terminals.append((key, k, "fallback")); continue
                if held and u.get("kind") == "latch":
                    kr = k - 1                       # closed latch keeps last cycle's value
                nid = len(self.rnodes)
                self.rnodes.append(dict(key=key, k=k, exp=exp, cur=None, parent=parent, shown=[], held=held,
                                        terminal=False, unit=u["t"][0]))
                if held:
                    hp = (cost, depth + 1) if self.order_mode == "surprise" else depth + 1
                    heapq.heappush(q, (hp, next(tie), key, kr, exp, depth + 1, cost if self.order_mode == "surprise" else cost + 1, nid)); progressed = True
                if exp is None:
                    # unguided: no expected value here; keep tracing every causal input (why-slice
                    # semantics), one unit of cost per unguided hop
                    xl = base.explain_lines(key) if not held else set()
                    for d in drvs:
                        if d not in info:
                            info[d] = (k, depth); order.append(d)
                    self.rnodes[nid].update(cur=base.value_of(key), shown=list(drvs) if not held else [],
                                            xlines=sorted(xl), terminal=False, prim_only=False, surprise=cost,
                                            unguided=True)
                    for x in ext:
                        if x != key and not self.is_primary(x):
                            heapq.heappush(q, ((cost + 1, depth + 1), next(tie), x, kr, None, depth + 1, cost + 1, nid))
                    progressed = True
                    continue
                # a clocked register that reads itself (q <= f(q, ..): accumulators, toggles, counters)
                # can be explained by its own previous state being wrong: follow it back in time
                cand_keys = sorted(x for x in ext if x in base.bound and (x != key or u["seq"]) and not self.is_primary(x))
                # infeasible = a pure COPY of testbench inputs is demanded to differ (reset, fetched
                # instruction word, ...). Logic computing a wrong value from correct inputs is the
                # opposite: the error is introduced right here.
                prim_only = bool(ext) and not cand_keys and any(self.is_primary(x) for x in ext) and self._is_copy(uid)
                out_cur = base.value_of(key)
                pushes, shown, xlines = [], [], set()
                env_k = kr
                for rk in cand_keys:
                    cur = base.override.get(rk) or self.value(rk, kr)
                    hit = None
                    for cv in self.candidates(rk, kr, cur, out_cur=out_cur, out_exp=exp):
                        r2 = self.run_ov(uid, kr, {rk: cv})
                        if self.same(r2.value_of(key), exp):
                            hit = cv; break
                    if hit is None and self.climb:
                        hit = self.hill_climb(uid, kr, rk, cur, key, exp)
                    if hit is not None:
                        pushes.append((rk, (hit, self.care_mask(uid, kr, rk, hit, key, exp))))
                        shown += [d for d in (base.explain_path(key, rk) if self.path_only else drvs) if d not in shown]
                        xlines |= getattr(base, "_last_path_lines", frozenset())
                        self.stats["repairs"] += 1
                # environment inversion: a demanded change of a memory's read data becomes a
                # demanded change of the address that was requested (rdata = mem[addr])
                if not pushes and self.env:
                    for x in ext:
                        m = self.env.get(x)
                        if m is None:
                            continue
                        ov = self.value(x, kr)
                        for cv in self.candidates(x, kr, ov, out_cur=out_cur, out_exp=exp) + [exp[0] if isinstance(exp, tuple) else exp]:
                            r2 = self.run_ov(uid, kr, {x: cv})
                            if not self.same(r2.value_of(key), exp):
                                continue
                            inv = m(kr, cv, self.care_mask(uid, kr, x, cv, key, exp))
                            if inv:
                                akey, ak, aval = inv
                                pushes.append((akey, (aval, None))); env_k = ak
                                shown += [d for d in base.explain_path(key, x) if d not in shown]
                                xlines |= getattr(base, "_last_path_lines", frozenset())
                                self.stats["env_inversions"] += 1
                            break
                        if pushes:
                            break
                if not pushes and not held:
                    # no single input explains the wrong value: show the statement that produced it
                    fd = base.final.get(key)
                    shown = [base.defs[fd][0]] if fd is not None and base.defs[fd][0] is not None else drvs[:1]
                    if fd is not None:
                        xlines |= base.deflines[fd]
                        for c in base.defs[fd][2]:          # its guarding decisions
                            xlines |= base.deflines[c]
                add = 0
                for d in shown:
                    if d not in info:
                        info[d] = (k, depth); order.append(d); add += self._dcost(d)
                self.rnodes[nid].update(cur=out_cur, shown=list(shown), terminal=not pushes and not held,
                                        xlines=sorted(xlines), prim_only=prim_only and not pushes and not held,
                                        surprise=cost)
                ncost = cost + add + 1
                if self.unguided and not pushes and not held:
                    for x in ext:
                        if x != key and not self.is_primary(x):
                            heapq.heappush(q, ((cost + 1, depth + 1), next(tie), x, kr, None, depth + 1, cost + 1, nid))
                for rk, ex in pushes:
                    kr_push = env_k if (self.env and rk in self.env_addr_keys) else kr
                    if self.order_mode == "surprise":
                        sc = cost + self.surprise(rk, kr, ex)
                        prio, cst = (sc, depth + 1), sc
                    else:
                        prio, cst = ((depth + 1) if self.order_mode == "bfs" else ncost), ncost
                    heapq.heappush(q, (prio, next(tie), rk, kr_push, ex, depth + 1, cst, nid))
                    progressed = True
            if not progressed:
                terminals.append((key, k, "no single-input repair"))
        self.stats["repair_nodes"] = len(seen)
        return order, info, terminals

    def narrative_tree(self, k0, root_prefix="", fix_drv=frozenset()):
        """Depth-first rendering of the repair tree: infeasible subtrees (every leaf needs a
        primary input such as reset or instruction memory to differ) are dropped, children are
        visited most-plausible first (lowest surprise), and pure renaming hops are folded.
        Returns (text, tokens until a fix line, number of steps rendered)."""
        from chipctx.slice import ntok, file_lines
        import os, sys
        N = self.rnodes
        kids = collections.defaultdict(list)
        for i, n in enumerate(N):
            kids[n["parent"]].append(i)
        dead = {}
        order = sorted(range(len(N)), key=lambda i: -i)        # children were created after parents
        for i in order:
            ch = kids.get(i, [])
            if not ch:
                dead[i] = bool(N[i].get("prim_only"))
            else:
                dead[i] = all(dead[c] for c in ch)
        sk = lambda key: key[len(root_prefix):] if key.startswith(root_prefix) else key
        def fmt(cv):
            if cv is None:
                return "?"
            if isinstance(cv, tuple):
                v, m = cv
                w, val, _, _ = Engine._bits(v)
                return f"{val & m:#x}/{m:#x}" if m is not None and m != (1 << w) - 1 else f"{val:#x}"
            try:
                return f"{Engine._bits(cv)[1]:#x}"
            except Exception:
                return str(cv)
        lines, shown, until = [], set(), None
        steps = 0
        sys.setrecursionlimit(100000)
        def emit_src(n):
            nonlocal until
            xl = n.get("xlines") or []
            for f, l in xl:
                if (f, l) in shown:
                    continue
                shown.add((f, l))
                fl = file_lines(f)
                src = fl[l - 1].strip() if l - 1 < len(fl) else ""
                lines.append(f"      {os.path.basename(f)}:{l}: {src}")
            if until is None and (any(d in self.fix_set for d in n["shown"]) or any((f, l) in self.fix_lines for f, l in xl)):
                until = ntok("\n".join(lines))
        def visit(i, indent):
            nonlocal steps
            n = N[i]
            # fold a chain of held / pure-rename hops into one line
            names, j, folded = [sk(n["key"])], i, []
            while True:
                ch = [c for c in kids.get(j, []) if not dead[c]]
                if len(ch) != 1:
                    break
                c = N[ch[0]]
                if str(c["cur"]) != str(N[j]["cur"]) or fmt(c["exp"]) != fmt(N[j]["exp"]) or c.get("terminal") \
                        or bool(c.get("unguided")) != bool(N[j].get("unguided")):
                    break
                folded.append(N[j]); j = ch[0]
                if sk(c["key"]) != names[-1]:
                    names.append(sk(c["key"]))
            span = f"{n['k'] - k0:+d}" if N[j]["k"] == n["k"] else f"{n['k'] - k0:+d}..{N[j]['k'] - k0:+d}"
            tag = ("   <== nothing upstream explains it" if N[j].get("terminal") else "")
            if N[j].get("unguided"):
                lines.append(f"{'  ' * indent}[{span}] {' = '.join(names[:3])}{' = ...' if len(names) > 3 else ''}"
                             f" is {fmt(N[j]['cur'])}  (influences the above; expected value unknown)")
            else:
                lines.append(f"{'  ' * indent}[{span}] {' = '.join(names[:3])}{' = ...' if len(names) > 3 else ''}"
                             f" is {fmt(N[j]['cur'])}, should be {fmt(N[j]['exp'])}{tag}")
            steps += 1
            for fn in folded:
                emit_src(fn)
            emit_src(N[j])
            ch = [c for c in kids.get(j, []) if not dead[c]]
            ch.sort(key=lambda c: (N[c].get("surprise", 0), c))
            for c in ch:
                visit(c, min(indent + 1, 12))
        for r in [i for i in kids.get(None, []) if not dead[i]]:
            visit(r, 0)
        return "\n".join(lines), until, steps

    def narrative_search(self, k0, root_prefix=""):
        """Render the search in its own priority order: value-consistent (guided) chains first,
        then the unguided causal frontier hop by hop. Infeasible subtrees are dropped, each
        source line is printed once, consecutive renaming hops are folded.
        Returns (text, tokens until a fix line, steps)."""
        from chipctx.slice import ntok, file_lines
        import os
        N = self.rnodes
        kids = collections.defaultdict(list)
        for i, n in enumerate(N):
            kids[n["parent"]].append(i)
        dead = {}
        for i in sorted(range(len(N)), key=lambda i: -i):
            ch = kids.get(i, [])
            dead[i] = bool(N[i].get("prim_only")) if not ch else all(dead[c] for c in ch)
        sk = lambda key: key[len(root_prefix):] if key.startswith(root_prefix) else key
        def fmt(cv):
            if cv is None:
                return "?"
            if isinstance(cv, tuple):
                v, m = cv
                w, val, _, _ = Engine._bits(v)
                return f"{val & m:#x}/{m:#x}" if m is not None and m != (1 << w) - 1 else f"{val:#x}"
            try:
                return f"{Engine._bits(cv)[1]:#x}"
            except Exception:
                return str(cv)
        lines, shown, until, steps, last = [], set(), None, 0, None
        for i, n in enumerate(N):
            if dead.get(i):
                continue
            xl = n.get("xlines") or []
            new = [(f, l) for f, l in xl if (f, l) not in shown]
            sig = (str(n["cur"]), fmt(n["exp"]))
            if n["held"] and not new:
                continue
            if last is not None and sig == last[0] and not new and not n.get("terminal"):
                continue                       # pure renaming hop of the previous step
            g = "" if not n.get("unguided") else "  (influences it; expected value unknown)"
            tag = "   <== nothing upstream explains it" if n.get("terminal") else ""
            lines.append(f"[{n['k'] - k0:+d}] {sk(n['key'])} is {fmt(n['cur'])}"
                         + ("" if n.get("unguided") else f", should be {fmt(n['exp'])}") + tag + g)
            steps += 1
            for f, l in new:
                shown.add((f, l))
                fl = file_lines(f)
                lines.append(f"      {os.path.basename(f)}:{l}: {fl[l - 1].strip() if l - 1 < len(fl) else ''}")
            if until is None and (any(d in self.fix_set for d in n["shown"]) or any((f, l) in self.fix_lines for f, l in xl)):
                until = ntok("\n".join(lines))
            last = (sig, i)
        return "\n".join(lines), until, steps

    def narrative(self, k0, root_prefix="", fix_drv=frozenset()):
        """Render the repair search as a value-annotated causal explanation, in search order.
        Each step: cycle offset, signal, actual vs expected value, and (once per statement) the
        verbatim source of the statement that produced it. Returns (text, tokens until a
        fix statement first appears or None)."""
        from chipctx.slice import ntok, file_lines
        import os
        lines, shown_once, until = [], set(), None
        sk = lambda key: key[len(root_prefix):] if key.startswith(root_prefix) else key
        def fmt(cv):
            if isinstance(cv, tuple):
                v, m = cv
                w, val, _, _ = Engine._bits(v)
                if m is not None and m != (1 << w) - 1:
                    return f"{val & m:#x} (bits {m:#x})"
                return f"{val:#x}"
            try:
                return f"{Engine._bits(cv)[1]:#x}"
            except Exception:
                return str(cv)
        for i, n in enumerate(self.rnodes):
            if n["held"] and not n["shown"]:
                lines.append(f"[{n['k'] - k0:+d}] {sk(n['key'])} held from previous cycle")
                continue
            tag = "  <== no single input explains this (error introduced here?)" if n["terminal"] else ""
            lines.append(f"[{n['k'] - k0:+d}] {sk(n['key'])} = {fmt(n['cur'])}, should be {fmt(n['exp'])}{tag}")
            xl = n.get("xlines") or sorted(set().union(*[self.g.drivers[d].lines for d in n["shown"]])) if n["shown"] else []
            for f, l in xl:
                if (f, l) in shown_once:
                    continue
                shown_once.add((f, l))
                src = file_lines(f)[l - 1].rstrip() if l - 1 < len(file_lines(f)) else ""
                lines.append(f"      {os.path.basename(f)}:{l}: {src.strip()}")
            if until is None and (any(d in fix_drv for d in n["shown"]) or any((f, l) in self.fix_lines for f, l in xl)):
                until = ntok("\n".join(lines))
        return "\n".join(lines), until

    # --- the slice -----------------------------------------------------------------------------
    def writer_units(self, key):
        if key in self.writers:
            return self.writers[key]
        if key in self.elem_writers:
            return self.elem_writers[key]
        b = elem_base(key)
        return self.writers.get(b, ())

    def _dcost(self, d):
        c = self._dc.get(d)
        if c is None:
            from chipctx.slice import line_tokens
            c = self._dc[d] = 1 + sum(line_tokens(f, l) for f, l in self.g.drivers[d].lines)
        return c

    # ------------------------------------------------------------------------------------------
    # Forward replay: re-simulate the recorded run with some values forced, event-driven, only
    # where something actually changes. Basis for certified counterfactuals and patch checks.
    # ------------------------------------------------------------------------------------------
    def _readers(self):
        if getattr(self, "_rd", None) is None:
            rd = collections.defaultdict(set)
            for uid, u in self.units.items():
                if u.get("rec"):
                    continue                      # recorded process: never re-executed by replay
                for x in u["reads"]:
                    rd[x].add(uid)
                if u["t"][0] == "port" and u["t"][1] == "Out":
                    rd[u["t"][2].hierarchicalPath].add(uid)
            self._rd = rd
            wr = collections.defaultdict(set)
            for key, uids in self.writers.items():
                for uid in uids:
                    wr[uid].add(key)
            self._wr = wr
        return self._rd

    def _is_unpacked(self, key):
        sym = self.g.symbols.get(key)
        try:
            return bool(sym.type.isUnpackedArray) if sym is not None else False
        except Exception:
            return False

    def readers_of(self, key):
        rd = self._readers()
        return rd.get(key) or rd.get(elem_base(key), set())

    def replay(self, forced, k_end, max_runs=60000, always=(), k_start=None, stop_keys=None, monitor=None,
               monitor_every=64):
        """forced: {(key, k): ConstantValue}. `always`: units re-executed at every cycle (a patched
        design's changed statements). Returns {k: {key: new value}} for every value that differs
        from the recorded run, for cycles start..k_end.

        Validity horizon: replay is exact for states k < self.horizon[0]. A process that cannot be
        re-executed (testbench stimulus, $urandom, ...) is taken from the recording, which describes
        its behaviour only while every value it reads is unchanged. At the first state where replay
        changes such a value, replay stops and sets self.horizon = (k, key); None = the whole range
        is exact.

        monitor(ch, k) is called every `monitor_every` states (and at the end) with the changes so far;
        returning True stops the replay there (self.stopped_at = k), e.g. at a checker failure.

        With the native core built (chipctx/native.py) the same algorithm runs in C++ and returns a
        read-only mapping with the same contents; self.native = False (or CHIPCTX_NATIVE=0) forces Python."""
        if self.fast and self.native:
            from chipctx import native
            if native.available(self):
                return native.replay(self, forced, k_end, max_runs, always, k_start, stop_keys, monitor, monitor_every)
        self._readers()
        self.horizon = None
        self.stopped_at = None
        self.finished_at = None          # state at which a re-executed process ran $finish
        ch = collections.defaultdict(dict)
        for (key, k), cv in forced.items():
            ch[k][key] = cv
        fk = set(forced)
        k0 = min([k for _, k in forced] + ([k_start] if k_start is not None else []))
        always = {u for u in always if not self.units[u].get("rec")}
        # latches are level-sensitive: they run in every state's combinational fixpoint (always_comb holds
        # them); the edge step only carries a changed latch value into the next state (held if closed)
        always_comb = [u for u in always if not self.units[u]["seq"]]
        always_seq = [u for u in always if self.units[u]["seq"]]
        latch_rerun = set()
        runs = 0
        lost = None                        # (state, reason): a changed unit replay could not re-execute
        k = k0 - 1
        def differs(key, k, new):
            if type(new) is IntVal:
                oi = self.value_int(key, k)
                if oi is not None:
                    return oi != new.v
            old = self.value(key, k)
            return not Engine.same(new, old) if old is not None else True
        full = self.full_from
        all_comb = [u for u, x in self.units.items() if not x["seq"] and not x.get("rec")] if full is not None else []
        all_seq = [u for u, x in self.units.items() if x["seq"] and not x.get("rec")] if full is not None else []
        for k in range(k0, k_end + 1):
            # combinational fixpoint inside cycle k
            work = collections.deque(always_comb)
            if full is not None and k >= full:       # past the recording: nothing recorded to reuse
                work.extend(u for u in all_comb if u not in always_comb)
            work.extend(u for u in latch_rerun if u not in always_comb)
            latch_rerun = set()
            for key in list(ch[k]):
                work.extend(u for u in self.readers_of(key) if not self.units[u]["seq"])
            queued = set(work)
            while work and runs < max_runs:
                uid = work.popleft(); queued.discard(uid)
                r = self._exec(uid, k, ch[k]); runs += 1
                if r.finished and self.finished_at is None:
                    self.finished_at = k
                if r.fallback or r.inexact:
                    if not self.run_trusted(uid, r):
                        lost = (k, f"cannot re-execute {self._unit_name(uid)}")
                        break
                    self.stats["replay_sink_fallback"] += 1
                    if r.fallback:
                        continue
                for key, new in r.values.items():
                    if (key, k) in fk or self.is_automatic(key) or key in r.inexact_keys:
                        continue
                    prev = ch[k].get(key)
                    if differs(key, k, new):
                        if prev is None or str(prev) != str(new):
                            ch[k][key] = new
                            for u2 in self.readers_of(key):
                                if not self.units[u2]["seq"] and u2 not in queued:
                                    work.append(u2); queued.add(u2)
                    elif prev is not None:
                        del ch[k][key]
                        for u2 in self.readers_of(key):
                            if not self.units[u2]["seq"] and u2 not in queued:
                                work.append(u2); queued.add(u2)
            if lost is not None:
                self.horizon = lost
                self.stats["replay_horizon"] = k
                break
            hz = next((x for x in ch[k] if self.horizon_hit(x)), None)
            if hz is not None:
                self.horizon = (k, hz)
                self.stats["replay_horizon"] = k
                break
            if self.finished_at is not None and self.finished_at <= k + 1:
                break                              # the patched simulation ends at this edge
            if monitor is not None and (k % monitor_every == 0 or k == k_end) and monitor(ch, k):
                self.stopped_at = k
                break
            if k == k_end or runs >= max_runs:
                break
            if stop_keys and any(x in stop_keys for x in ch[k]):
                self.stats["replay_stopped_at"] = k
                break                              # an observed output already differs: enough
            # clock edge k -> k+1: clocked units that read or hold a changed value
            cand = set(always_seq)
            if full is not None and k + 1 >= full:
                cand |= set(all_seq)
            mine_of = collections.defaultdict(list)          # unit -> its keys changed at k
            for key in ch[k]:
                cand |= {u for u in self.readers_of(key) if self.units[u]["seq"]}
                for u in self.writer_units(key):
                    mine_of[u].append(key)
                    if (self.units[u]["seq"] or self.units[u].get("kind") == "latch") and not self.units[u].get("rec"):
                        cand.add(u)
            # variables written slice-by-slice by several clocked processes: re-run every writer and
            # combine their changes (each run only knows its own slice)
            multi = {}
            for uid in list(cand):
                if not self.units[uid]["seq"]:
                    continue
                for key in self._wr.get(uid, ()):
                    ws = self.writers.get(key, ())
                    if len(ws) > 1 and not is_elem(key) and not self._is_unpacked(key) and not self.is_automatic(key) \
                            and all(self.units[w]["seq"] for w in ws):
                        cand |= {w for w in ws if not self.units[w].get("rec")}
                        multi.setdefault(key, [])          # next state = hold + each writer's changed bits
            # two phases: a value WRITTEN at this edge by any process wins over a HOLD by another
            # process that shares the variable (e.g. two RAM ports and one memory word)
            written, held = {}, {}
            rec_written = set()
            for uid in sorted(cand, key=str):
                u = self.units[uid]
                mine = mine_of.get(uid, ())
                if not u["seq"]:                   # latch: hold the changed value, re-evaluate in state k+1
                    for key in mine:
                        held.setdefault(key, ch[k][key])
                    latch_rerun.add(uid)
                    continue
                if not self.ticks(uid, k + 1):
                    for key in mine:
                        held.setdefault(key, ch[k][key])
                    continue
                r = self._exec(uid, k if u["seq"] else k + 1, ch[k]); runs += 1
                if r.finished and (self.finished_at is None or k + 1 < self.finished_at):
                    self.finished_at = k + 1
                if r.fallback or r.inexact:
                    if not self.run_trusted(uid, r):
                        lost = (k + 1, f"cannot re-execute {self._unit_name(uid)}")
                    if r.fallback or not self.run_trusted(uid, r):
                        continue
                # every state element this unit can write: written now -> new value; not written in
                # this (re-)execution -> it HOLDS its value from k (which may differ from what the
                # recording wrote at k+1, e.g. a write the corrected logic no longer performs)
                # (hold rule only where this unit is the sole writer: several processes may share a variable)
                keys = set(r.values) | set(mine) | {x for x in self._wr.get(uid, ())
                                                    if not self._is_unpacked(x) and len(self.writers.get(x, ())) == 1}
                r0 = self._exec_rec(uid, k)            # what the RECORDED execution wrote at this edge
                rec_words = {x for x in r0.final if is_elem(x)}
                rec_written |= rec_words
                keys |= rec_words                      # memory words written then, maybe not now
                for key in keys:
                    if self.is_automatic(key) or key in r.inexact_keys:
                        continue
                    if key in multi:
                        if key in r.final and r.values.get(key) is not None:
                            multi[key].append(r.values[key])
                        continue
                    if key in r.final:
                        if r.values.get(key) is not None:
                            written[key] = r.values[key]
                        continue
                    new = ch[k].get(key)
                    if new is None:
                        new = self.value(key, k)
                    if new is None and is_elem(key):
                        # a memory word never written before: its initial image, else zero
                        # (simulators such as Verilator are 2-state)
                        new = self.mem_initial(key)
                        ref = self.value(key, k + 1) if new is None else None
                        if ref is not None:
                            new = pyslang.ConstantValue(pyslang.SVInt(f"{Engine._bits(ref)[0]}'h0"))
                    if new is not None:
                        held.setdefault(key, new)
            for key, new in list(held.items()) + list(written.items()):
                if (key, k + 1) in fk or (key in written and new is not written[key]):
                    continue
                if key not in written and is_elem(key) and key not in rec_written and key in ch[k] and new is ch[k][key]:
                    ch[k + 1][key] = new           # neither run writes this word now: the difference persists
                    continue
                if differs(key, k + 1, new):
                    ch[k + 1][key] = new
                elif key in ch[k + 1]:
                    del ch[k + 1][key]
            for key, vals in multi.items():
                if (key, k + 1) in fk:
                    continue
                old = ch[k].get(key)
                old = old if old is not None else self.value(key, k)
                try:
                    w, ov, ox, oz = Engine._bits(old)
                    nv = ov
                    for v in vals:
                        nv ^= Engine._bits(v)[1] ^ ov          # each writer's changed bits
                    new = pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{nv & ((1 << w) - 1):x}"))
                except Exception:
                    if self.relevant(key):
                        lost = lost or (k + 1, f"cannot combine the writers of {key}")
                    continue
                if differs(key, k + 1, new):
                    ch[k + 1][key] = new
        self.stats["replay_runs"] += runs
        self.replay_budget_hit = runs >= max_runs
        # last state that is fully and exactly computed
        self.replayed_through = k - 1 if (self.replay_budget_hit or self.horizon is not None) else k
        return ch

    def certify(self, check, k0, k_end, max_tests=160, max_width=4, nodes=None):
        """Certified counterfactual decisions. Over narrow control signals the why-slice visited
        (nearest first), try the other values; replay forward; `check(ch)` says whether outputs
        then match the reference (no new damage, symptom gone). Returns certified
        [(key, k, alt, cur)] in test order."""
        out, tested = [], 0
        seen = set()
        for key, k in (nodes if nodes is not None else self.why_nodes):
            if tested >= max_tests:
                break
            if (key, k) in seen or k > k0 or self.is_primary(key) or is_elem(key):
                continue
            seen.add((key, k))
            cur = self.value(key, k)
            if cur is None:
                continue
            try:
                w, v, x, z = Engine._bits(cur)
            except Exception:
                continue
            if x or z or w > max_width:
                continue
            if w == 1:
                alts = [1 - v]
            else:
                alts = sorted({o for o in self.observed(key, k) if o != v})[:6]
            for a in alts:
                tested += 1
                cv = pyslang.ConstantValue(pyslang.SVInt(f"{w}'h{a:x}"))
                ch = self.replay({(key, k): cv}, k_end)
                if check(ch):
                    out.append((key, k, cv, cur))
                    break
        self.stats["certify_tests"] = tested
        return out

    def patched_units(self, path, lines):
        """units of this engine whose statements touch `lines` of file `path`, or that call (transitively)
        a function whose body does."""
        import os
        rp = os.path.realpath(path)
        real = {}                                       # realpath per file: one lstat chain per file, not per line

        def same_file(f):
            r = real.get(f)
            if r is None:
                r = real[f] = os.path.realpath(f) == rp
            return r
        hit = lambda d: any(l in lines and same_file(f) for f, l in d.lines)
        fns = set()
        for d in self.g.drivers:
            if d.kind == "fn" and hit(d):
                fns |= d.lhs
        changed = bool(fns)
        while changed:                                  # functions that call changed functions
            changed = False
            for d in self.g.drivers:
                if d.kind == "fn" and d.deps & fns and not d.lhs <= fns:
                    fns |= d.lhs; changed = True
        out = set()
        for uid, u in self.units.items():
            for d in u["drv"]:
                dr = self.g.drivers[d]
                if hit(dr) or (fns and dr.deps & fns):
                    out.add(uid); break
        return out

    def replayed(self, ch, key, k):
        v = ch.get(k, {}).get(key)
        return v if v is not None else self.value(key, k)

    def why(self, targets, k0, max_nodes=200000):
        """Search over (signal, cycle) from the symptom: breadth-first by causal hops
        (order="bfs") or cheapest-first by tokens read along the path (order="tokens").
        Returns driver ids in causal order and per-driver (first cycle seen, depth)."""
        import heapq, itertools
        order, info = [], {}
        self._dc = getattr(self, "_dc", {})
        tie = itertools.count()
        q = [(0, next(tie), t, k0, 0) for t in targets]
        seen = set()
        kmin = k0 - self.cycle_window
        while q and len(seen) < max_nodes:
            cost, _, key, k, depth = heapq.heappop(q)
            if (key, k) in seen or k < kmin or k < 0:
                continue
            seen.add((key, k))
            self.why_nodes.append((key, k))
            if self.trusted is not None and self.trusted(key, k):
                self.stats["trusted_cuts"] += 1
                continue
            for uid in self.writer_units(key):
                u = self.units[uid]
                if u["seq"] and not self.ticks(uid, k):
                    heapq.heappush(q, (cost + 1 if self.order_mode != "bfs" else depth + 1, next(tie), key, k - 1, depth + 1))
                    continue
                kr = k - 1 if u["seq"] else k
                if kr < 0:
                    continue
                r = self.run(uid, kr)
                drvs, ext, held = r.explain(key)
                if held and u.get("kind") == "latch":
                    kr = k - 1
                add = 0
                for d in drvs:
                    if d not in info:
                        info[d] = (k, depth); order.append(d)
                        add += self._dcost(d)
                        self._node_of[d] = (key, k)
                step = (depth + 1) if self.order_mode == "bfs" else (cost + add + 1)
                for x in ext:
                    heapq.heappush(q, (step, next(tie), x, kr, depth + 1))
                if held:
                    heapq.heappush(q, (step, next(tie), key, kr, depth + 1))
        self.stats["nodes"] = len(seen)
        # first-time behaviour: drivers whose output made a transition never seen before in
        # this run (narrow, control-like signals) come first, each group in causal order
        nov = [d for d in order if d in self._node_of and self.novel(*self._node_of[d])]
        ns = set(nov)
        self.novel_order = nov + [d for d in order if d not in ns]
        self.stats["novel_drivers"] = len(nov)
        return order, info

    def novel(self, key, k, max_width=8, W=None):
        """did `key` make a value transition at k that it never made in the W cycles before?"""
        W = W or self.cycle_window
        ck = (key, k)
        if ck in self._nov:
            return self._nov[ck]
        res = False
        cur, prev = self.value(key, k), self.value(key, k - 1)
        try:
            w, v, x, z = Engine._bits(cur); _, pv, px, pz = Engine._bits(prev)
            if w <= max_width and not (x or z or px or pz):
                seen = False
                lo = max(1, k - W)
                if self.vcd.has(key):
                    for kk in range(lo, k):
                        a, b = self.vcd.int(key, kk - 1), self.vcd.int(key, kk)
                        if a == pv and b == v:
                            seen = True; break
                else:
                    for kk in range(max(1, k - 48), k):
                        a, b = self.value(key, kk - 1), self.value(key, kk)
                        if a is not None and b is not None and Engine._bits(a)[1] == pv and Engine._bits(b)[1] == v:
                            seen = True; break
                res = not seen
        except Exception:
            res = False
        self._nov[ck] = res
        return res
