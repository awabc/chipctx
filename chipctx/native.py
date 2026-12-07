"""Native replay: chipctx.dyn.Engine.replay executed by the C++ core (native/, module chipctx._native).

The core runs the replay loop and the units lowered by chipctx/lower.py. Everything else it asks the
Python engine, through callbacks that call the very methods the Python replay uses, so the answers are
the same by construction:
  - what a signal is (readers, writers, automatic, in the spec's cone, a horizon key, a clock),
  - a recorded value the VCD does not have (memories, untraced state: Engine.value / value_int),
  - an execution the VM cannot do (outside the IR subset, X/Z values, ...: Engine._exec, i.e. the
    compiled-Python path, then the reference evaluator Run).
The change set stays in native memory; NativeChanges is a read-only dict-like view of it.

CHIPCTX_NATIVE=0 turns the native core off (pure Python, the reference). Differential tests:
tests/test_native.py.
"""
import collections, collections.abc, os, weakref
import pyslang
from chipctx.compile import IntVal, Unsupported

try:
    from chipctx import _native
except ImportError:
    _native = None

_MISSING = object()


def available(e):
    return (_native is not None and os.environ.get("CHIPCTX_NATIVE", "1") != "0"
            and getattr(e.vcd, "_w", None) is not None)


def to_t(v):
    """a replay value (IntVal / slang ConstantValue / None) -> (w, v) or (w, v, x, z) or None"""
    if v is None:
        return None
    if type(v) is IntVal:
        return (v.w, v.v)
    from chipctx.dyn import Engine
    try:
        w, val, x, z = Engine._bits(v)
    except Exception:
        return None
    return (w, val) if not (x or z) else (w, val, x, z)


def from_t(t):
    if t is None:
        return None
    if len(t) == 2:
        return IntVal(t[0], t[1])
    w, v, x, z = t
    digits = "".join("x" if (x >> i) & 1 else "z" if (z >> i) & 1 else "1" if (v >> i) & 1 else "0"
                     for i in reversed(range(w)))
    return pyslang.ConstantValue(pyslang.SVInt(f"{w}'b{digits}"))


def version(e):
    """what the native engine's snapshot of the Python engine depends on"""
    v = e.vcd
    return (id(v), id(v.edge_of), getattr(e, "_rel_version", 0), len(v.code_of), len(v.early),
            id(getattr(e, "_rd", None)), len(e.mem_init))


