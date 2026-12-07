// Python bindings: chipctx._native.{Wave, Engine}. Values cross the boundary as tuples:
// (w, v) for 2-state, (w, v, x, z) for 4-state, None for Python's None.
#include <pybind11/functional.h>
#include <pybind11/pybind11.h>
#include <pybind11/stl.h>
#include "engine.h"
#include "wave.h"

namespace py = pybind11;
using namespace cc;

namespace {

void int_to_words(py::handle o, uint32_t w, uint64_t* out) {
    uint32_t n = nwords(w);
    if (n == 1) {
        out[0] = PyLong_AsUnsignedLongLongMask(o.ptr()) & (w >= 64 ? ~0ULL : ((1ULL << w) - 1));
        if (PyErr_Occurred()) throw py::error_already_set();
        return;
    }
    py::int_ mask = py::reinterpret_steal<py::int_>(
        PyNumber_Subtract(py::int_(1).attr("__lshift__")(w).ptr(), py::int_(1).ptr()));
    py::object m = py::reinterpret_steal<py::object>(PyNumber_And(o.ptr(), mask.ptr()));
    py::bytes b = m.attr("to_bytes")(n * 8, "little");
    std::string s = b;
    std::memcpy(out, s.data(), n * 8);
}

py::object words_to_int(const uint64_t* d, uint32_t n) {
    if (n == 1) return py::reinterpret_steal<py::object>(PyLong_FromUnsignedLongLong(d[0]));
    py::bytes b(reinterpret_cast<const char*>(d), n * 8);
    return py::module_::import("builtins").attr("int").attr("from_bytes")(b, "little");
}

// tuple (w, v[, x, z]) or None -> Val; returns false for None
bool to_val(py::handle t, Val& out) {
    if (t.is_none()) { out = Val::nil_val(); return false; }
    py::tuple tt = py::reinterpret_borrow<py::tuple>(t);
    uint32_t w = tt[0].cast<uint32_t>();
    if (w == 0) w = 1;
    bool four = false;
    if (tt.size() == 4) {
        bool xz = py::cast<bool>(tt[2]) || py::cast<bool>(tt[3]);
        four = xz;
    }
    out.alloc(w, four);
    int_to_words(tt[1], w, out.v());
    if (four) {
        int_to_words(tt[2], w, out.x());
        int_to_words(tt[3], w, out.z());
    }
    return true;
}

py::object from_val(const Val& v) {
    if (v.nil) return py::none();
    uint32_t n = v.n();
    if (!v.has_xz()) return py::make_tuple(v.w, words_to_int(v.v(), n));
    return py::make_tuple(v.w, words_to_int(v.v(), n), words_to_int(v.x(), n), words_to_int(v.z(), n));
}

// a Python int of unknown width (Engine.value_int) -> 2-state Val
void int_val(py::handle o, Val& out) {
    py::int_ i = py::reinterpret_borrow<py::int_>(o);
    uint64_t bl = i.attr("bit_length")().cast<uint64_t>();
    uint32_t w = (uint32_t)std::max<uint64_t>(64, ((bl + 63) / 64) * 64);
    out.alloc(w, false);
    int_to_words(o, w, out.v());
}

std::vector<int> ints(py::handle l) {
    std::vector<int> r;
    for (auto x : l) r.push_back(x.cast<int>());
    return r;
}

struct PyEngine {
    std::shared_ptr<Wave> wave;
    std::unique_ptr<Engine> eng;
    py::object props, value_int_cb, value_cb, exec_cb, exec_rec_cb, mem_init_cb, lower_cb, monitor_cb;

