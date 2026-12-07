"""Elaborated design dependency graph built from slang's AST.

Nodes are value-carrying things in the *elaborated* design:
  signals/variables/ports   key = full hierarchical path   (e.g. ibex_top.u_ibex_core.id_stage_i.pc_id)
  parameters                key = full path or pkg::NAME
  subroutines (functions)   key = "fn:" + path
  instance bindings         key = "inst:" + path   (the instantiation statement: param overrides etc.)

A *driver* is one assignment site. It records
  lhs   : nodes it writes
  deps  : nodes it reads, INCLUDING control dependences (enclosing if/case
          conditions), index expressions on the LHS, and called functions
  lines : (file, line) pairs a human/LLM needs to see to understand that
          assignment: the statement itself + its enclosing condition headers
  seq   : True if it sits in a clocked process (crossing it costs one cycle)

Soundness: for structural dependence this is an over-approximation at
whole-variable granularity (no bit-level precision, every branch counted),
so a backward cone computed on it never omits a driver that can influence
the target within the cycle bound.  The known gaps are listed in
UNSUPPORTED below and are reported, not silently dropped.
"""
from __future__ import annotations
import os, collections
from dataclasses import dataclass, field
import pyslang
from pyslang import driver as D

ast = pyslang.ast
SK = ast.SymbolKind
ST = ast.StatementKind
EK = ast.ExpressionKind


@dataclass
class Driver:
    id: int
    kind: str                     # ff | comb | assign | port | param | fn | inst | latch | init
    inst: str                     # instance path the driver lives in
    lhs: set = field(default_factory=set)
    deps: set = field(default_factory=set)
    lines: set = field(default_factory=set)   # {(file, line)}
    seq: bool = False
    cdeps: set = field(default_factory=set)   # control-only dependences (subset of deps)
    dead: bool = False            # under a branch whose condition is constant-false after elaboration
    # AST handles for dynamic (execution) slicing; not used by the static cone
    unit: tuple | None = None     # ("proc", ProceduralBlock) | ("assign", ContinuousAssign) | ("port", ...) | ("netinit", ...)
    ast: object = None            # the AssignmentExpression this driver came from (procedural/assign)
    recorded: str = ""            # non-empty: the process cannot be re-executed (reason); replay uses the recording


@dataclass
class NodeInfo:
    key: str
    kind: str                     # signal | port | param | fn | inst | local
    inst: str
    decl: tuple | None = None     # (file, line)
    type_str: str = ""
    direction: str = ""


SEP = "|"   # access-path separator: "top.x|.field|[3]"


def split_path(key):
    parts = key.split(SEP)
    return parts[0], tuple(parts[1:])


def paths_overlap(a, b):
    """Two access paths on the same base overlap unless they diverge on two members
    with different names or two constant indices with different values."""
    for x, y in zip(a, b):
        if x == y:
            continue
        if x[0] == y[0]:          # both '.' or both '['
            return False
        return True               # member vs bit/element select of a packed value: assume overlap
    return True                   # one is a prefix of the other


class OverlapIndex:
    """dict-like: get(key) returns the ids registered under every key whose access
    path overlaps `key` (whole-variable keys overlap all their fields)."""
    def __init__(self):
        self.raw = collections.defaultdict(list)
        self.by_base = collections.defaultdict(set)
        self._cache = {}

    def add(self, key, did):
        self.raw[key].append(did)
        self.by_base[split_path(key)[0]].add(key)
        self._cache.clear()

    def get(self, key, default=()):
        r = self._cache.get(key)
        if r is not None:
            return r
        base, path = split_path(key)
        out = []
        for k in self.by_base.get(base, ()):
            if k == key or paths_overlap(path, split_path(k)[1]):
                out.extend(self.raw[k])
        r = sorted(set(out)) if out else list(default)
        self._cache[key] = r
        return r

    def __getitem__(self, key):
        return self.get(key)

    def __contains__(self, key):
        return bool(self.get(key))


