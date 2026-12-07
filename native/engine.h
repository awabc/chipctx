// Native replay: units lowered to a register IR (chipctx/lower.py) and executed by a small VM; the
// replay loop of chipctx.dyn.Engine.replay, statement for statement, over integer signal ids.
// Whatever the VM cannot execute (outside the IR subset, X/Z values, division by zero, ...) is
// handed back to Python (the compiled-Python path, then the reference evaluator Run), so the result
// is the Python engine's, only faster. Differential tests: tests/test_native.py.
#pragma once
#include <deque>
#include <functional>
#include <memory>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>
#include "val.h"
#include "wave.h"

namespace cc {

enum Op : int32_t {
    NOP = 0, MOV = 1, SEXT = 2, NOT = 3, NEG = 4, LNOT = 5, RAND = 6, ROR = 7, RXOR = 8, RNAND = 9,
    RNOR = 10, RXNOR = 11, POPC = 12, ONEHOT = 13, ONEHOT0 = 14, CLOG2 = 15,
    ADD = 20, SUB = 21, MUL = 22, AND = 23, OR = 24, XOR = 25, XNOR = 26, EQ = 27, NE = 28,
    LTU = 29, LEU = 30, GTU = 31, GEU = 32, LTS = 33, LES = 34, GTS = 35, GES = 36,
    SHL = 37, SHR = 38, ASHR = 39, DIVU = 40, MODU = 41, DIVS = 42, MODS = 43, POW = 44, LEQV = 45,
    SLICE = 50, SLICEI = 51, ZERO = 52, INS = 53, REPL = 54, AFF = 55, IADD = 56,
    LOAD = 60, LOADE = 61, STORE = 62,
    JMP = 70, JZ = 71, JNZ = 72, FIN = 73, LOOPG = 74, RAISE = 75, INEXACT = 76,
};

struct Insn { int32_t op, d, a, b, c; };

struct Store {
    int kind;        // 0: signal (sid), 1: element of array `sid` (index in slot d), 2: local slot
    int sid;         // signal / array base (kinds 0, 1)
    uint32_t w, rootw;
    bool nb;
    int local;       // kind 2
};

struct Prog {
    std::vector<uint32_t> sw;          // slot widths
    std::vector<uint32_t> so;          // slot word offsets
    uint32_t nframe = 0;
    std::vector<uint64_t> frame;       // persistent frame, constants pre-filled
    std::vector<Insn> code;
    std::vector<int> sids;             // key index -> sid
    std::vector<Store> stores;
    std::vector<std::pair<int64_t, int64_t>> aff;
};

struct Unit {
    bool seq = false, latch = false, rec = false, sink = false;
    int rank = 0;
    int clock = -1;                    // index into Engine::ticks, -1: ticks at every edge
    std::string name;
    std::vector<int> wr;               // keys this unit can write (Engine._wr)
    std::unique_ptr<Prog> prog;        // nullptr: not lowered (Python executes it)
    bool asked = false;                // lowering requested (lazily, at the first execution)
};

struct Sig {
    std::string name;
    int code = -1;                     // wave code index, -1: not recorded
    bool automatic = false, unpacked = false, relevant = false, hz = false, clock = false, elem = false;
    std::vector<int> rd_comb, rd_seq;  // readers_of(key), split by kind
    std::vector<int> wunits;           // writer_units(key)
    std::vector<int> writers;          // writers.get(key, ())
};

// Python dict semantics: assignment keeps an existing key's position; delete + insert appends.
struct StateMap {
    std::vector<std::pair<int, Val>> ents;
    std::unordered_map<int, uint32_t> idx;
    size_t live = 0;
    Val* find(int sid) {
        auto it = idx.find(sid);
        return it == idx.end() ? nullptr : &ents[it->second].second;
    }
    void set(int sid, const Val& v) {
        auto it = idx.find(sid);
        if (it != idx.end()) { ents[it->second].second = v; return; }
        idx[sid] = (uint32_t)ents.size();
        ents.emplace_back(sid, v);
        live++;
    }
    bool erase(int sid) {
        auto it = idx.find(sid);
        if (it == idx.end()) return false;
        ents[it->second].first = -1;
        ents[it->second].second = Val();
        idx.erase(it);
        live--;
        return true;
    }
    template <class F> void each(F f) const {
        for (auto& e : ents) if (e.first >= 0) f(e.first, e.second);
    }
    std::vector<int> keys() const {
        std::vector<int> r;
        r.reserve(live);
        for (auto& e : ents) if (e.first >= 0) r.push_back(e.first);
        return r;
    }
};

struct RunRes {
    bool fallback = false, inexact = false, finished = false, unsupported = false;
    std::vector<int> inexact_keys, final_keys;
    std::vector<std::pair<int, Val>> values;     // in Python dict order; Val.nil for None
};

struct Callbacks {
    // name -> (code, automatic, unpacked, relevant, hz, clock, elem, readers, writer_units, writers)
    std::function<void(int sid)> props;
    std::function<bool(int sid, int k, Val& out)> value_int;     // untraced 2-state value
    std::function<bool(int sid, int k, Val& out)> value;         // untraced value (any)
    std::function<void(int uid, int k, RunRes& out)> exec;       // Python execution (fallback)
    std::function<void(int uid, int k, std::vector<int>& out)> exec_rec_elems;
    std::function<bool(int sid, Val& out)> mem_initial;
    std::function<bool(int k)> monitor;
    std::function<void(int uid)> lower;                           // may call Engine::set_prog
};

struct ReplayResult {
    bool has_horizon = false;
    int horizon_k = 0;
    std::string horizon_what;
    bool has_stopped = false, has_finished = false;
    int stopped_at = 0, finished_at = 0;
    bool budget_hit = false;
    int replayed_through = 0;
    long runs = 0;
    long sink_fallback = 0, vm_runs = 0, py_runs = 0, vm_unsupported = 0;
    bool stopped_by_key = false;
    int stopped_key_k = 0;
};

// Expansion of a reduced recording (chipctx/sparse.py): the combinational values the recording lacks,
// computed state by state from the recorded ones.
struct SettleSpec {
    std::vector<int> order;                       // units (topological order of their dependences)
    std::vector<std::vector<int>> reads;          // per order position: target indices it reads
    std::vector<std::vector<int>> writes;         // per order position: target indices it may write
    std::vector<int> tsid;                        // per target: signal id
    std::vector<uint32_t> twidth;                 // per target: width
    // derived by prepare()
    std::vector<std::vector<int>> readers;        // per target: order positions reading it
    std::vector<int> py_fail, py_ok;              // per order position: failed / successful Python fallbacks
    std::unordered_map<int, int> tidx;            // sid -> target index
    void prepare() {
        readers.assign(tsid.size(), {});
        for (size_t p = 0; p < reads.size(); p++)
            for (int t : reads[p]) readers[t].push_back((int)p);
        tidx.clear();
        for (size_t i = 0; i < tsid.size(); i++) tidx[tsid[i]] = (int)i;
        py_fail.assign(order.size(), 0);
        py_ok.assign(order.size(), 0);
    }
};

class Engine {
  public:
    Engine(std::shared_ptr<Wave> wave, Callbacks cb);

