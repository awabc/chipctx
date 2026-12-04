"""Specifications: what "correct" means for a run, without a golden RTL.

A *checker* reads a trace (the recorded run, or a replayed one) and returns failures. Each
failure names the cycle, a human message and, when it can, the DUT signals that carry the wrong
value together with their expected values. Those become the symptom the localizer starts from,
so the reference is the testbench's own notion of correctness (a scoreboard, an assertion, an ISA
model) instead of a previous good version of the design.

  Trace(engine, changes=None)      value(key, k) from the recording, overridden by replay changes
  Failure(k, msg, targets)         targets = [(key, expected ConstantValue | (value, care mask))]
  checker(trace, k_end=None, complete=True) -> [Failure]   (complete=False: a prefix of the run;
                                    report only failures already certain)

Built-in checkers
  GoldenDiff         every DUT output equals a reference recording (the old behaviour)
  StreamScoreboard   valid/ready streams: what leaves `out` equals what entered `inp`
                     (through an expected-output transform), frame by frame, and nothing is lost
  PulseCount         a flag rises exactly N times (N = 0: an error flag that must never rise)
  NeverHigh          flags that must stay 0
  AllOf              conjunction; failures sorted by cycle
"""
from dataclasses import dataclass, field
import pyslang


def cv_of(width, value):
    return pyslang.ConstantValue(pyslang.SVInt(f"{width}'h{value:x}"))


def bits(cv):
    """(width, value, has_x) of a ConstantValue, or None."""
    if cv is None:
        return None
    from chipctx.dyn import Engine
    try:
        w, v, x, z = Engine._bits(cv)
    except Exception:
        return None
    return w, v, bool(x or z)


@dataclass
class Failure:
    k: int                                     # state index (after edge k) where the wrong value is visible
    msg: str
    targets: list = field(default_factory=list)  # [(key, expected)] DUT signals to explain

    def to_json(self):
        return dict(edge=self.k, msg=self.msg, signals=[t for t, _ in self.targets],
                    expected=[str(e[0]) + f"/mask {e[1]:#x}" if isinstance(e, tuple) else str(e) for _, e in self.targets])


class Trace:
    """Values of a run: the recording, or a replay of it (changes = Engine.replay output)."""

    def __init__(self, engine, changes=None, k_end=None):
        self.e, self.ch = engine, changes or {}
        n = engine.vcd.ncycles
        self.k_end = n - 1 if k_end is None else min(k_end, n - 1)

    def value(self, key, k):
        v = self.ch.get(k, {}).get(key) if self.ch else None
        return v if v is not None else self.e.value(key, k)

    def int(self, key, k):
        ch = self.ch
        if ch:
            fast = getattr(ch, "int_at", None)            # native replay: one call, no ConstantValue
            if fast is not None:
                return fast(key, k)
            v = ch.get(k, {}).get(key)
            if v is not None:
                b = bits(v)
                return None if b is None or b[2] else b[1]
        return self.e.value_int(key, k)                   # the recording: same answer as bits(value())

    def ticks(self, clock, k):
        return self.e.vcd.ticks(clock, k)


class GoldenDiff:
    """The old reference: every output of the DUT instance equals a reference recording."""

    def __init__(self, ref_vcd, outputs):
        self.ref, self.outs = ref_vcd, list(outputs)

    def __call__(self, tr, k_end=None, complete=True):
        k_end = tr.k_end if k_end is None else k_end
        for k in range(0, min(k_end, self.ref.ncycles - 1) + 1):
            bad = []
            for o in self.outs:
                g = self.ref.raw(o, k)
                if g is None or "x" in g:
                    continue
                b = bits(tr.value(o, k))
                if b is None or b[2] or b[1] != int(g, 2):
                    bad.append((o, pyslang.ConstantValue(pyslang.SVInt(f"{len(g)}'b{g}"))))
            if bad:
                return [Failure(k, "differs from the reference run: " + ", ".join(o for o, _ in bad), bad)]
        return []


class NeverHigh:
    """Flags that must never be 1 in this test (error / overflow / bad-frame outputs)."""

    def __init__(self, keys, clock=None):
        self.keys, self.clock = list(keys), clock

    def __call__(self, tr, k_end=None, complete=True):
        k_end = tr.k_end if k_end is None else k_end
        for k in range(0, k_end + 1):
            if self.clock and not tr.ticks(self.clock, k) and k:
                continue
            for key in self.keys:
                v = tr.int(key, k)
                if v:
                    w = bits(tr.value(key, k))[0]
                    return [Failure(k, f"{key} is {v}, must stay 0", [(key, cv_of(w, 0))])]
        return []