class DesignGraph:
    def __init__(self):
        self.nodes: dict[str, NodeInfo] = {}
        self.drivers: list[Driver] = []
        self.drivers_of = OverlapIndex()
        self.readers_of = OverlapIndex()
        self.instances: dict[str, dict] = {}     # path -> {module, file, lines, ports}
        self.files: set[str] = set()
        self.unsupported: collections.Counter = collections.Counter()
        self.symbols: dict = {}                    # key -> slang symbol (for dynamic evaluation)
        # processes replay cannot re-execute (initial blocks, #delays, $urandom, file I/O, DPI, negedge-only):
        # [{"inst", "lines", "reads", "writes", "reason"}]. Replay is exact only until a value they read changes.
        self.recorded: list[dict] = []
        self.fn_text: dict = {}                    # "fn:path" -> source text of the function

    # --- construction helpers -------------------------------------------------
    def add_node(self, key, **kw):
        if key not in self.nodes:
            self.nodes[key] = NodeInfo(key=key, **kw)
        return key

    def add_driver(self, d: Driver):
        d.id = len(self.drivers)
        d.deps -= d.lhs if d.kind == "comb" else set()   # comb self-loops add nothing
        self.drivers.append(d)
        for n in d.lhs:
            self.drivers_of.add(n, d.id)
        for n in d.deps:
            self.readers_of.add(n, d.id)

    def stats(self):
        kinds = collections.Counter(n.kind for n in self.nodes.values())
        return dict(nodes=len(self.nodes), drivers=len(self.drivers),
                    instances=len(self.instances), **{f"n_{k}": v for k, v in kinds.items()})