    // setup
    int intern(const std::string& name);
    int find(const std::string& name) const {
        auto it = sid_of.find(name);
        return it == sid_of.end() ? -1 : it->second;
    }
    Sig& sig(int sid) { return sigs[sid]; }
    int add_clock(const std::vector<int>& edges);
    int add_unit(bool seq, bool latch, bool rec, bool sink, int rank, int clock, const std::string& name);
    Unit& unit(int uid) { return units[uid]; }
    void set_early(const std::vector<int>& code_idx);
    void set_prog(int uid, std::unique_ptr<Prog> p) { units[uid].prog = std::move(p); }
    int elem_sid(int base, uint64_t idx);

    // values in the recording
    bool value_int(int sid, int k, Val& out);     // 2-state or false
    bool value(int sid, int k, Val& out);         // any value or false (None)
    bool ticks(int uid, int k) const;

    // one VM execution on recorded values (no overrides); false: the VM cannot (Python would run it)
    bool run_vm(int uid, int k, RunRes& r) {
        if (!units[uid].asked) { units[uid].asked = true; cb.lower(uid); }
        return units[uid].prog && vm(uid, k, nullptr, r);
    }

    // settle state k from all targets = 0 (ones = false) or all ones: out[t] = value, nil = unknown.
    // Returns false if it did not converge within max_runs unit executions.
    bool settle(SettleSpec& sp, int k, bool ones, std::vector<Val>& out, long max_runs,
                std::vector<char>* failed_out = nullptr);
    // both starts at every state in [k_lo, k_hi]; per target, the states where its value changes
    // (nil: unknown there). Values on which the two starts disagree are unknown.
    std::vector<std::vector<std::pair<int, Val>>> expand(SettleSpec& sp, int k_lo, int k_hi, long max_runs_per_state,
                                                         long& stat_runs, long& stat_unknown);