    PyEngine(std::shared_ptr<Wave> w, py::object props_, py::object vi, py::object v, py::object ex, py::object exr,
             py::object mi, py::object lower)
        : wave(std::move(w)), props(props_), value_int_cb(vi), value_cb(v), exec_cb(ex), exec_rec_cb(exr),
          mem_init_cb(mi), lower_cb(lower) {
        Callbacks cb;
        cb.props = [this](int sid) {
            Sig& s = eng->sigs[sid];
            py::tuple t = props(s.name);
            py::object code = t[0];
            Sig& s2 = eng->sigs[sid];
            s2.code = code.is_none() ? -1 : wave->index(code.cast<std::string>());
            s2.automatic = t[1].cast<bool>();
            s2.unpacked = t[2].cast<bool>();
            s2.relevant = t[3].cast<bool>();
            s2.hz = t[4].cast<bool>();
            s2.clock = t[5].cast<bool>();
            s2.elem = t[6].cast<bool>();
            s2.rd_comb = ints(t[7]);
            s2.rd_seq = ints(t[8]);
            s2.wunits = ints(t[9]);
            s2.writers = ints(t[10]);
        };
        cb.value_int = [this](int sid, int k, Val& out) {
            py::object r = value_int_cb(eng->sigs[sid].name, k);
            if (r.is_none()) return false;
            int_val(r, out);
            return true;
        };
        cb.value = [this](int sid, int k, Val& out) {
            py::object r = value_cb(eng->sigs[sid].name, k);
            return to_val(r, out);
        };
        cb.mem_initial = [this](int sid, Val& out) {
            py::object r = mem_init_cb(eng->sigs[sid].name);
            return to_val(r, out);
        };
        cb.exec = [this](int uid, int k, RunRes& r) {
            py::tuple t = exec_cb(uid, k, eng->settle_buf != nullptr);
            r.fallback = t[0].cast<bool>();
            r.inexact = t[1].cast<bool>();
            r.finished = t[2].cast<bool>();
            for (auto x : t[3]) r.inexact_keys.push_back(eng->intern(x.cast<std::string>()));
            for (auto x : t[4]) r.final_keys.push_back(eng->intern(x.cast<std::string>()));
            for (auto x : t[5]) {
                py::tuple kv = py::reinterpret_borrow<py::tuple>(x);
                int sid = eng->intern(kv[0].cast<std::string>());
                Val v;
                to_val(kv[1], v);
                r.values.emplace_back(sid, std::move(v));
            }
        };
        cb.exec_rec_elems = [this](int uid, int k, std::vector<int>& out) {
            py::list l = exec_rec_cb(uid, k);
            for (auto x : l) out.push_back(eng->intern(x.cast<std::string>()));
        };
        cb.monitor = [this](int k) { return monitor_cb(k).cast<bool>(); };
        cb.lower = [this](int uid) {
            py::object p = lower_cb(uid);
            if (!p.is_none()) set_prog(uid, py::reinterpret_borrow<py::tuple>(p));
        };
        eng.reset(new Engine(wave, cb));
    }

    void set_prog(int uid, py::tuple t) {
        // (slots, consts, code, keys, stores, affs)
        std::unique_ptr<Prog> P(new Prog());
        py::list slots = t[0], consts = t[1], code = t[2], keys = t[3], stores = t[4], affs = t[5];
        uint32_t off = 0;
        for (auto s : slots) {
            uint32_t w = s.cast<uint32_t>();
            if (w == 0) w = 1;
            P->sw.push_back(w);
            P->so.push_back(off);
            off += nwords(w);
        }
        P->nframe = off;
        P->frame.assign(off + 1, 0);
        for (auto c : consts) {
            py::tuple ct = py::reinterpret_borrow<py::tuple>(c);
            int s = ct[0].cast<int>();
            int_to_words(ct[1], P->sw[s], P->frame.data() + P->so[s]);
        }
        size_t n = py::len(code);
        for (size_t i = 0; i + 4 < n; i += 5)
            P->code.push_back({code[i].cast<int32_t>(), code[i + 1].cast<int32_t>(), code[i + 2].cast<int32_t>(),
                               code[i + 3].cast<int32_t>(), code[i + 4].cast<int32_t>()});
        for (auto k : keys) P->sids.push_back(eng->intern(k.cast<std::string>()));
        for (auto s : stores) {
            py::tuple st = py::reinterpret_borrow<py::tuple>(s);
            Store D;
            D.kind = st[0].cast<int>();
            int ki = st[1].cast<int>();
            D.sid = ki >= 0 ? P->sids[ki] : -1;
            D.w = st[2].cast<uint32_t>();
            D.rootw = st[3].cast<uint32_t>();
            D.nb = st[4].cast<bool>();
            D.local = st[5].cast<int>();
            P->stores.push_back(D);
        }
        for (auto a : affs) {
            py::tuple at = py::reinterpret_borrow<py::tuple>(a);
            P->aff.emplace_back(at[0].cast<int64_t>(), at[1].cast<int64_t>());
        }
        eng->set_prog(uid, std::move(P));
    }