class Builder:
    field_sensitive = True

    def access_path(self, e):
        """(base value symbol, components, chain-node ids) for x / x.f / x[3] chains with
        constant indices; stops refining at the first variable index or range select."""
        chain, comps = [], []
        cur, stop = e, False
        rev = []
        while True:
            k = cur.kind
            chain.append((k, cur.sourceRange.start.offset, cur.sourceRange.end.offset))
            if k in (EK.NamedValue, EK.HierarchicalValue):
                sym = cur.symbol
                break
            if k == EK.MemberAccess:
                try:
                    if "union" in str(cur.value.type).lower():
                        rev = []           # union members alias: forget refinement so far
                        cur = cur.value; continue
                except Exception:
                    pass
                rev.append("." + cur.member.name); cur = cur.value; continue
            if k == EK.ElementSelect:
                cv = cur.selector.constant
                if cv is None:
                    rev = []               # variable index: anything below/above is imprecise
                else:
                    rev.append(f"[{cv}]")
                cur = cur.value; continue
            if k == EK.RangeSelect:
                rev = []; cur = cur.value; continue
            return None
        if sym is None:
            return None
        comps = list(reversed(rev))
        return sym, comps, chain

    def path_key(self, sym, comps):
        base = self._value_key(sym)
        if not base or not comps or not self.field_sensitive or sym.kind == SK.Parameter:
            return base
        key = base + SEP + SEP.join(comps)
        if key not in self.g.nodes:
            b = self.g.nodes[base]
            self.g.add_node(key, kind=b.kind, inst=b.inst, decl=b.decl, type_str=b.type_str, direction=b.direction)
        return key

    def __init__(self, comp, sm):
        self.comp, self.sm = comp, sm
        self.g = DesignGraph()
        self._fn_cache = {}
        self._realpath = {}

    # --- source locations --------------------------------------------------------
    def _loc(self, loc):
        sm = self.sm
        try:
            if sm.isMacroLoc(loc):
                loc = sm.getFullyOriginalLoc(loc)
            f = sm.getFullPath(loc.buffer)
            if not f:
                return None
            f = str(f)
            rp = self._realpath.get(f)
            if rp is None:
                rp = self._realpath[f] = os.path.realpath(f)     # one lstat walk per file, not per location
            return rp, sm.getLineNumber(loc)
        except Exception:
            return None

    def _lines(self, rng):
        a, b = self._loc(rng.start), self._loc(rng.end)
        if not a:
            return set()
        if not b or b[0] != a[0] or b[1] < a[1] or b[1] - a[1] > 400:
            b = a
        self.g.files.add(a[0])
        return {(a[0], l) for l in range(a[1], b[1] + 1)}

    def _head_line(self, rng):
        a = self._loc(rng.start)
        return {a} if a else set()

    # --- naming ---------------------------------------------------------------------
    def key_of(self, sym):
        """Hierarchical key for a value symbol."""
        if sym.kind == SK.Parameter or sym.kind == SK.EnumValue or sym.kind == SK.Subroutine:
            pass
        p = sym.hierarchicalPath
        return p

    # --- expression reads ---------------------------------------------------------------
    def reads(self, expr, out: set, fns: set):
        """Collect every value node an expression reads (incl. called functions)."""
        if expr is None:
            return
        skip = set()
        def cb(e):
            try:
                k = e.kind
            except Exception:
                return True
            if self.field_sensitive and k in (EK.MemberAccess, EK.ElementSelect, EK.RangeSelect):
                ident = (k, e.sourceRange.start.offset, e.sourceRange.end.offset)
                if ident not in skip:
                    ap = self.access_path(e)
                    if ap is not None and ap[0].kind in (SK.Variable, SK.Net, SK.Port, SK.FormalArgument, SK.Field):
                        key = self.path_key(ap[0], ap[1])
                        if key:
                            out.add(key)
                        skip.update(ap[2])
                return True
            if k in (EK.NamedValue, EK.HierarchicalValue) and (k, e.sourceRange.start.offset, e.sourceRange.end.offset) in skip:
                return True
            if k in (EK.NamedValue, EK.HierarchicalValue):
                s = e.symbol
                if s is None:
                    return True
                if s.kind in (SK.Variable, SK.Net, SK.Port, SK.Parameter, SK.FormalArgument,
                              SK.ModportPort, SK.ClassProperty, SK.Field):
                    key = self._value_key(s)
                    if key:
                        out.add(key)
                elif s.kind == SK.EnumValue:
                    key = self._value_key(s)  # constant, but its declared value can be the bug
                    if key:
                        out.add(key)
                else:
                    self.g.unsupported[f"read:{s.kind}"] += 1
            elif k == EK.Call:
                if not e.isSystemCall and e.subroutine is not None:
                    fk = self.function_node(e.subroutine)
                    if fk:
                        fns.add(fk)
            return True
        expr.visit(cb)

    def _value_key(self, s):
        k = s.hierarchicalPath
        if not k:
            return None
        self.g.symbols.setdefault(k, s)
        if k not in self.g.nodes:
            kind = {SK.Parameter: "param", SK.EnumValue: "param", SK.Port: "port",
                    SK.FormalArgument: "local"}.get(s.kind, "signal")
            decl = self._loc(s.location)
            if decl:
                self.g.files.add(decl[0])
            try:
                ts = str(s.type)
            except Exception:
                ts = ""
            self.g.add_node(k, kind=kind, inst=k.rsplit(".", 1)[0], decl=decl, type_str=ts)
            if s.kind in (SK.Parameter, SK.EnumValue):
                self._param_driver(s, k)
        return k

    def _param_driver(self, s, key):
        """A parameter's value depends on its declaration / initializer and on the
        instantiation statement that may override it."""
        deps, fns = set(), set()
        try:
            init = s.initializer if hasattr(s, "initializer") else None
        except Exception:
            init = None
        lines = set()
        decl = self._loc(s.location)
        if decl:
            lines.add(decl)
        try:
            if s.syntax is not None:
                lines |= self._lines(s.syntax.sourceRange)
        except Exception:
            pass
        inst_path = key.rsplit(".", 1)[0]
        if "::" not in key and f"inst:{inst_path}" in self.g.nodes:
            deps.add(f"inst:{inst_path}")
        self.g.add_driver(Driver(0, "param", inst_path, lhs={key}, deps=deps | fns, lines=lines))

    def function_node(self, sub):
        key = "fn:" + (sub.hierarchicalPath or sub.name)
        if key in self._fn_cache:
            return key
        self._fn_cache[key] = True
        self.g.add_node(key, kind="fn", inst=key[3:].rsplit(".", 1)[0], decl=self._loc(sub.location))
        deps, fns = set(), set()
        local_prefix = (sub.hierarchicalPath or sub.name) + "."
        try:
            body = sub.body
            if body is not None:
                tmp = set()
                def cb(x):
                    try:
                        k = x.kind
                    except Exception:
                        return True
                    if isinstance(k, EK.__class__) or True:
                        pass
                    return True
                # collect reads of the whole body, keep non-local ones
                coll = set()
                self._stmt_reads_all(body, coll, fns)
                deps = {d for d in coll if not d.startswith(local_prefix)}
        except Exception as e:
            self.g.unsupported["fn_body"] += 1
        lines = set()
        try:
            lines = self._lines(sub.syntax.sourceRange)
        except Exception:
            pass
        fns.discard(key)
        try:
            self.g.fn_text[key] = str(sub.syntax) if sub.syntax else key
        except Exception:
            self.g.fn_text[key] = key
        self.g.add_driver(Driver(0, "fn", key[3:], lhs={key}, deps=deps | fns, lines=lines))
        return key

    def _stmt_reads_all(self, stmt, out, fns):
        """Conservative: every value read anywhere in a statement tree."""
        def cb(x):
            try:
                k = x.kind
            except Exception:
                return True
            if isinstance(k, EK):
                if k in (EK.NamedValue, EK.HierarchicalValue) and x.symbol is not None:
                    key = self._value_key(x.symbol)
                    if key:
                        out.add(key)
                elif k == EK.Call and not x.isSystemCall and x.subroutine is not None:
                    fns.add(self.function_node(x.subroutine))
            return True
        stmt.visit(cb)

    def lvals(self, expr, lhs: set, idx_reads: set, fns: set):
        """LHS targets of an lvalue expression; index/selector expressions are reads."""
        def walk(e):
            k = e.kind
            if self.field_sensitive and k in (EK.MemberAccess, EK.ElementSelect):
                ap = self.access_path(e)
                if ap is not None and ap[1]:
                    key = self.path_key(ap[0], ap[1])
                    if key:
                        lhs.add(key)
                        # selector expressions along the chain are still reads
                        cur = e
                        while cur.kind in (EK.MemberAccess, EK.ElementSelect, EK.RangeSelect):
                            if cur.kind == EK.ElementSelect:
                                self.reads(cur.selector, idx_reads, fns)
                            elif cur.kind == EK.RangeSelect:
                                self.reads(cur.left, idx_reads, fns); self.reads(cur.right, idx_reads, fns)
                            cur = cur.value
                        return
            if k in (EK.NamedValue, EK.HierarchicalValue):
                key = self._value_key(e.symbol)
                if key:
                    lhs.add(key)
            elif k == EK.ElementSelect:
                walk(e.value); self.reads(e.selector, idx_reads, fns)
            elif k == EK.RangeSelect:
                walk(e.value); self.reads(e.left, idx_reads, fns); self.reads(e.right, idx_reads, fns)
            elif k == EK.MemberAccess:
                walk(e.value)
            elif k == EK.Concatenation:
                for o in e.operands:
                    walk(o)
            elif k == EK.Conversion:
                walk(e.operand)
            elif k == EK.Streaming or k == EK.SimpleAssignmentPattern or k == EK.StructuredAssignmentPattern:
                # rare as lvalue: treat everything referenced as lhs
                tmp = set(); self.reads(e, tmp, fns); lhs.update(tmp)
            elif k == EK.EmptyArgument:
                pass
            else:
                tmp = set(); self.reads(e, tmp, fns); lhs.update(tmp)
                self.g.unsupported[f"lval:{k}"] += 1
        walk(expr)

    # --- statements -------------------------------------------------------------------
    def walk_stmt(self, st, cond_deps: frozenset, cond_lines: frozenset, ctx):
        k = st.kind
        if k == ST.List:
            for s in st.list:
                self.walk_stmt(s, cond_deps, cond_lines, ctx)
        elif k == ST.Block:
            bl = set()
            try:
                bl = self._head_line(st.sourceRange) | {self._loc(st.sourceRange.end)} - {None}
            except Exception:
                pass
            self.walk_stmt(st.body, cond_deps, cond_lines | bl, ctx)
        elif k == ST.Timed:
            self.walk_stmt(st.stmt, cond_deps, cond_lines, ctx)
        elif k == ST.ExpressionStatement:
            self.walk_expr_stmt(st.expr, st.sourceRange, cond_deps, cond_lines, ctx)
        elif k == ST.Conditional:
            deps, fns, hl = set(), set(), set()
            for c in st.conditions:
                self.reads(c.expr, deps, fns); hl |= self._lines(c.expr.sourceRange)
            hl |= self._head_line(st.sourceRange)
            cd, cl = cond_deps | deps | fns, cond_lines | hl
            truth = None
            try:
                vals = [c.expr.constant for c in st.conditions]
                if all(v is not None for v in vals):
                    truth = all(v.isTrue() for v in vals)
            except Exception:
                truth = None
            self.walk_stmt(st.ifTrue, cd, cl, dict(ctx, dead=True) if truth is False else ctx)
            if st.ifFalse is not None:
                self.walk_stmt(st.ifFalse, cd, cl, dict(ctx, dead=True) if truth is True else ctx)
        elif k in (ST.Case, ST.PatternCase):
            deps, fns = set(), set()
            self.reads(st.expr, deps, fns)
            hl = self._lines(st.expr.sourceRange) | self._head_line(st.sourceRange)
            for it in st.items:
                ideps, ifns, il = set(), set(), set()
                for e in (it.expressions if hasattr(it, "expressions") else []):
                    self.reads(e, ideps, ifns); il |= self._lines(e.sourceRange)
                # an item is selected based on ALL earlier items too -> use every label
                deps |= ideps; fns |= ifns; hl |= il
            cd, cl = cond_deps | deps | fns, cond_lines | hl
            for it in st.items:
                self.walk_stmt(it.stmt, cd, cl, ctx)
            if st.defaultCase is not None:
                self.walk_stmt(st.defaultCase, cd, cl, ctx)
        elif k in (ST.ForLoop, ST.WhileLoop, ST.DoWhileLoop, ST.RepeatLoop, ST.ForeachLoop, ST.ForeverLoop):
            deps, fns = set(), set()
            for attr in ("stopExpr", "cond", "count"):
                e = getattr(st, attr, None)
                if e is not None:
                    self.reads(e, deps, fns)
            for attr in ("initializers", "steps"):
                for e in (getattr(st, attr, None) or []):
                    self.walk_expr_stmt(e, e.sourceRange, cond_deps, cond_lines, ctx)
            if k == ST.ForeachLoop:
                self.reads(st.arrayRef, deps, fns)
            hl = self._head_line(st.sourceRange)
            self.walk_stmt(st.body, cond_deps | deps | fns, cond_lines | hl, ctx)
        elif k == ST.VariableDeclaration:
            s = st.symbol
            init = getattr(s, "initializer", None)
            key = self._value_key(s)
            if init is not None and key:
                deps, fns = set(), set()
                self.reads(init, deps, fns)
                self._emit(ctx, {key}, deps | fns, self._lines(st.sourceRange) | cond_lines, cond=cond_deps)
        elif k == ST.Return:
            pass
        elif k in (ST.Empty, ST.Break, ST.Continue, ST.ImmediateAssertion, ST.ConcurrentAssertion,
                   ST.ProceduralChecker, ST.Disable, ST.EventTrigger):
            pass
        else:
            # unknown statement: conservative all-reads -> all-writes
            self.g.unsupported[f"stmt:{k}"] += 1
            deps, fns = set(), set()
            self._stmt_reads_all(st, deps, fns)
            self._emit(ctx, set(deps), deps | fns, self._lines(st.sourceRange) | cond_lines, cond=cond_deps)

    def walk_expr_stmt(self, e, rng, cond_deps, cond_lines, ctx):
        self._cur_ast = e
        try:
            self._walk_expr_stmt(e, rng, cond_deps, cond_lines, ctx)
        finally:
            self._cur_ast = None

    def _walk_expr_stmt(self, e, rng, cond_deps, cond_lines, ctx):
        if e.kind == EK.Assignment:
            lhs, deps, fns = set(), set(), set()
            self.lvals(e.left, lhs, deps, fns)
            self.reads(e.right, deps, fns)
            if e.isCompound:
                deps |= lhs
            self._emit(ctx, lhs, deps | fns, self._lines(rng) | cond_lines, cond=cond_deps)
        elif e.kind == EK.Call:
            deps, fns = set(), set()
            self.reads(e, deps, fns)
            # task/void call: output args are written; be conservative
            lhs = set()
            if not e.isSystemCall:
                for a in e.arguments:
                    if a.kind == EK.Assignment:
                        self.lvals(a.left, lhs, deps, fns)
            if lhs:
                self._emit(ctx, lhs, deps | fns, self._lines(rng) | cond_lines, cond=cond_deps)
        elif e.kind in (EK.UnaryOp,):          # i++ etc.
            lhs, deps, fns = set(), set(), set()
            self.reads(e, deps, fns)
            self._emit(ctx, set(deps), deps | fns, self._lines(rng) | cond_lines, cond=cond_deps)
        else:
            pass

    def _emit(self, ctx, lhs, deps, lines, cond=frozenset()):
        if not lhs:
            return
        data = set(deps)
        d = Driver(0, ctx["kind"], ctx["inst"], lhs=set(lhs), deps=data | set(cond),
                   lines=set(lines) | ctx["head"], seq=ctx["seq"], dead=ctx.get("dead", False),
                   unit=ctx.get("unit"), ast=getattr(self, "_cur_ast", None), recorded=ctx.get("recorded", ""))
        d.cdeps = set(cond) - data        # reached only through an enclosing condition / event control
        if ctx["seq"]:
            # a flop holds its value when not assigned: next state depends on itself
            d.deps |= d.lhs
        self.g.add_driver(d)

    # --- scopes / instances --------------------------------------------------------------
    def walk_scope(self, scope, inst_path):
        for m in scope:
            k = m.kind
            if k == SK.Instance:
                self.walk_instance(m)
            elif k == SK.InstanceArray:
                for e in m.elements if hasattr(m, "elements") else m:
                    if e.kind == SK.Instance:
                        self.walk_instance(e)
                    else:
                        self.walk_scope(e, inst_path)
            elif k == SK.GenerateBlock:
                if not m.isUninstantiated:
                    self.walk_scope(m, inst_path)
            elif k == SK.GenerateBlockArray:
                for e in m.entries:
                    if not e.isUninstantiated:
                        self.walk_scope(e, inst_path)
            elif k == SK.ContinuousAssign:
                e = m.assignment
                lhs, deps, fns = set(), set(), set()
                self.lvals(e.left, lhs, deps, fns)
                self.reads(e.right, deps, fns)
                if lhs:
                    self.g.add_driver(Driver(0, "assign", inst_path, lhs=lhs, deps=deps | fns,
                                             lines=self._lines(m.syntax.sourceRange if m.syntax else e.sourceRange),
                                             unit=("assign", m), ast=e))
            elif k == SK.ProceduralBlock:
                pk = str(m.procedureKind)
                seq = "AlwaysFF" in pk
                if pk.endswith("Always"):
                    # plain always: sequential if it has an edge event control
                    try:
                        seq = m.body.kind == ST.Timed and "Edge" in str(m.body.timing.kind) or \
                              "edge" in str(m.body.timing.syntax).lower()
                    except Exception:
                        seq = False
                if "Initial" in pk or "Final" in pk:
                    kind = "init"
                else:
                    kind = "ff" if seq else ("latch" if "Latch" in pk else "comb")
                ctx = dict(kind=kind, inst=inst_path, seq=seq, unit=("proc", m),
                           head=self._head_line(m.syntax.sourceRange) if m.syntax else set())
                obstacle = self.replay_obstacle(m, kind)
                if obstacle:
                    self._record_proc(m, inst_path, obstacle)
                    ctx["recorded"] = obstacle
                if kind == "init":
                    continue
                # event control signals (clock, async reset) are control deps of every assignment
                ev, evf = set(), set()
                try:
                    if m.body.kind == ST.Timed:
                        tm = m.body.timing
                        tm.visit(lambda x: (self._ev(x, ev), True)[1])
                except Exception:
                    pass
                n_drv = len(self.g.drivers)
                self.walk_stmt(m.body, frozenset(ev), frozenset(), ctx)
                if len(self.g.drivers) == n_drv and not ctx.get("recorded") and self._ends_run(m.body):
                    # a self-check that only ends the run ($finish/$stop/$fatal) writes nothing, but replay
                    # must still re-run it: a patch can change whether (and when) the run ends
                    deps, fns = set(), set()
                    self._stmt_reads_all(m.body, deps, fns)
                    self.g.add_driver(Driver(0, kind, inst_path, lhs=set(), deps=deps | fns | ev,
                                             lines=self._lines(m.syntax.sourceRange) if m.syntax else set(),
                                             seq=seq, unit=("proc", m), ast=None))
            elif k in (SK.Net, SK.Variable):
                init = getattr(m, "initializer", None)
                key = self._value_key(m)
                if init is not None and key and k == SK.Net:
                    deps, fns = set(), set()
                    self.reads(init, deps, fns)
                    self.g.add_driver(Driver(0, "assign", inst_path, lhs={key}, deps=deps | fns,
                                             lines=self._lines(m.syntax.sourceRange) if m.syntax else set(),
                                             unit=("netinit", m, init)))
            elif k == SK.Parameter:
                self._value_key(m)
            elif k == SK.Port:
                pass
            elif k == SK.Subroutine:
                pass   # added lazily when called

    # system calls whose result is not a function of the design's values (or that do I/O):
    # a process that calls one cannot be re-executed from the recording
    NONDET_CALLS = {"$urandom", "$random", "$urandom_range", "$dist_uniform", "$dist_normal", "$dist_exponential",
                    "$dist_poisson", "$dist_chi_square", "$dist_t", "$dist_erlang", "$time", "$stime", "$realtime",
                    "$fopen", "$fread", "$fscanf", "$sscanf", "$fgets", "$fgetc", "$ungetc", "$feof", "$ftell",
                    "$readmemh", "$readmemb", "$value$plusargs", "$test$plusargs", "$system", "$get_initial_random_seed"}

    ENDS_RUN = {"$finish", "$stop", "$fatal"}

    def _ends_run(self, body):
        found = []
        def cb(x):
            try:
                if x.kind == EK.Call and x.isSystemCall and x.subroutineName in self.ENDS_RUN:
                    found.append(1)
            except Exception:
                pass
            return True
        try:
            body.visit(cb)
        except Exception:
            pass
        return bool(found)

    def replay_obstacle(self, m, kind):
        """Why procedural block `m` cannot be re-executed edge by edge from recorded values ('' if it can)."""
        if kind == "init":
            return "initial/final block"
        body = m.body
        top_timing = body.kind == ST.Timed
        if top_timing:
            tk = str(body.timing.kind).split(".")[-1]
            if "Delay" in tk:
                return "#delay timing"
            edges = []
            def walk(tm):
                k = str(tm.kind).split(".")[-1]
                if k == "SignalEvent":
                    edges.append(str(tm.edge).split(".")[-1])
                elif k == "EventList":
                    for ev in tm.events:
                        walk(ev)
            try:
                walk(body.timing)
            except Exception:
                pass
            if edges and not any(e in ("PosEdge", "BothEdges") for e in edges):
                return "negedge-only event control"
        found = []
        inner = body.stmt if top_timing else body
        def cb(x):
            try:
                k = x.kind
            except Exception:
                return True
            if isinstance(k, ST) and k in (ST.Timed, ST.Wait, ST.WaitFork, ST.WaitOrder):
                found.append("timing control inside the block")
            elif isinstance(k, EK) and k == EK.Call:
                try:
                    if x.isSystemCall:
                        nm = x.subroutineName
                        if nm in self.NONDET_CALLS:
                            found.append(f"calls {nm}")
                        # $finish / $stop in a clocked process: replayable (replay notes where it fires)
                    elif x.subroutine is not None and "DPI" in str(getattr(x.subroutine, "flags", "")):
                        found.append("calls a DPI import")
                except Exception:
                    pass
            return True
        try:
            inner.visit(cb)
        except Exception:
            pass
        return found[0] if found else ""

    def _record_proc(self, m, inst_path, reason):
        """reads = None when they cannot be determined (the block did not elaborate): replay must then
        treat any change in the block's scope as visible to it."""
        reads, fns, writes = set(), set(), set()
        bad = []
        try:
            self._stmt_reads_all(m.body, reads, fns)
        except Exception:
            bad.append("visit")
        def cb(x):
            try:
                k = x.kind
                if "Invalid" in str(k):
                    bad.append(str(k))
                elif isinstance(k, EK) and k == EK.Assignment:
                    self.lvals(x.left, writes, set(), set())
            except Exception:
                pass
            return True
        try:
            m.body.visit(cb)
        except Exception:
            bad.append("visit")
        if "Invalid" in str(m.body.kind):
            bad.append("body")
        timing, ends = [], []
        def cb2(x):
            try:
                k = x.kind
                if isinstance(k, ST) and k in (ST.Timed, ST.Wait, ST.WaitFork, ST.WaitOrder):
                    timing.append(1)
                elif isinstance(k, EK) and k == EK.Call and x.isSystemCall and x.subroutineName in self.ENDS_RUN:
                    ends.append(1)
            except Exception:
                pass
            return True
        try:
            m.body.visit(cb2)
        except Exception:
            timing.append(1)
        pk = str(m.procedureKind)
        if "Final" in pk:
            affects = False                       # runs after the last edge
        elif "Initial" in pk and not timing and m.body.kind != ST.Timed:
            affects = False                       # runs once at time 0, before any replayed change
        else:
            affects = bool(writes) or bool(ends) or bool(bad)
        lines = self._lines(m.syntax.sourceRange) if m.syntax else set()
        self.g.recorded.append(dict(inst=inst_path, lines=sorted(lines)[:1], reads=None if bad else reads,
                                    writes=writes, reason=reason, affects=affects, ends_run=bool(ends)))

    def _ev(self, x, out):
        try:
            if x.kind in (EK.NamedValue, EK.HierarchicalValue):
                key = self._value_key(x.symbol)
                if key:
                    out.add(key)
        except Exception:
            pass

    def walk_instance(self, inst):
        path = inst.hierarchicalPath
        body = inst.body
        lines = set()
        try:
            lines = self._lines(inst.syntax.parent.sourceRange) if inst.syntax and inst.syntax.parent else self._lines(inst.syntax.sourceRange)
        except Exception:
            pass
        defloc = self._loc(body.definition.location) if body.definition else None
        self.g.instances[path] = dict(module=inst.definition.name if inst.definition else "?",
                                      file=defloc[0] if defloc else None, ports=[], lines=lines)
        # instance binding node: param overrides live on the instantiation statement
        ikey = self.g.add_node(f"inst:{path}", kind="inst", inst=path)
        self.g.add_driver(Driver(0, "inst", path, lhs={ikey}, deps=set(), lines=lines))
        # ports
        parent_path = path.rsplit(".", 1)[0] if "." in path else ""
        if inst.parentScope is None or "." not in path:
            for port in body.portList:
                if port.kind == SK.Port and port.internalSymbol is not None:
                    k2 = self._value_key(port.internalSymbol)
                    if k2:
                        self.g.nodes[k2].kind = "port"
                        self.g.nodes[k2].direction = str(port.direction).split(".")[-1]
                        self.g.instances[path]["ports"].append((port.name, self.g.nodes[k2].direction, k2))
        for pc in inst.portConnections:
            port = pc.port
            if port.kind != SK.Port:
                self.g.unsupported[f"port:{port.kind}"] += 1
                continue
            isym = port.internalSymbol
            ikey2 = self._value_key(isym) if isym is not None else None
            direction = str(port.direction).split(".")[-1]
            if ikey2:
                self.g.nodes[ikey2].kind = "port"
                self.g.nodes[ikey2].direction = direction
            self.g.instances[path]["ports"].append((port.name, direction, ikey2))
            e = pc.expression
            if e is None or ikey2 is None:
                continue
            plines = self._lines(e.sourceRange) if e.sourceRange else set()
            if direction == "In":
                deps, fns = set(), set()
                self.reads(e, deps, fns)
                self.g.add_driver(Driver(0, "port", parent_path, lhs={ikey2}, deps=deps | fns | {ikey}, lines=plines,
                                         unit=("port", "In", isym, e)))
            elif direction == "Out":
                lhs, deps, fns = set(), set(), set()
                target = e.left if e.kind == EK.Assignment else e
                self.lvals(target, lhs, deps, fns)
                if lhs:
                    self.g.add_driver(Driver(0, "port", parent_path, lhs=lhs, deps={ikey2} | deps | fns, lines=plines,
                                             unit=("port", "Out", isym, target)))
            else:
                deps, fns = set(), set()
                self.reads(e, deps, fns)
                self.g.add_driver(Driver(0, "port", parent_path, lhs={ikey2} | deps, deps={ikey2} | deps | fns, lines=plines))
        self.walk_scope(body, path)


