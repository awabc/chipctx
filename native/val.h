// Values of known width, 2-state or 4-state, any width.
#pragma once
#include <cstdint>
#include <cstring>
#include <string>
#include <vector>

namespace cc {

inline uint32_t nwords(uint32_t w) { return w > 64 ? (w + 63) / 64 : 1; }
inline uint64_t topmask(uint32_t w) {
    uint32_t r = w % 64;
    return r ? ((1ULL << r) - 1) : ~0ULL;
}

// A value as replay sees it: width, value bits, and (4-state only) the positions of x and z digits.
// Mirrors chipctx.dyn.Engine._bits: (w, v, x, z) with v = 0 where a digit is x or z.
// `nil` stands for Python's None in a run's values (never produced by native code).
struct Val {
    uint32_t w = 0;
    bool four = false;
    bool nil = false;
    uint64_t in[2] = {0, 0};
    std::vector<uint64_t> ex;   // payload when it does not fit `in`: v[n], then x[n], z[n] (four)

    uint32_t n() const { return nwords(w); }
    uint32_t payload() const { return n() * (four ? 3 : 1); }
    void alloc(uint32_t width, bool fourstate) {
        w = width; four = fourstate; nil = false;
        in[0] = in[1] = 0;
        uint32_t p = payload();
        if (p > 2) ex.assign(p, 0); else ex.clear();
    }
    uint64_t* data() { return ex.empty() ? in : ex.data(); }
    const uint64_t* data() const { return ex.empty() ? in : ex.data(); }
    uint64_t* v() { return data(); }
    const uint64_t* v() const { return data(); }
    uint64_t* x() { return data() + n(); }
    const uint64_t* x() const { return data() + n(); }
    uint64_t* z() { return data() + 2 * n(); }
    const uint64_t* z() const { return data() + 2 * n(); }

    bool has_xz() const {
        if (!four) return false;
        for (uint32_t i = 0; i < 2 * n(); i++)
            if (x()[i]) return true;
        return false;
    }
    static Val nil_val() { Val r; r.nil = true; return r; }
    static Val zero(uint32_t w) { Val r; r.alloc(w ? w : 1, false); return r; }
};

// Engine.same(a, b) without a mask: both 2-state (no x/z bits) and equal value bits; width ignored.
inline bool same(const Val& a, const Val& b) {
    if (a.nil || b.nil) return false;
    if (a.has_xz() || b.has_xz()) return false;
    uint32_t na = a.n(), nb = b.n(), m = na > nb ? na : nb;
    for (uint32_t i = 0; i < m; i++) {
        uint64_t x = i < na ? a.v()[i] : 0, y = i < nb ? b.v()[i] : 0;
        if (x != y) return false;
    }
    return true;
}

// str(a) == str(b) in the Python replay (decides whether a re-written value re-triggers readers):
// identical width and digits.
inline bool ident(const Val& a, const Val& b) {
    if (a.nil || b.nil) return a.nil == b.nil;
    if (a.w != b.w) return false;
    uint32_t n = a.n();
    for (uint32_t i = 0; i < n; i++)
        if (a.v()[i] != b.v()[i]) return false;
    bool ax = a.has_xz(), bx = b.has_xz();
    if (ax != bx) return false;
    if (!ax) return true;
    for (uint32_t i = 0; i < 2 * n; i++)
        if (a.x()[i] != b.x()[i]) return false;
    return true;
}

}  // namespace cc