class StreamScoreboard:
    """Valid/ready byte streams into and out of the DUT. Input frames (bytes where keep is set, ended
    by last) are mapped by `expect(n, frame_bytes) -> bytes | None` (None: the DUT must drop frame n;
    default: unchanged) and must come out of `out` in order, re-chunked into beats of `nb` bytes, with
    user low on every last beat. A beat transfers at a rising edge of its clock when valid and ready
    were both 1 in the state before the edge.

    `inp` / `out`: dicts with keys data, keep, valid, ready, last [, user] -> signal keys. Use the DUT
    port keys for `out`: a failure names them, with their expected values, as the symptom."""

    def __init__(self, inp, out, clock, out_clock=None, nb=8, expect=None, max_latency=None):
        self.i, self.o, self.ci, self.co, self.nb = inp, out, clock, out_clock or clock, nb
        self.expect = expect or (lambda n, b: b)
        self.max_latency = max_latency      # edges from a frame's last input beat to its first output beat

    def beats(self, tr, s, clock, k_end):
        out = []
        for k in range(1, k_end + 1):
            if tr.ticks(clock, k) and tr.int(s["valid"], k - 1) == 1 and tr.int(s["ready"], k - 1) == 1:
                out.append(dict(k=k - 1, data=tr.int(s["data"], k - 1), keep=tr.int(s["keep"], k - 1) or 0,
                                last=tr.int(s["last"], k - 1) or 0, user=(tr.int(s["user"], k - 1) or 0) if "user" in s else 0))
        return out

    def frames(self, beats):
        fr, cur = [], []
        for b in beats:
            d = b["data"] or 0
            cur += [(d >> (8 * i)) & 0xFF for i in range(self.nb) if b["keep"] >> i & 1]
            if b["last"]:
                fr.append(cur); cur = []
                self._last_k.append(b["k"])
        return fr

    def __call__(self, tr, k_end=None, complete=True):
        k_end = tr.k_end if k_end is None else k_end
        self._last_k = []
        ins = self.frames(self.beats(tr, self.i, self.ci, k_end))
        exp = []                                    # expected output beats
        for n, f in enumerate(ins):
            e = self.expect(n, f)
            if e is None:
                continue
            for c in range(0, max(len(e), 1), self.nb):
                ch = e[c:c + self.nb]
                exp.append(dict(n=n, data=sum(x << (8 * i) for i, x in enumerate(ch)), keep=(1 << len(ch)) - 1,
                                last=int(c + self.nb >= len(e))))
        outs = self.beats(tr, self.o, self.co, k_end)
        w = 8 * self.nb
        for m, b in enumerate(outs):
            if m >= len(exp):
                return [Failure(b["k"], f"output beat {m}: no input data left to carry (extra beat)",
                                [(self.o["valid"], cv_of(1, 0))])]
            a = exp[m]
            mask = sum(0xFF << (8 * i) for i in range(self.nb) if a["keep"] >> i & 1)
            tg = []
            if b["keep"] != a["keep"]:
                tg.append((self.o["keep"], cv_of(self.nb, a["keep"])))
            if ((b["data"] or 0) & mask) != (a["data"] & mask):
                tg.append((self.o["data"], (cv_of(w, a["data"] & mask), mask)))
            if b["last"] != a["last"]:
                tg.append((self.o["last"], cv_of(1, a["last"])))
            if "user" in self.o and b["last"] and b["user"]:
                tg.append((self.o["user"], cv_of(1, 0)))
            if tg:
                return [Failure(b["k"], f"output beat {m} (input frame {a['n']}) differs: " + ", ".join(t for t, _ in tg), tg)]
        if self.max_latency is not None and len(outs) < len(exp):
            # liveness as safety: the next expected beat's frame had a deadline
            n = exp[len(outs)]["n"]
            dl = self._last_k[n] + self.max_latency if n < len(self._last_k) else None
            if dl is not None and dl <= k_end:
                idle = tr.int(self.o["valid"], dl) != 1
                return [Failure(dl, f"input frame {n} not delivered within {self.max_latency} edges "
                                    f"(output beat {len(outs)} missing)", [(self.o["valid"], cv_of(1, 1))] if idle else [])]
        if complete and len(outs) < len(exp):
            return [Failure(k_end, f"{len(exp) - len(outs)} expected output beats never came out "
                                   f"(input frame {exp[len(outs)]['n']} onwards)", [])]
        return []


class PulseCount:
    """Flag `key` must rise exactly `expected(trace, k_end)` times (default 0: never). An extra rise is
    a symptom at that edge (expected 0); missing rises are reported at the end of a complete run."""

    def __init__(self, key, expected=None):
        self.key, self.expected = key, expected or (lambda tr, k_end: 0)

    def __call__(self, tr, k_end=None, complete=True):
        k_end = tr.k_end if k_end is None else k_end
        want = self.expected(tr, k_end)
        n, prev = 0, 0
        for k in range(0, k_end + 1):
            v = tr.int(self.key, k) or 0
            if v and not prev:
                n += 1
                if n > want:
                    return [Failure(k, f"{self.key} rose {n} times, expected {want}", [(self.key, cv_of(1, 0))])]
            prev = v
        if complete and n < want:
            return [Failure(k_end, f"{self.key} rose {n} times, expected {want}", [])]
        return []


class AllOf:
    def __init__(self, *checkers):
        self.cs = checkers

    def __call__(self, tr, k_end=None, complete=True):
        out = []
        for c in self.cs:
            out += c(tr, k_end, complete=complete)
        return sorted(out, key=lambda f: f.k)