def elaborate(top: str, files: list[str], incdirs: list[str] = (), defines: list[str] = (), params: dict | None = None):
    d = D.Driver()
    d.addStandardArgs()
    # generous constant-evaluation budget: dynamic slicing re-evaluates design functions
    # (e.g. CRC/LFSR mask generators with nested loops) at simulation values
    args = ["slang", "--top", top, "-Wnone", "--max-constexpr-steps", "200000000"]
    for i in incdirs:
        args += ["-I", i]
    for x in defines:
        args += [f"-D{x}"]
    for kk, vv in (params or {}).items():
        args += ["-G", f"{kk}={vv}"]
    args += list(files)
    if not d.parseCommandLine(" ".join(args), D.CommandLineOptions()):
        raise RuntimeError("bad command line")
    d.processOptions()
    d.parseAllSources()
    comp = d.createCompilation()
    errs = [x for x in comp.getAllDiagnostics() if x.isError()]
    msgs = [pyslang.DiagnosticEngine.reportAll(d.sourceManager, [e]) for e in errs[:5]]
    return d, comp, errs, msgs


def build_graph(top, files, incdirs=(), defines=(), params=None, field_sensitive=None):
    d, comp, errs, msgs = elaborate(top, files, incdirs, defines, params)
    root = comp.getRoot()
    b = Builder(comp, d.sourceManager)
    if field_sensitive is not None:
        b.field_sensitive = field_sensitive
    for t in root.topInstances:
        b.walk_instance(t)
    b.g.errors = msgs
    b.g.n_errors = len(errs)
    b._keepalive = (d, comp)       # nanobind objects must outlive graph use
    b.g._builder = b
    return b.g