class Native:
    """The native engine for one chipctx.dyn.Engine (rebuilt when what it snapshots changes)."""

    def __init__(self, e):
        from chipctx.dyn import is_elem
        self.e, self.is_elem = e, is_elem
        e._readers()
        self.uids = list(e.units)
        self.uidx = {u: i for i, u in enumerate(self.uids)}
        # the C++ engine holds its callbacks; they must not hold this object strongly: Python's collector
        # cannot see through the extension, so that cycle would keep the engine and its elaboration alive
        me = weakref.ref(self)
        cb = lambda name: (lambda *a: getattr(me(), name)(*a))
        self.n = _native.Engine(e.vcd._w, *(cb(x) for x in ("_props", "_value_int", "_value", "_exec", "_exec_rec",
                                                            "_mem_initial", "_lower")))
        sinks = e.sink_units()
        rank = {u: i for i, u in enumerate(sorted(self.uids, key=str))}     # replay's sorted(cand, key=str)
        clocks = {}
        for u in self.uids:
            U = e.units[u]
            c = U.get("clk")
            code = e.vcd.code_of.get(c) if c is not None else None
            es = e.vcd.edge_of.get(code) if code is not None else None
            if es is None:
                ci = -1
            else:
                if code not in clocks:
                    clocks[code] = self.n.add_clock(sorted(es))
                ci = clocks[code]
            self.n.add_unit(bool(U["seq"]), U.get("kind") == "latch", bool(U.get("rec")), u in sinks, rank[u], ci,
                            e._unit_name(u))
        self.n.set_early(sorted(e.vcd.early))
        for u in self.uids:
            ws = e._wr.get(u)
            if ws:
                self.n.set_wr(self.uidx[u], sorted(ws))
        self.version = version(e)
        self.generation = 0
        self._live = weakref.WeakSet()

    # --- callbacks: the Python engine's own answers -----------------------------------------
    def _props(self, name):
        e, units, ix = self.e, self.e.units, self.uidx
        rd = e.readers_of(name)
        return (e.vcd.code_of.get(name), bool(e.is_automatic(name)), bool(e._is_unpacked(name)), bool(e.relevant(name)),
                bool(e.horizon_hit(name)), bool(e.is_clock(name)), self.is_elem(name),
                [ix[u] for u in rd if not units[u]["seq"]], [ix[u] for u in rd if units[u]["seq"]],
                [ix[u] for u in e.writer_units(name)], [ix[u] for u in e.writers.get(name, ())])

    def _value_int(self, name, k):
        return self.e.value_int(name, k)

    def _value(self, name, k):
        return to_t(self.e.value(name, k))

    def _mem_initial(self, name):
        return to_t(self.e.mem_initial(name))

    def _exec(self, i, k, settling=False):
        if settling:                          # chipctx.sparse.expand: read the settle buffer
            try:
                r = self.e._exec(self.uids[i], k, SettleView(self.n, self.e))
            except UnknownValue:
                return (True, False, False, [], [], [])
        else:
            r = self.e._exec(self.uids[i], k, StateView(self.n, k))
        self.e.stats["native_py_runs"] += 1
        return (bool(r.fallback), bool(r.inexact), bool(r.finished), list(r.inexact_keys), list(r.final),
                [(key, to_t(v)) for key, v in r.values.items()])

    def _exec_rec(self, i, k):
        r0 = self.e._exec_rec(self.uids[i], k)
        return [x for x in r0.final if self.is_elem(x)]

    def _lower(self, i):
        from chipctx.lower import lower_unit
        e, uid = self.e, self.uids[i]
        if e.units[uid].get("rec"):
            return None
        p = e._lowered.get(uid, _MISSING)
        if p is _MISSING:
            try:
                p = lower_unit(e, uid)
            except Unsupported as ex:
                p = None
                e._lower_reasons[uid] = str(ex)
            except Exception as ex:           # a construct the lowering does not know: Python runs it
                p = None
                e._lower_reasons[uid] = f"error: {type(ex).__name__}: {ex}"
            e._lowered[uid] = p
        return p

    # --- replay -----------------------------------------------------------------------------
    def replay(self, forced, k_end, max_runs, always, k_start, stop_keys, monitor, monitor_every):
        e = self.e
        for old in list(self._live):          # earlier change sets still referenced: keep them in Python
            old._materialize()
        self.generation += 1
        F = [(key, k, to_t(cv)) for (key, k), cv in forced.items()]
        A = [self.uidx[u] for u in always if u in self.uidx]
        ch = NativeChanges(self)
        mon = None
        if monitor is not None:
            mon = lambda k: bool(monitor(ch, k))
        self.n.full_from = e.full_from if e.full_from is not None else 0x7fffffff
        R = self.n.replay(F, k_end, A, k_start, int(max_runs), sorted(stop_keys or ()), mon, int(monitor_every))
        e.horizon = tuple(R["horizon"]) if R["horizon"] is not None else None
        e.stopped_at = R["stopped_at"]
        e.finished_at = R["finished_at"]
        if e.horizon is not None:
            e.stats["replay_horizon"] = e.horizon[0]
        if R["stopped_by_key"] is not None:
            e.stats["replay_stopped_at"] = R["stopped_by_key"]
        e.stats["replay_sink_fallback"] += R["sink_fallback"]
        e.stats["replay_runs"] += R["runs"]
        e.replay_budget_hit = R["budget_hit"]
        e.replayed_through = R["replayed_through"]
        return ch


def get(e):
    nat = getattr(e, "_native", None)
    if nat is None or nat.version != version(e):
        nat = e._native = Native(e)
    return nat


def replay(e, forced, k_end, max_runs, always, k_start, stop_keys, monitor, monitor_every):
    return get(e).replay(forced, k_end, max_runs, always, k_start, stop_keys, monitor, monitor_every)