    // replay
    ReplayResult replay(const std::vector<std::tuple<int, int, Val>>& forced, int k_end, const std::vector<int>& always,
                        bool has_k_start, int k_start, long max_runs, const std::vector<int>& stop_keys,
                        bool has_monitor, int monitor_every);
    // the change set of the last replay
    int ch_base = 0;
    std::vector<StateMap> ch;
    StateMap* state(int k) {
        int i = k - ch_base;
        return (i >= 0 && i < (int)ch.size()) ? &ch[i] : nullptr;
    }

    StateMap* settle_buf = nullptr;               // during settle(): the buffer Python fallbacks read
    bool nil_read = false;                        // the last VM run failed on an unknown value
    std::vector<int>* read_log = nullptr;          // during settle(): buffer values a run read
    std::vector<int>* wave_log = nullptr;          // during expand(): recorded values a run read
    long last_expand_runs = 0;                    // unit runs of the last expand() (statistics)
    int full_from = 0x7fffffff;                   // replay: from this state on, every replayable unit runs

    std::vector<Sig> sigs;
    std::vector<Unit> units;
    std::shared_ptr<Wave> wave;

  private:
    StateMap& st(int k);
    void exec(int uid, int kread, StateMap* over, RunRes& r);
    bool vm(int uid, int kread, StateMap* over, RunRes& r);
    void rec_elems(int uid, int k, std::vector<int>& out);
    bool differs(int sid, int k, const Val& nv);

    Callbacks cb;
    std::unordered_map<std::string, int> sid_of;
    struct PairHash {
        size_t operator()(const std::pair<int, uint64_t>& p) const {
            return std::hash<uint64_t>()(p.second * 0x9E3779B97F4A7C15ULL ^ (uint64_t)(uint32_t)p.first);
        }
    };
    std::unordered_map<std::pair<int, uint64_t>, int, PairHash> elem_of;   // (array sid, index) -> element sid
    std::vector<char> early;                       // per code index
    std::vector<std::vector<char>> tick_tab;
    std::unordered_map<uint64_t, Val> memo_i, memo_v;
    std::unordered_set<uint64_t> none_i, none_v;
    std::unordered_map<int, std::pair<bool, Val>> memo_init;

    // VM scratch (runs never nest)
    uint32_t run_id = 0;
    std::vector<uint32_t> l_stamp, n_stamp, c_stamp;
    std::vector<uint32_t> l_pos, n_pos, c_pos;
    struct Ent { int sid; uint32_t w, off; };
    std::vector<Ent> L, N, C;
    std::vector<uint64_t> buf;
    void grow_scratch();
};

}  // namespace cc
