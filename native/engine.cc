#include "engine.h"
#include <algorithm>
#include <stdexcept>

namespace cc {

namespace {

struct Unsup {};   // this execution needs Python (the compiled-Python path, then Run)

inline uint64_t m64(uint32_t w) { return w >= 64 ? ~0ULL : ((1ULL << w) - 1); }

// ---- multi-word helpers (values are little-endian word arrays, masked to their width) ----------
inline void wmask(uint64_t* d, uint32_t w) { d[nwords(w) - 1] &= topmask(w); }

inline void wmov(uint64_t* d, uint32_t wd, const uint64_t* a, uint32_t wa) {
    uint32_t nd = nwords(wd), na = nwords(wa);
    for (uint32_t i = 0; i < nd; i++) d[i] = i < na ? a[i] : 0;
    wmask(d, wd);
}

inline bool wbit(const uint64_t* a, uint32_t wa, uint64_t i) {
    return i < wa && ((a[i / 64] >> (i % 64)) & 1);
}

inline bool wiszero(const uint64_t* a, uint32_t wa) {
    uint32_t n = nwords(wa);
    for (uint32_t i = 0; i < n; i++) if (a[i]) return false;
    return true;
}

inline int wcmp(const uint64_t* a, uint32_t wa, const uint64_t* b, uint32_t wb) {
    uint32_t na = nwords(wa), nb = nwords(wb), n = na > nb ? na : nb;
    for (uint32_t i = n; i-- > 0;) {
        uint64_t x = i < na ? a[i] : 0, y = i < nb ? b[i] : 0;
        if (x != y) return x < y ? -1 : 1;
    }
    return 0;
}

// sign-extend a (width wa) to wd
inline void wsext(uint64_t* d, uint32_t wd, const uint64_t* a, uint32_t wa) {
    uint32_t nd = nwords(wd);
    bool neg = wa > 0 && wbit(a, wa, wa - 1);
    for (uint32_t i = 0; i < nd; i++) {
        uint64_t word = 0;
        for (uint32_t b = 0; b < 64; b++) {
            uint64_t pos = (uint64_t)i * 64 + b;
            if (pos >= wd) break;
            bool bit = pos < wa ? wbit(a, wa, pos) : neg;
            if (bit) word |= 1ULL << b;
        }
        d[i] = word;
    }
}

// result bit i (i < wd) = bit (i + off) of a, 0 beyond wa
inline void wextract(uint64_t* d, uint32_t wd, const uint64_t* a, uint32_t wa, uint64_t off) {
    uint32_t nd = nwords(wd), na = nwords(wa);
    for (uint32_t i = 0; i < nd; i++) {
        uint64_t bitpos = (uint64_t)i * 64 + off;
        uint64_t wi = bitpos / 64, sh = bitpos % 64;
        uint64_t lo = wi < na ? a[wi] : 0;
        uint64_t hi = (wi + 1) < na ? a[wi + 1] : 0;
        d[i] = sh ? ((lo >> sh) | (hi << (64 - sh))) : lo;
    }
    wmask(d, wd);
}

// d |= (a << off), truncated to wd
inline void wdeposit_or(uint64_t* d, uint32_t wd, const uint64_t* a, uint32_t wa, uint64_t off) {
    uint32_t na = nwords(wa), nd = nwords(wd);
    if (off >= wd) return;
    uint64_t ws = off / 64, sh = off % 64;
    for (uint32_t i = 0; i < na; i++) {
        uint64_t x = a[i];
        uint64_t t = ws + i;
        if (t < nd) d[t] |= x << sh;
        if (sh && t + 1 < nd) d[t + 1] |= x >> (64 - sh);
    }
    wmask(d, wd);
}

inline void wshl(uint64_t* d, uint32_t wd, const uint64_t* a, uint32_t wa, uint64_t s) {
    uint32_t nd = nwords(wd);
    for (uint32_t i = 0; i < nd; i++) d[i] = 0;
    if (s >= wd) return;
    wdeposit_or(d, wd, a, wa, s);
}

inline uint64_t popcnt(const uint64_t* a, uint32_t wa) {
    uint64_t c = 0;
    uint32_t n = nwords(wa);
    for (uint32_t i = 0; i < n; i++) c += __builtin_popcountll(a[i]);
    return c;
}

inline uint64_t bitlen(const uint64_t* a, uint32_t wa) {   // Python int.bit_length()
    uint32_t n = nwords(wa);
    for (uint32_t i = n; i-- > 0;)
        if (a[i]) return (uint64_t)i * 64 + (64 - __builtin_clzll(a[i]));
    return 0;
}

inline void setv(uint64_t* d, uint32_t wd, uint64_t v) {
    uint32_t n = nwords(wd);
    for (uint32_t i = 1; i < n; i++) d[i] = 0;
    d[0] = v & m64(wd);
}

inline bool wall_ones(const uint64_t* a, uint32_t wa) {
    uint32_t n = nwords(wa);
    for (uint32_t i = 0; i + 1 < n; i++) if (a[i] != ~0ULL) return false;
    return a[n - 1] == topmask(wa);
}

// shift amount from a slot: huge (>= 2^32) -> UINT64_MAX
inline uint64_t shamt(const uint64_t* b, uint32_t wb) {
    uint32_t n = nwords(wb);
    for (uint32_t i = 1; i < n; i++) if (b[i]) return ~0ULL;
    return b[0] >= (1ULL << 32) ? ~0ULL : b[0];
}

inline int64_t as_signed64(uint64_t v, uint32_t w) {
    if (w >= 64) return (int64_t)v;
    uint64_t sb = 1ULL << (w - 1);
    return (int64_t)((v ^ sb) - sb);
}

// two's-complement negate in place over n words
inline void wneg(uint64_t* d, uint32_t n) {
    unsigned __int128 carry = 1;
    for (uint32_t i = 0; i < n; i++) {
        unsigned __int128 s = (unsigned __int128)(~d[i]) + carry;
        d[i] = (uint64_t)s;
        carry = s >> 64;
    }
}

inline int wcmp_signed(const uint64_t* a, uint32_t wa, const uint64_t* b, uint32_t wb) {
    bool na = wa && wbit(a, wa, wa - 1), nb = wb && wbit(b, wb, wb - 1);
    if (na != nb) return na ? -1 : 1;
    uint32_t w = wa > wb ? wa : wb;
    std::vector<uint64_t> x(nwords(w)), y(nwords(w));
    wsext(x.data(), w, a, wa);
    wsext(y.data(), w, b, wb);
    return wcmp(x.data(), w, y.data(), w);
}

}  // namespace

// ================================================================================================
Engine::Engine(std::shared_ptr<Wave> w, Callbacks c) : wave(std::move(w)), cb(std::move(c)) {
    early.assign(wave->codes.size(), 0);
}

void Engine::grow_scratch() {
    size_t n = sigs.size();
    if (l_stamp.size() >= n) return;
    size_t m = n * 2 + 64;
    l_stamp.resize(m, 0); n_stamp.resize(m, 0); c_stamp.resize(m, 0);
    l_pos.resize(m, 0); n_pos.resize(m, 0); c_pos.resize(m, 0);
}

int Engine::intern(const std::string& name) {
    auto it = sid_of.find(name);
    if (it != sid_of.end()) return it->second;
    int sid = (int)sigs.size();
    sigs.emplace_back();
    sigs.back().name = name;
    sid_of[name] = sid;
    grow_scratch();
    cb.props(sid);            // fills code, flags, readers, writers
    return sid;
}

int Engine::elem_sid(int base, uint64_t idx) {
    auto key = std::make_pair(base, idx);
    auto it = elem_of.find(key);
    if (it != elem_of.end()) return it->second;
    int s = intern(sigs[base].name + "[" + std::to_string(idx) + "]");
    elem_of[key] = s;
    return s;
}

int Engine::add_clock(const std::vector<int>& edges) {
    std::vector<char> tab((size_t)std::max(wave->ncycles(), 0) + 1, 0);
    for (int e : edges) if (e >= 0 && e < (int)tab.size()) tab[e] = 1;
    tick_tab.push_back(std::move(tab));
    return (int)tick_tab.size() - 1;
}

int Engine::add_unit(bool seq, bool latch, bool rec, bool sink, int rank, int clock, const std::string& name) {
    units.emplace_back();
    Unit& u = units.back();
    u.seq = seq; u.latch = latch; u.rec = rec; u.sink = sink; u.rank = rank; u.clock = clock; u.name = name;
    return (int)units.size() - 1;
}

void Engine::set_early(const std::vector<int>& code_idx) {
    std::fill(early.begin(), early.end(), 0);
    for (int c : code_idx) if (c >= 0 && c < (int)early.size()) early[c] = 1;
}

bool Engine::ticks(int uid, int k) const {
    int c = units[uid].clock;
    if (c < 0) return true;
    const std::vector<char>& t = tick_tab[c];
    return k >= 0 && k < (int)t.size() - 1 && t[k];
}

// ---- values of the recording ---------------------------------------------------------------------
static inline uint64_t mkey(int sid, int k) { return ((uint64_t)(uint32_t)sid << 32) | (uint32_t)(k + 4); }

bool Engine::value_int(int sid, int k, Val& out) {
    int code = sigs[sid].code;
    if (code >= 0) {
        long i = wave->change_at(code, k, early[code]);
        wave->decode(code, i, out);
        return !out.four;
    }
    uint64_t mk = mkey(sid, k);
    auto it = memo_i.find(mk);
    if (it != memo_i.end()) { out = it->second; return true; }
    if (none_i.count(mk)) return false;
    if (cb.value_int(sid, k, out)) { memo_i[mk] = out; return true; }
    none_i.insert(mk);
    return false;
}

bool Engine::value(int sid, int k, Val& out) {
    int code = sigs[sid].code;
    if (code >= 0) {
        long i = wave->change_at(code, k, early[code]);
        wave->decode(code, i, out);
        return true;
    }
    uint64_t mk = mkey(sid, k);
    auto it = memo_v.find(mk);
    if (it != memo_v.end()) { out = it->second; return true; }
    if (none_v.count(mk)) return false;
    if (cb.value(sid, k, out)) { memo_v[mk] = out; return true; }
    none_v.insert(mk);
    return false;
}

bool Engine::differs(int sid, int k, const Val& nv) {
    Val old;
    if (!nv.nil && !nv.four) {
        if (value_int(sid, k, old)) return !same(nv, old);
    }
    if (value(sid, k, old)) return !same(nv, old);
    return true;
}

// ---- the VM --------------------------------------------------------------------------------------
bool Engine::vm(int uid, int kread, StateMap* over, RunRes& r) {
    Prog& P = *units[uid].prog;
    const bool seq = units[uid].seq;
    uint64_t* F = P.frame.data();
    ++run_id;
    if (run_id == 0) {       // wrapped: reset stamps
        std::fill(l_stamp.begin(), l_stamp.end(), 0);
        std::fill(n_stamp.begin(), n_stamp.end(), 0);
        std::fill(c_stamp.begin(), c_stamp.end(), 0);
        run_id = 1;
    }
    L.clear(); N.clear(); C.clear(); buf.clear();
    bool fin = false;
    Val tmpv;
    std::vector<int> inexact;

    auto S = [&](int s) -> uint64_t* { return F + P.so[s]; };
    auto W = [&](int s) -> uint32_t { return P.sw[s]; };

    // read a signal's whole value (G in compile.py); returns pointer into buf + width
    auto G = [&](int sid, uint32_t& vw) -> const uint64_t* {
        if (l_stamp[sid] == run_id) { Ent& e = L[l_pos[sid]]; vw = e.w; return buf.data() + e.off; }
        if (c_stamp[sid] == run_id) { Ent& e = C[c_pos[sid]]; vw = e.w; return buf.data() + e.off; }
        const Sig& s = sigs[sid];
        const Val* src = nullptr;
        if (seq && s.clock) {
            if (s.code < 0) throw Unsup();
            long i = wave->change_at_edge(s.code, kread + 1);
            if (i < 0) throw Unsup();
            wave->decode(s.code, i, tmpv);
            if (tmpv.four) throw Unsup();
            src = &tmpv;
        } else {
            Val* ov = over ? over->find(sid) : nullptr;
            if (ov) {
                if (ov->nil || ov->has_xz()) throw Unsup();
                src = ov;
            } else {
                if (!value_int(sid, kread, tmpv)) throw Unsup();
                src = &tmpv;
            }
        }
        uint32_t n = src->n();
        uint32_t off = (uint32_t)buf.size();
        buf.insert(buf.end(), src->v(), src->v() + n);
        // value_int may have interned nothing, but be safe with stamps sized to sigs
        if (c_stamp.size() <= (size_t)sid) grow_scratch();
        c_stamp[sid] = run_id; c_pos[sid] = (uint32_t)C.size();
        C.push_back({sid, src->w, off});
        vw = src->w;
        return buf.data() + off;
    };

    auto put = [&](bool nb, int sid, const uint64_t* words, uint32_t w) {
        std::vector<Ent>& E = nb ? N : L;
        std::vector<uint32_t>& stamp = nb ? n_stamp : l_stamp;
        std::vector<uint32_t>& pos = nb ? n_pos : l_pos;
        uint32_t n = nwords(w);
        if (stamp.size() <= (size_t)sid) grow_scratch();
        if (stamp[sid] == run_id) {
            Ent& e = E[pos[sid]];
            if (nwords(e.w) == n) {
                std::copy(words, words + n, buf.begin() + e.off);
                e.w = w;
                return;
            }
            uint32_t off = (uint32_t)buf.size();
            std::vector<uint64_t> tmp(words, words + n);
            buf.insert(buf.end(), tmp.begin(), tmp.end());
            e.off = off; e.w = w;
            return;
        }
        uint32_t off = (uint32_t)buf.size();
        std::vector<uint64_t> tmp(words, words + n);      // words may point into buf
        buf.insert(buf.end(), tmp.begin(), tmp.end());
        stamp[sid] = run_id; pos[sid] = (uint32_t)E.size();
        E.push_back({sid, w, off});
    };

    auto idx64 = [&](int s) -> uint64_t {      // an unsigned slot value used as an array index
        uint64_t* a = S(s);
        uint32_t n = nwords(W(s));
        for (uint32_t i = 1; i < n; i++) if (a[i]) throw Unsup();
        return a[0];
    };

    std::vector<uint64_t> t1, t2, t3;
    const size_t ncode = P.code.size();
    long steps = 0;
    try {
        for (size_t pc = 0; pc < ncode;) {
            const Insn& I = P.code[pc++];
            if (++steps > 50000000) throw Unsup();
            switch (I.op) {
            case NOP: break;
            case MOV: wmov(S(I.d), W(I.d), S(I.a), W(I.a)); break;
            case SEXT: {
                if (W(I.d) <= W(I.a)) wmov(S(I.d), W(I.d), S(I.a), W(I.a));
                else if (W(I.d) <= 64) {
                    uint64_t v = *S(I.a);
                    uint32_t wa = W(I.a);
                    uint64_t sb = 1ULL << (wa - 1);
                    *S(I.d) = ((v ^ sb) - sb) & m64(W(I.d));
                } else wsext(S(I.d), W(I.d), S(I.a), W(I.a));
                break;
            }
            case NOT: {
                uint32_t wd = W(I.d), nd = nwords(wd);
                t1.assign(nd, 0);
                wmov(t1.data(), wd, S(I.a), W(I.a));
                for (uint32_t i = 0; i < nd; i++) S(I.d)[i] = ~t1[i];
                wmask(S(I.d), wd);
                break;
            }
            case NEG: {
                uint32_t wd = W(I.d), nd = nwords(wd);
                t1.assign(nd, 0);
                wmov(t1.data(), wd, S(I.a), W(I.a));
                wneg(t1.data(), nd);
                std::copy(t1.begin(), t1.end(), S(I.d));
                wmask(S(I.d), wd);
                break;
            }
            case LNOT: setv(S(I.d), W(I.d), wiszero(S(I.a), W(I.a)) ? 1 : 0); break;
            case RAND: setv(S(I.d), W(I.d), wall_ones(S(I.a), W(I.a)) ? 1 : 0); break;
            case ROR: setv(S(I.d), W(I.d), wiszero(S(I.a), W(I.a)) ? 0 : 1); break;
            case RXOR: setv(S(I.d), W(I.d), popcnt(S(I.a), W(I.a)) & 1); break;
            case RNAND: setv(S(I.d), W(I.d), wall_ones(S(I.a), W(I.a)) ? 0 : 1); break;
            case RNOR: setv(S(I.d), W(I.d), wiszero(S(I.a), W(I.a)) ? 1 : 0); break;
            case RXNOR: setv(S(I.d), W(I.d), 1 - (popcnt(S(I.a), W(I.a)) & 1)); break;
            case POPC: {
                uint32_t nd = nwords(W(I.d));
                for (uint32_t i = 0; i < nd; i++) S(I.d)[i] = 0;
                *S(I.d) = popcnt(S(I.a), W(I.a));
                wmask(S(I.d), W(I.d));
                break;
            }
            case ONEHOT: setv(S(I.d), W(I.d), popcnt(S(I.a), W(I.a)) == 1); break;
            case ONEHOT0: setv(S(I.d), W(I.d), popcnt(S(I.a), W(I.a)) <= 1); break;
            case CLOG2: {
                // $clog2(x): ceil(log2(x)), 0 for x <= 1
                uint32_t wa = W(I.a);
                uint64_t res;
                bool le1 = bitlen(S(I.a), wa) <= 1;
                if (le1) res = 0;
                else {
                    t1.assign(nwords(wa), 0);
                    wmov(t1.data(), wa, S(I.a), wa);
                    // x - 1
                    for (uint32_t i = 0; i < t1.size(); i++) { if (t1[i]--) break; }
                    res = bitlen(t1.data(), wa);
                }
                uint32_t nd = nwords(W(I.d));
                for (uint32_t i = 0; i < nd; i++) S(I.d)[i] = 0;
                *S(I.d) = res;
                wmask(S(I.d), W(I.d));
                break;
            }
            case ADD: case SUB: case MUL: case AND: case OR: case XOR: case XNOR: {
                uint32_t wd = W(I.d), nd = nwords(wd);
                if (nd == 1 && nwords(W(I.a)) == 1 && nwords(W(I.b)) == 1) {
                    uint64_t a = *S(I.a), b = *S(I.b), v = 0;
                    switch (I.op) {
                    case ADD: v = a + b; break;
                    case SUB: v = a - b; break;
                    case MUL: v = a * b; break;
                    case AND: v = a & b; break;
                    case OR: v = a | b; break;
                    case XOR: v = a ^ b; break;
                    default: v = ~(a ^ b); break;
                    }
                    *S(I.d) = v & m64(wd);
                    break;
                }
                t1.assign(nd, 0); t2.assign(nd, 0); t3.assign(nd, 0);
                wmov(t1.data(), wd, S(I.a), W(I.a));
                wmov(t2.data(), wd, S(I.b), W(I.b));
                if (I.op == ADD || I.op == SUB) {
                    if (I.op == SUB) wneg(t2.data(), nd);
                    unsigned __int128 c = 0;
                    for (uint32_t i = 0; i < nd; i++) {
                        unsigned __int128 s = (unsigned __int128)t1[i] + t2[i] + c;
                        t3[i] = (uint64_t)s; c = s >> 64;
                    }
                } else if (I.op == MUL) {
                    for (uint32_t i = 0; i < nd; i++) {
                        unsigned __int128 c = 0;
                        for (uint32_t j = 0; i + j < nd; j++) {
                            unsigned __int128 p = (unsigned __int128)t1[i] * t2[j] + t3[i + j] + c;
                            t3[i + j] = (uint64_t)p; c = p >> 64;
                        }
                    }
                } else {
                    for (uint32_t i = 0; i < nd; i++) {
                        uint64_t a = t1[i], b = t2[i];
                        t3[i] = I.op == AND ? (a & b) : I.op == OR ? (a | b) : I.op == XOR ? (a ^ b) : ~(a ^ b);
                    }
                }
                std::copy(t3.begin(), t3.end(), S(I.d));
                wmask(S(I.d), wd);
                break;
            }
            case EQ: setv(S(I.d), W(I.d), wcmp(S(I.a), W(I.a), S(I.b), W(I.b)) == 0); break;
            case NE: setv(S(I.d), W(I.d), wcmp(S(I.a), W(I.a), S(I.b), W(I.b)) != 0); break;
            case LTU: setv(S(I.d), W(I.d), wcmp(S(I.a), W(I.a), S(I.b), W(I.b)) < 0); break;
            case LEU: setv(S(I.d), W(I.d), wcmp(S(I.a), W(I.a), S(I.b), W(I.b)) <= 0); break;
            case GTU: setv(S(I.d), W(I.d), wcmp(S(I.a), W(I.a), S(I.b), W(I.b)) > 0); break;
            case GEU: setv(S(I.d), W(I.d), wcmp(S(I.a), W(I.a), S(I.b), W(I.b)) >= 0); break;
            case LTS: case LES: case GTS: case GES: {
                int c;
                if (W(I.a) <= 64 && W(I.b) <= 64) {
                    int64_t a = as_signed64(*S(I.a), W(I.a)), b = as_signed64(*S(I.b), W(I.b));
                    c = a < b ? -1 : a > b ? 1 : 0;
                } else c = wcmp_signed(S(I.a), W(I.a), S(I.b), W(I.b));
                setv(S(I.d), W(I.d), I.op == LTS ? c < 0 : I.op == LES ? c <= 0 : I.op == GTS ? c > 0 : c >= 0);
                break;
            }
            case SHL: {
                uint64_t s = shamt(S(I.b), W(I.b));
                uint32_t wd = W(I.d);
                if (wd <= 64 && W(I.a) <= 64) *S(I.d) = s >= 64 ? 0 : ((*S(I.a) << s) & m64(wd));
                else wshl(S(I.d), wd, S(I.a), W(I.a), s);
                break;
            }
            case SHR: {
                uint64_t s = shamt(S(I.b), W(I.b));
                uint32_t wd = W(I.d);
                if (wd <= 64 && W(I.a) <= 64) *S(I.d) = s >= 64 ? 0 : ((*S(I.a) >> s) & m64(wd));
                else if (s >= W(I.a)) { for (uint32_t i = 0; i < nwords(wd); i++) S(I.d)[i] = 0; }
                else wextract(S(I.d), wd, S(I.a), W(I.a), s);
                break;
            }
            case ASHR: {
                uint64_t s = shamt(S(I.b), W(I.b));
                uint32_t wd = W(I.d), wa = W(I.a);
                if (wd <= 64 && wa <= 64) {
                    int64_t a = as_signed64(*S(I.a), wa);
                    *S(I.d) = (uint64_t)(a >> (s > 63 ? 63 : s)) & m64(wd);
                } else {
                    uint32_t wx = std::max(wa, wd);
                    t1.assign(nwords(wx) + 1, 0);
                    wsext(t1.data(), wx, S(I.a), wa);
                    bool neg = wa && wbit(S(I.a), wa, wa - 1);
                    uint32_t nd = nwords(wd);
                    for (uint32_t i = 0; i < nd; i++) S(I.d)[i] = 0;
                    for (uint32_t i = 0; i < wd; i++) {
                        uint64_t src = (uint64_t)i + (s > wx ? wx : s);
                        bool bit = src < wx ? wbit(t1.data(), wx, src) : neg;
                        if (bit) S(I.d)[i / 64] |= 1ULL << (i % 64);
                    }
                }
                break;
            }
            case DIVU: case MODU: {
                if (W(I.a) > 64 || W(I.b) > 64 || W(I.d) > 64) throw Unsup();
                uint64_t a = *S(I.a), b = *S(I.b);
                if (b == 0) throw Unsup();
                *S(I.d) = (I.op == DIVU ? a / b : a % b) & m64(W(I.d));
                break;
            }
            case DIVS: case MODS: {
                if (W(I.a) > 64 || W(I.b) > 64 || W(I.d) > 64) throw Unsup();
                __int128 a = as_signed64(*S(I.a), W(I.a)), b = as_signed64(*S(I.b), W(I.b));
                if (b == 0) throw Unsup();
                __int128 aa = a < 0 ? -a : a, bb = b < 0 ? -b : b, r;
                if (I.op == DIVS) { __int128 q = aa / bb; r = ((a >= 0) == (b >= 0)) ? q : -q; }
                else { __int128 m = aa % bb; r = a >= 0 ? m : -m; }
                *S(I.d) = (uint64_t)r & m64(W(I.d));
                break;
            }
            case POW: {
                if (W(I.a) > 64 || W(I.d) > 64) throw Unsup();
                uint64_t base = *S(I.a), res = 1;
                const uint64_t* e = S(I.b);
                uint64_t nb = bitlen(e, W(I.b));
                for (uint64_t i = nb; i-- > 0;) {
                    res *= res;
                    if (wbit(e, W(I.b), i)) res *= base;
                }
                *S(I.d) = res & m64(W(I.d));
                break;
            }
            case LEQV: setv(S(I.d), W(I.d), (!wiszero(S(I.a), W(I.a))) == (!wiszero(S(I.b), W(I.b)))); break;
            case SLICE: case SLICEI: {
                int64_t off = I.op == SLICEI ? (int64_t)I.c : (int64_t)*S(I.b);
                if (off < 0) throw Unsup();
                uint32_t wd = W(I.d), wa = W(I.a);
                if (wd <= 64 && wa <= 64) *S(I.d) = off >= 64 ? 0 : ((*S(I.a) >> off) & m64(wd));
                else if ((uint64_t)off >= wa) { for (uint32_t i = 0; i < nwords(wd); i++) S(I.d)[i] = 0; }
                else wextract(S(I.d), wd, S(I.a), wa, (uint64_t)off);
                break;
            }
            case ZERO: { uint32_t nd = nwords(W(I.d)); for (uint32_t i = 0; i < nd; i++) S(I.d)[i] = 0; break; }
            case INS: wdeposit_or(S(I.d), W(I.d), S(I.a), W(I.a), (uint64_t)I.c); break;
            case REPL: {
                uint32_t nd = nwords(W(I.d)), wa = W(I.a);
                for (uint32_t i = 0; i < nd; i++) S(I.d)[i] = 0;
                for (int32_t i = 0; i < I.c; i++) wdeposit_or(S(I.d), W(I.d), S(I.a), wa, (uint64_t)wa * i);
                break;
            }
            case AFF: {
                uint64_t a = idx64(I.a);
                if (a >= (1ULL << 62)) throw Unsup();
                __int128 r = (__int128)a * P.aff[I.c].first + P.aff[I.c].second;
                if (r > INT64_MAX || r < INT64_MIN) throw Unsup();
                *S(I.d) = (uint64_t)(int64_t)r;
                break;
            }
            case IADD: {
                __int128 r = (__int128)(int64_t)*S(I.a) + (int64_t)*S(I.b);
                if (r > INT64_MAX || r < INT64_MIN) throw Unsup();
                *S(I.d) = (uint64_t)(int64_t)r;
                break;
            }
            case LOAD: case LOADE: {
                int sid = I.op == LOAD ? P.sids[I.c] : elem_sid(P.sids[I.c], idx64(I.a));
                uint32_t vw;
                const uint64_t* v = G(sid, vw);
                // masked to the read's width (G(key, w) in compile.py)
                uint32_t wd = W(I.d);
                wmov(S(I.d), wd, v, vw);
                break;
            }
            case STORE: {
                const Store& D = P.stores[I.c];
                uint32_t w = D.w, nw = nwords(w);
                t1.assign(nw, 0);
                // value masked to the store width
                wmov(t1.data(), w, S(I.a), W(I.a));
                if (D.kind == 2) {
                    uint64_t* dst = S(D.local);
                    uint32_t lw = W(D.local);
                    if (I.b < 0) { wmov(dst, lw, t1.data(), w); break; }
                    int64_t o = (int64_t)*S(I.b);
                    if (o < 0 || (uint64_t)o + w > D.rootw) throw Unsup();
                    t2.assign(nwords(lw), 0);
                    std::copy(dst, dst + nwords(lw), t2.begin());
                    for (uint32_t i = 0; i < w; i++) {            // clear the field, then or in
                        uint64_t p = (uint64_t)o + i;
                        if (p < lw) t2[p / 64] &= ~(1ULL << (p % 64));
                    }
                    wdeposit_or(t2.data(), lw, t1.data(), w, (uint64_t)o);
                    std::copy(t2.begin(), t2.end(), dst);
                    break;
                }
                int sid = D.kind == 0 ? D.sid : elem_sid(D.sid, idx64(I.d));
                if (I.b < 0) { put(D.nb, sid, t1.data(), w); break; }
                int64_t o = (int64_t)*S(I.b);
                if (o < 0 || (uint64_t)o + w > D.rootw) throw Unsup();
                uint32_t rw = D.rootw, nr = nwords(rw);
                t2.assign(nr, 0);
                if (D.nb && n_stamp[sid] == run_id) {
                    Ent& e = N[n_pos[sid]];
                    const uint64_t* bv = buf.data() + e.off;
                    t3.assign(bv, bv + nwords(e.w));
                    wmov(t2.data(), rw, t3.data(), e.w);
                } else {
                    uint32_t vw;
                    const uint64_t* bv = G(sid, vw);
                    t3.assign(bv, bv + nwords(vw));
                    wmov(t2.data(), rw, t3.data(), vw);
                }
                for (uint32_t i = 0; i < w; i++) {
                    uint64_t p = (uint64_t)o + i;
                    t2[p / 64] &= ~(1ULL << (p % 64));
                }
                wdeposit_or(t2.data(), rw, t1.data(), w, (uint64_t)o);
                put(D.nb, sid, t2.data(), rw);
                break;
            }
            case JMP: pc = (size_t)I.c; break;
            case JZ: if (wiszero(S(I.a), W(I.a))) pc = (size_t)I.c; break;
            case JNZ: if (!wiszero(S(I.a), W(I.a))) pc = (size_t)I.c; break;
            case FIN: fin = true; break;
            case LOOPG: { uint64_t& g = *S(I.d); g += 1; if (g > (uint64_t)I.c) throw Unsup(); break; }
            case RAISE: throw Unsup();
            case INEXACT: {
                // a write the reference evaluator cannot compute either (Run marks the key inexact)
                int sid = I.a < 0 ? P.sids[I.c] : elem_sid(P.sids[I.c], idx64(I.a));
                if (std::find(inexact.begin(), inexact.end(), sid) == inexact.end()) inexact.push_back(sid);
                break;
            }
            default: throw Unsup();
            }
        }
    } catch (Unsup&) {
        return false;
    }
    // values: L in order (N's value where N also wrote), then N-only keys (run_compiled)
    r = RunRes();
    r.finished = fin;
    r.inexact = !inexact.empty();
    r.inexact_keys = inexact;
    auto mk = [&](const Ent& e) {
        Val v;
        v.alloc(e.w, false);
        std::copy(buf.begin() + e.off, buf.begin() + e.off + nwords(e.w), v.v());
        return v;
    };
    r.values.reserve(L.size() + N.size());
    for (const Ent& e : L) {
        if (n_stamp[e.sid] == run_id) r.values.emplace_back(e.sid, mk(N[n_pos[e.sid]]));
        else r.values.emplace_back(e.sid, mk(e));
    }
    for (const Ent& e : N)
        if (l_stamp[e.sid] != run_id) r.values.emplace_back(e.sid, mk(e));
    r.final_keys.reserve(r.values.size());
    for (auto& kv : r.values) r.final_keys.push_back(kv.first);
    return true;
}

void Engine::exec(int uid, int kread, StateMap* over, RunRes& r) {
    if (!units[uid].asked) { units[uid].asked = true; cb.lower(uid); }
    if (units[uid].prog && vm(uid, kread, over, r)) return;
    r = RunRes();
    cb.exec(uid, kread, r);
}

void Engine::rec_elems(int uid, int k, std::vector<int>& out) {
    out.clear();
    RunRes r;
    if (!units[uid].asked) { units[uid].asked = true; cb.lower(uid); }
    if (units[uid].prog && vm(uid, k, nullptr, r)) {
        for (int s : r.final_keys) if (sigs[s].elem) out.push_back(s);
        return;
    }
    cb.exec_rec_elems(uid, k, out);
}

StateMap& Engine::st(int k) {
    if (ch.empty()) { ch_base = k; ch.emplace_back(); return ch[0]; }
    if (k < ch_base) {
        int add = ch_base - k;
        ch.insert(ch.begin(), (size_t)add, StateMap());
        ch_base = k;
    }
    int i = k - ch_base;
    if (i >= (int)ch.size()) ch.resize((size_t)i + 1);
    return ch[(size_t)i];
}

// ---- replay: chipctx.dyn.Engine.replay, statement for statement ------------------------------
ReplayResult Engine::replay(const std::vector<std::tuple<int, int, Val>>& forced, int k_end, const std::vector<int>& always_in,
                            bool has_k_start, int k_start, long max_runs, const std::vector<int>& stop_keys,
                            bool has_monitor, int monitor_every) {
    ReplayResult R;
    ch.clear();
    ch_base = 0;
    std::unordered_set<uint64_t> fk;
    int k0 = has_k_start ? k_start : 0;
    bool any = has_k_start;
    for (auto& f : forced) {
        int sid = std::get<0>(f), k = std::get<1>(f);
        if (!any || k < k0) k0 = k;
        any = true;
    }
    {
        int lo = k0;
        for (auto& f : forced) lo = std::min(lo, std::get<1>(f));
        int hi = std::max(k_end + 2, k0 + 1);
        for (auto& f : forced) hi = std::max(hi, std::get<1>(f) + 1);
        ch.reserve((size_t)(hi - lo + 2));
        st(lo);
        st(hi);
    }
    for (auto& f : forced) {
        int sid = std::get<0>(f), k = std::get<1>(f);
        st(k).set(sid, std::get<2>(f));
        fk.insert(mkey(sid, k));
    }
    auto forced_at = [&](int sid, int k) { return !fk.empty() && fk.count(mkey(sid, k)); };
    std::vector<int> always_comb, always_seq;
    {
        std::unordered_set<int> seen;
        for (int u : always_in) {
            if (units[u].rec || !seen.insert(u).second) continue;
            (units[u].seq ? always_seq : always_comb).push_back(u);
        }
    }
    std::unordered_set<int> always_comb_set(always_comb.begin(), always_comb.end());
    std::unordered_set<int> stop(stop_keys.begin(), stop_keys.end());
    std::vector<int> latch_rerun;
    long runs = 0;
    bool lost = false;
    int lost_k = 0;
    std::string lost_what;
    int k = k0 - 1;
    RunRes r, r0;
    std::vector<int> rec_words;
    std::vector<char> queued(units.size(), 0);

    auto trusted = [&](int uid, const RunRes& rr) {
        if (rr.fallback) return units[uid].sink;
        for (int s : rr.inexact_keys) if (sigs[s].relevant) return false;
        return true;
    };
    auto contains = [](const std::vector<int>& v, int x) { return std::find(v.begin(), v.end(), x) != v.end(); };

    for (k = k0; k <= k_end; k++) {
        StateMap& chk = st(k);
        // combinational fixpoint inside state k
        std::deque<int> work(always_comb.begin(), always_comb.end());
        for (int u : latch_rerun) if (!always_comb_set.count(u)) work.push_back(u);
        latch_rerun.clear();
        for (int key : chk.keys()) {
            std::vector<int> rd = sigs[key].rd_comb;
            for (int u : rd) work.push_back(u);
        }
        std::fill(queued.begin(), queued.end(), 0);
        for (int u : work) queued[u] = 1;
        while (!work.empty() && runs < max_runs) {
            int uid = work.front(); work.pop_front(); queued[uid] = 0;
            exec(uid, k, &st(k), r); runs++;
            if (r.finished && !R.has_finished) { R.has_finished = true; R.finished_at = k; }
            if (r.fallback || r.inexact) {
                if (!trusted(uid, r)) { lost = true; lost_k = k; lost_what = "cannot re-execute " + units[uid].name; break; }
                R.sink_fallback++;
                if (r.fallback) continue;
            }
            for (auto& kv : r.values) {
                int key = kv.first;
                const Val& nv = kv.second;
                if (forced_at(key, k) || sigs[key].automatic || contains(r.inexact_keys, key)) continue;
                StateMap& S = st(k);
                Val* prev = S.find(key);
                bool requeue = false;
                if (differs(key, k, nv)) {
                    if (!prev || !ident(*prev, nv)) { S.set(key, nv); requeue = true; }
                } else if (prev) {
                    S.erase(key); requeue = true;
                }
                if (requeue) {
                    std::vector<int> rd = sigs[key].rd_comb;
                    for (int u2 : rd)
                        if (!queued[u2]) { work.push_back(u2); queued[u2] = 1; }
                }
            }
        }
        if (lost) { R.has_horizon = true; R.horizon_k = lost_k; R.horizon_what = lost_what; break; }
        {
            StateMap& S = st(k);
            int hz = -1;
            for (auto& e : S.ents) if (e.first >= 0 && sigs[e.first].hz) { hz = e.first; break; }
            if (hz >= 0) { R.has_horizon = true; R.horizon_k = k; R.horizon_what = sigs[hz].name; break; }
        }
        if (R.has_finished && R.finished_at <= k + 1) break;
        if (has_monitor) {
            int every = monitor_every > 0 ? monitor_every : 64;
            int mod = ((k % every) + every) % every;          // Python's %
            if ((mod == 0 || k == k_end) && cb.monitor(k)) { R.has_stopped = true; R.stopped_at = k; break; }
        }
        if (k == k_end || runs >= max_runs) break;
        if (!stop.empty()) {
            bool hit = false;
            for (int key : st(k).keys()) if (stop.count(key)) { hit = true; break; }
            if (hit) { R.stopped_by_key = true; R.stopped_key_k = k; break; }
        }
        // clock edge k -> k+1: clocked units that read or hold a changed value
        std::vector<int> cand(always_seq.begin(), always_seq.end());
        std::unordered_set<int> cand_set(cand.begin(), cand.end());
        std::unordered_map<int, std::vector<int>> mine_of;
        for (int key : st(k).keys()) {
            std::vector<int> rs = sigs[key].rd_seq;
            for (int u : rs) if (cand_set.insert(u).second) cand.push_back(u);
            std::vector<int> ws = sigs[key].wunits;
            for (int u : ws) {
                mine_of[u].push_back(key);
                if ((units[u].seq || units[u].latch) && !units[u].rec && cand_set.insert(u).second) cand.push_back(u);
            }
        }
        // variables written slice-by-slice by several clocked processes
        std::vector<std::pair<int, std::vector<Val>>> multi;
        std::unordered_map<int, size_t> multi_idx;
        size_t ncand = cand.size();
        for (size_t ci = 0; ci < ncand; ci++) {
            int uid = cand[ci];
            if (!units[uid].seq) continue;
            std::vector<int> wr = units[uid].wr;
            for (int key : wr) {
                const Sig& s = sigs[key];
                if (s.writers.size() > 1 && !s.elem && !s.unpacked && !s.automatic) {
                    bool all_seq = true;
                    for (int w : s.writers) if (!units[w].seq) { all_seq = false; break; }
                    if (!all_seq) continue;
                    for (int w : s.writers) if (!units[w].rec && cand_set.insert(w).second) cand.push_back(w);
                    if (!multi_idx.count(key)) { multi_idx[key] = multi.size(); multi.emplace_back(key, std::vector<Val>()); }
                }
            }
        }
        // two phases: a value WRITTEN at this edge wins over a HOLD by another process
        struct Held { Val v; bool from_ch; };
        std::vector<int> held_order, written_order;
        std::unordered_map<int, Held> held;
        std::unordered_map<int, Val> written;
        std::unordered_set<int> rec_written;
        std::sort(cand.begin(), cand.end(), [&](int a, int b) { return units[a].rank < units[b].rank; });
        auto hold = [&](int key, const Val& v, bool from_ch) {
            if (held.count(key)) return;
            held.emplace(key, Held{v, from_ch});
            held_order.push_back(key);
        };
        for (int uid : cand) {
            auto mit = mine_of.find(uid);
            static const std::vector<int> none;
            const std::vector<int>& mine = mit == mine_of.end() ? none : mit->second;
            if (!units[uid].seq) {                         // latch: hold, re-evaluate in state k+1
                for (int key : mine) { Val* v = st(k).find(key); hold(key, v ? *v : Val::nil_val(), true); }
                latch_rerun.push_back(uid);
                continue;
            }
            if (!ticks(uid, k + 1)) {
                for (int key : mine) { Val* v = st(k).find(key); hold(key, v ? *v : Val::nil_val(), true); }
                continue;
            }
            exec(uid, k, &st(k), r); runs++;
            if (r.finished && (!R.has_finished || k + 1 < R.finished_at)) { R.has_finished = true; R.finished_at = k + 1; }
            if (r.fallback || r.inexact) {
                bool tr = trusted(uid, r);
                if (!tr) { lost = true; lost_k = k + 1; lost_what = "cannot re-execute " + units[uid].name; }
                if (r.fallback || !tr) continue;
            }
            std::vector<int> keys;
            std::unordered_set<int> kset;
            auto addk = [&](int x) { if (kset.insert(x).second) keys.push_back(x); };
            for (auto& kv : r.values) addk(kv.first);
            for (int x : mine) addk(x);
            {
                std::vector<int> wr = units[uid].wr;
                for (int x : wr) if (!sigs[x].unpacked && sigs[x].writers.size() == 1) addk(x);
            }
            rec_elems(uid, k, rec_words);
            for (int x : rec_words) { rec_written.insert(x); addk(x); }
            std::unordered_set<int> final_set(r.final_keys.begin(), r.final_keys.end());
            std::unordered_map<int, const Val*> vals;
            for (auto& kv : r.values) vals[kv.first] = &kv.second;
            for (int key : keys) {
                if (sigs[key].automatic || contains(r.inexact_keys, key)) continue;
                auto mi = multi_idx.find(key);
                auto vi = vals.find(key);
                const Val* rv = (vi != vals.end() && !vi->second->nil) ? vi->second : nullptr;
                if (mi != multi_idx.end()) {
                    if (final_set.count(key) && rv) multi[mi->second].second.push_back(*rv);
                    continue;
                }
                if (final_set.count(key)) {
                    if (rv) {
                        if (!written.count(key)) written_order.push_back(key);
                        written[key] = *rv;
                    }
                    continue;
                }
                Val nv;
                bool have = false, from_ch = false;
                Val* cv = st(k).find(key);
                if (cv && !cv->nil) { nv = *cv; have = true; from_ch = true; }
                if (!have) have = value(key, k, nv);
                if (!have && sigs[key].elem) {
                    auto it = memo_init.find(key);
                    if (it == memo_init.end()) {
                        Val iv;
                        bool ok = cb.mem_initial(key, iv);
                        it = memo_init.emplace(key, std::make_pair(ok, iv)).first;
                    }
                    if (it->second.first) { nv = it->second.second; have = true; }
                    else {
                        Val ref;
                        if (value(key, k + 1, ref)) { nv = Val::zero(ref.w); have = true; }
                    }
                }
                if (have) hold(key, nv, from_ch);
            }
        }
        StateMap* nxt = &st(k + 1);
        auto apply = [&](int key, const Val& nv, bool is_written, bool from_ch) {
            nxt = &st(k + 1);
            if (forced_at(key, k + 1)) return;
            if (!is_written && written.count(key)) return;
            if (!is_written && sigs[key].elem && !rec_written.count(key) && from_ch && st(k).find(key)) {
                nxt->set(key, nv);
                return;
            }
            if (differs(key, k + 1, nv)) nxt->set(key, nv);
            else if (nxt->find(key)) nxt->erase(key);
        };
        for (int key : held_order) { Held& h = held[key]; apply(key, h.v, false, h.from_ch); }
        for (int key : written_order) apply(key, written[key], true, false);
        for (auto& m : multi) {
            int key = m.first;
            if (forced_at(key, k + 1)) continue;
            Val old;
            Val* cv = st(k).find(key);
            bool have = false;
            if (cv && !cv->nil) { old = *cv; have = true; }
            else have = value(key, k, old);
            bool bad = !have;
            for (auto& v : m.second) if (v.nil) bad = true;
            if (bad) {
                if (sigs[key].relevant && !lost) { lost = true; lost_k = k + 1; lost_what = "cannot combine the writers of " + sigs[key].name; }
                continue;
            }
            uint32_t w = old.w, n = nwords(w);
            std::vector<uint64_t> nvw(old.v(), old.v() + n);
            for (auto& v : m.second) {
                uint32_t vn = v.n();
                for (uint32_t i = 0; i < n; i++) nvw[i] ^= (i < vn ? v.v()[i] : 0) ^ old.v()[i];
                // bits of a writer's value beyond the variable's width are masked off below
            }
            Val nv;
            nv.alloc(w, false);
            std::copy(nvw.begin(), nvw.end(), nv.v());
            wmask(nv.v(), w);
            if (differs(key, k + 1, nv)) st(k + 1).set(key, nv);
        }
    }
    R.runs = runs;
    R.budget_hit = runs >= max_runs;
    R.replayed_through = (R.budget_hit || R.has_horizon) ? k - 1 : k;
    return R;
}

}  // namespace cc