class UnknownValue(BaseException):
    """raised when a settle's Python fallback reads a value that is unknown in the buffer. Not an
    Exception, so no handler inside the evaluator can swallow it and carry on with a guess."""


class SettleView:
    """the settle buffer of chipctx.sparse.expand as an override dict for Engine._exec.
    Every combinational value is in the buffer, so a value that is in neither the buffer nor the
    recording is state no recording has: unknown here (rebuilding it would re-run the design's history
    in Python on every read, and an unknown is always allowed)."""
    __slots__ = ("_n", "_e")

    def __init__(self, n, e):
        self._n, self._e = n, e

    def _get(self, key):
        t = self._n.settle_get(key)
        if t is False:
            raise UnknownValue(key)
        if t is None:
            e = self._e
            if not e.vcd.has(key) and not e.is_automatic(key) and e.writer_units(key):
                raise UnknownValue(key)
        return t

    def get(self, key, default=None):
        t = self._get(key)
        return default if t is None else from_t(t[0])

    def __getitem__(self, key):
        t = self._get(key)
        if t is None:
            raise KeyError(key)
        return from_t(t[0])

    def __contains__(self, key):
        return self._get(key) is not None

    def items(self):
        return []

    def keys(self):
        return []

    def __iter__(self):
        return iter(())

    def __len__(self):
        return 0

    def __bool__(self):                       # never "no override" (Run tests `if override`)
        return True


class StateView:
    """read-only dict view of the changes at one state (ch[k] of the Python replay)"""
    __slots__ = ("_n", "k")

    def __init__(self, n, k):
        self._n, self.k = n, k

    def get(self, key, default=None):
        t = self._n.ch_get(self.k, key)
        return default if t is None else from_t(t[0])

    def __getitem__(self, key):
        t = self._n.ch_get(self.k, key)
        if t is None:
            raise KeyError(key)
        return from_t(t[0])

    def __contains__(self, key):
        return self._n.ch_get(self.k, key) is not None

    def items(self):
        return [(name, from_t(t)) for name, t in self._n.ch_items(self.k)]

    def keys(self):
        return [name for name, _ in self._n.ch_items(self.k)]

    def values(self):
        return [from_t(t) for _, t in self._n.ch_items(self.k)]

    def __iter__(self):
        return iter(self.keys())

    def __len__(self):
        return self._n.ch_len(self.k)


class NativeChanges(collections.abc.Mapping):
    """{state: {key: value}} of a native replay, read lazily from native memory. A later replay on the
    same engine first copies this one into Python (so earlier results stay valid)."""

    __hash__ = object.__hash__

    def __init__(self, nat):
        self._n, self._d, self._e = nat.n, None, nat.e
        nat._live.add(self)

    def _materialize(self):
        if self._d is None:
            lo, hi = self._n.ch_range()
            self._d = {k: dict(StateView(self._n, k).items()) for k in range(lo, hi + 1)}
            self._n = None

    def _range(self):
        lo, hi = self._n.ch_range()
        return range(lo, hi + 1)

    def __getitem__(self, k):
        if self._d is not None:
            return self._d.get(k, {})
        return StateView(self._n, k)

    def get(self, k, default=None):
        if self._d is not None:
            return self._d.get(k, default)
        return StateView(self._n, k) if self._n.ch_len(k) else default

    def __contains__(self, k):
        return k in (self._d if self._d is not None else self._range())

    def __iter__(self):
        return iter(self._d if self._d is not None else self._range())

    def __len__(self):
        return len(self._d if self._d is not None else self._range())

    def int_at(self, key, k):
        """chipctx.spec.Trace.int: the replayed 2-state value of `key` at state k, or None"""
        if self._d is not None:
            v = self._d.get(k, {}).get(key)
            if v is not None:
                from chipctx.spec import bits
                b = bits(v)
                return None if b is None or b[2] else b[1]
            return self._e.value_int(key, k)
        return self._n.int_at(k, key)

    def total(self):
        return sum(len(v) for v in self._d.values()) if self._d is not None else self._n.total_changes()