    py::dict replay(py::list forced, int k_end, py::list always, py::object k_start, long max_runs, py::list stop,
                    py::object monitor, int every) {
        std::vector<std::tuple<int, int, Val>> F;
        for (auto f : forced) {
            py::tuple ft = py::reinterpret_borrow<py::tuple>(f);
            Val v;
            to_val(ft[2], v);
            F.emplace_back(eng->intern(ft[0].cast<std::string>()), ft[1].cast<int>(), v);
        }
        std::vector<int> A = ints(always), S;
        for (auto s : stop) S.push_back(eng->intern(s.cast<std::string>()));
        monitor_cb = monitor;
        ReplayResult R = eng->replay(F, k_end, A, !k_start.is_none(), k_start.is_none() ? 0 : k_start.cast<int>(), max_runs, S,
                                     !monitor.is_none(), every);
        monitor_cb = py::none();
        py::dict d;
        d["horizon"] = R.has_horizon ? py::object(py::make_tuple(R.horizon_k, R.horizon_what)) : py::object(py::none());
        d["stopped_at"] = R.has_stopped ? py::object(py::int_(R.stopped_at)) : py::object(py::none());
        d["finished_at"] = R.has_finished ? py::object(py::int_(R.finished_at)) : py::object(py::none());
        d["budget_hit"] = R.budget_hit;
        d["replayed_through"] = R.replayed_through;
        d["runs"] = R.runs;
        d["sink_fallback"] = R.sink_fallback;
        d["stopped_by_key"] = R.stopped_by_key ? py::object(py::int_(R.stopped_key_k)) : py::object(py::none());
        return d;
    }
};

}  // namespace

PYBIND11_MODULE(_native, m) {
    m.doc() = "chipctx native replay core (see native/engine.h)";

    py::class_<Wave, std::shared_ptr<Wave>>(m, "Wave")
        .def(py::init<const std::string&>(), py::call_guard<py::gil_scoped_release>())
        .def("names", [](const Wave& w) { return w.names; })
        .def("widths", [](const Wave& w) {
            std::vector<std::pair<std::string, uint32_t>> r;
            for (size_t i = 0; i < w.codes.size(); i++) r.emplace_back(w.codes[i], w.width[i]);
            return r;
        })
        .def("raw", [](const Wave& w, const std::string& code, int k, bool early) -> py::object {
            int ci = w.index(code);
            if (ci < 0) return py::none();
            return py::str(w.to_string(ci, w.change_at(ci, k, early)));
        })
        .def("at_edge", [](const Wave& w, const std::string& code, int k) -> py::object {
            int ci = w.index(code);
            if (ci < 0) return py::none();
            long i = w.change_at_edge(ci, k);
            if (i < 0) return py::none();
            return py::str(w.to_string(ci, i));
        })
        .def("rising", [](const Wave& w, const std::string& code) {
            int ci = w.index(code);
            return ci < 0 ? std::vector<uint64_t>() : w.rising(ci);
        })
        .def("set_edges", [](Wave& w, std::vector<uint64_t> e) { w.edges = std::move(e); })
        .def("copy", [](const Wave& w) { return std::make_shared<Wave>(w); })
        .def_property_readonly("ncycles", &Wave::ncycles)
        .def("nchanges", [](const Wave& w) {
            size_t n = 0;
            for (auto& t : w.times) n += t.size();
            return n;
        });

    py::class_<PyEngine>(m, "Engine")
        .def(py::init<std::shared_ptr<Wave>, py::object, py::object, py::object, py::object, py::object, py::object, py::object>())
        .def("intern", [](PyEngine& p, const std::string& n) { return p.eng->intern(n); })
        .def("add_clock", [](PyEngine& p, std::vector<int> e) { return p.eng->add_clock(e); })
        .def("add_unit", [](PyEngine& p, bool seq, bool latch, bool rec, bool sink, int rank, int clock, const std::string& name) {
            return p.eng->add_unit(seq, latch, rec, sink, rank, clock, name);
        })
        .def("set_wr", [](PyEngine& p, int uid, py::list names) {
            std::vector<int> s;
            for (auto n : names) s.push_back(p.eng->intern(n.cast<std::string>()));
            p.eng->unit(uid).wr = s;
        })
        .def("set_early", [](PyEngine& p, py::list codes) {
            std::vector<int> c;
            for (auto x : codes) c.push_back(p.wave->index(x.cast<std::string>()));
            p.eng->set_early(c);
        })
        .def("set_prog", &PyEngine::set_prog)
        .def("replay", &PyEngine::replay)
        .def("ch_get", [](PyEngine& p, int k, const std::string& name) -> py::object {
            StateMap* s = p.eng->state(k);
            if (!s || !s->live) return py::none();
            int sid = p.eng->find(name);
            if (sid < 0) return py::none();
            Val* v = s->find(sid);
            if (!v) return py::none();
            return py::make_tuple(from_val(*v));          // wrapped: (None,) is a stored None
        })
        .def("expand", [](PyEngine& p, std::vector<int> order, std::vector<std::vector<int>> reads,
                          std::vector<std::vector<int>> writes, std::vector<std::string> targets,
                          std::vector<uint32_t> widths, int k_lo, int k_hi, long max_runs) {
            // chipctx.sparse.expand: per target, [(state, value tuple or None)] where its value changes
            SettleSpec sp;
            sp.order = std::move(order); sp.reads = std::move(reads); sp.writes = std::move(writes);
            for (auto& n : targets) sp.tsid.push_back(p.eng->intern(n));
            sp.twidth = std::move(widths);
            sp.prepare();
            long runs = 0, unknown = 0;
            std::vector<std::vector<std::pair<int, Val>>> ch;
            {
                ch = p.eng->expand(sp, k_lo, k_hi, max_runs, runs, unknown);
            }
            py::list out;
            for (auto& c : ch) {
                py::list l;
                for (auto& kv : c) l.append(py::make_tuple(kv.first, kv.second.nil ? py::object(py::none()) : from_val(kv.second)));
                out.append(l);
            }
            p.eng->last_expand_runs = runs;
            return py::make_tuple(out, unknown);
        })
        .def_property_readonly("last_expand_runs", [](PyEngine& p) { return p.eng->last_expand_runs; })
        .def_property("full_from", [](PyEngine& p) { return p.eng->full_from; },
                      [](PyEngine& p, int k) { p.eng->full_from = k; })
        .def("settle_one", [](PyEngine& p, std::vector<int> order, std::vector<std::vector<int>> reads,
                              std::vector<std::vector<int>> writes, std::vector<std::string> targets,
                              std::vector<uint32_t> widths, int k, bool ones, long max_runs) {
            // diagnostics: (values, failed order positions, converged)
            SettleSpec sp;
            sp.order = std::move(order); sp.reads = std::move(reads); sp.writes = std::move(writes);
            for (auto& n : targets) sp.tsid.push_back(p.eng->intern(n));
            sp.twidth = std::move(widths);
            sp.prepare();
            std::vector<Val> out; std::vector<char> failed;
            bool conv = p.eng->settle(sp, k, ones, out, max_runs, &failed);
            py::list vals, fl;
            for (auto& v : out) vals.append(v.nil ? py::object(py::none()) : from_val(v));
            for (size_t i = 0; i < failed.size(); i++) if (failed[i]) fl.append((int)i);
            return py::make_tuple(vals, fl, conv);
        })
        .def("settle_get", [](PyEngine& p, const std::string& name) -> py::object {
            // during a settle's Python fallback: (value,) from the buffer, False if unknown there,
            // None if the buffer does not hold it (the recording does)
            StateMap* S = p.eng->settle_buf;
            int sid = p.eng->find(name);
            if (!S || sid < 0) return py::none();
            Val* v = S->find(sid);
            if (!v) return py::none();
            if (p.eng->read_log) p.eng->read_log->push_back(sid);
            if (v->nil) return py::bool_(false);
            return py::make_tuple(from_val(*v));
        })
        .def("int_at", [](PyEngine& p, int k, const std::string& name) -> py::object {
            // Trace.int of a replay: the changed value at k, else the recorded one; None if not 2-state
            int sid = p.eng->intern(name);
            StateMap* s = p.eng->state(k);
            if (s && s->live) {
                Val* v = s->find(sid);
                if (v) {
                    if (v->nil || v->has_xz()) return py::none();
                    return words_to_int(v->v(), v->n());
                }
            }
            Val out;
            if (!p.eng->value_int(sid, k, out)) return py::none();
            return words_to_int(out.v(), out.n());
        })
        .def("ch_items", [](PyEngine& p, int k) {
            py::list out;
            StateMap* s = p.eng->state(k);
            if (!s) return out;
            s->each([&](int sid, const Val& v) { out.append(py::make_tuple(p.eng->sigs[sid].name, from_val(v))); });
            return out;
        })
        .def("ch_len", [](PyEngine& p, int k) -> size_t {
            StateMap* s = p.eng->state(k);
            return s ? s->live : 0;
        })
        .def("ch_range", [](PyEngine& p) {
            return py::make_tuple(p.eng->ch_base, p.eng->ch_base + (int)p.eng->ch.size() - 1);
        })
        .def("total_changes", [](PyEngine& p) {
            size_t n = 0;
            for (auto& s : p.eng->ch) n += s.live;
            return n;
        })
        .def("run_unit", [](PyEngine& p, int uid, int k) -> py::object {
            RunRes r;
            if (!p.eng->run_vm(uid, k, r)) return py::none();
            py::list vals;
            for (auto& kv : r.values) vals.append(py::make_tuple(p.eng->sigs[kv.first].name, from_val(kv.second)));
            py::list inex;
            for (int s : r.inexact_keys) inex.append(p.eng->sigs[s].name);
            return py::make_tuple(r.finished, vals, inex);
        })
        .def("nsigs", [](PyEngine& p) { return p.eng->sigs.size(); })
        .def("lowered_units", [](PyEngine& p) {
            size_t n = 0;
            for (auto& u : p.eng->units) n += u.prog ? 1 : 0;
            return n;
        });
}
