#include "wave.h"
#include <algorithm>
#include <cstdio>
#include <limits>
#include <stdexcept>

namespace cc {

static void split_ws(const char* p, const char* e, std::vector<std::string>& out) {
    out.clear();
    while (p < e) {
        while (p < e && (*p == ' ' || *p == '\t' || *p == '\r')) p++;
        const char* s = p;
        while (p < e && !(*p == ' ' || *p == '\t' || *p == '\r')) p++;
        if (p > s) out.emplace_back(s, p - s);
    }
}

Wave::Wave(const std::string& path) {
    FILE* f = std::fopen(path.c_str(), "rb");
    if (!f) throw std::runtime_error("cannot open " + path);
    std::fseek(f, 0, SEEK_END);
    long size = std::ftell(f);
    std::fseek(f, 0, SEEK_SET);
    std::string buf;
    buf.resize(size > 0 ? (size_t)size : 0);
    if (size > 0 && std::fread(&buf[0], 1, (size_t)size, f) != (size_t)size) {
        std::fclose(f);
        throw std::runtime_error("cannot read " + path);
    }
    std::fclose(f);

    const char* p = buf.data();
    const char* end = p + buf.size();
    std::vector<std::string> scope, tok;
    std::unordered_map<std::string, bool> seen_name;
    // header: up to $enddefinitions
    while (p < end) {
        const char* nl = (const char*)memchr(p, '\n', end - p);
        const char* le = nl ? nl : end;
        const char* next = nl ? nl + 1 : end;
        if (le - p >= 15 && std::string(p, 15) == "$enddefinitions") { p = next; break; }
        split_ws(p, le, tok);
        if (!tok.empty()) {
            if (tok[0] == "$scope" && tok.size() > 2) {
                scope.push_back(tok[2]);
            } else if (tok[0] == "$upscope") {
                if (!scope.empty()) scope.pop_back();
            } else if (tok[0] == "$var" && tok.size() > 4) {
                uint32_t w = (uint32_t)std::stoul(tok[2]);
                const std::string& code = tok[3];
                std::string full;
                size_t s0 = (!scope.empty() && scope[0] == "TOP") ? 1 : 0;
                for (size_t i = s0; i < scope.size(); i++) { full += scope[i]; full += '.'; }
                full += tok[4];
                int ci = index(code);
                if (ci < 0) {
                    ci = (int)codes.size();
                    codes.push_back(code);
                    code_idx[code] = ci;
                    width.push_back(w);
                    times.emplace_back();
                    slot.emplace_back();
                    pool.emplace_back();
                } else {
                    width[ci] = w;
                }
                if (!seen_name.count(full)) {
                    seen_name[full] = true;
                    names.emplace_back(full, code);
                }
            }
        }
        p = next;
    }
    // body: value changes
    uint64_t t = 0;
    while (p < end) {
        const char* nl = (const char*)memchr(p, '\n', end - p);
        const char* le = nl ? nl : end;
        const char* next = nl ? nl + 1 : end;
        char c = p < le ? *p : 0;
        if (c == '#') {
            t = std::strtoull(std::string(p + 1, le).c_str(), nullptr, 10);
        } else if (p < le && c != '$') {
            if (c == 'b' || c == 'B' || c == 'r' || c == 'R') {
                split_ws(p + 1, le, tok);
                if (tok.size() == 2) {
                    int ci = index(tok[1]);
                    if (ci >= 0) add_change(ci, t, tok[0].data(), tok[0].size(), true);
                }
            } else {
                int ci = index(std::string(p + 1, le));
                if (ci >= 0) add_change(ci, t, p, 1, false);
            }
        }
        p = next;
    }
}

void Wave::add_change(int ci, uint64_t t, const char* s, size_t len, bool) {
    uint32_t w = width[ci] ? width[ci] : 1;
    uint32_t n = nwords(w);
    bool one = (len == 1 && s[0] == '1');
    // lower-case digits, left-extended (x/z extend, else 0), last w digits (vcd.py raw())
    auto digit = [&](long pos) -> char {        // pos: 0 = least significant
        long L = (long)len;
        char ch;
        if (pos < L) ch = s[L - 1 - pos];
        else {
            char f = (char)std::tolower((unsigned char)s[0]);
            ch = (f == 'x' || f == 'z') ? f : '0';
        }
        return (char)std::tolower((unsigned char)ch);
    };
    bool four = false;
    for (uint32_t i = 0; i < w; i++) {
        char ch = digit(i);
        if (ch != '0' && ch != '1') { four = true; break; }
    }
    std::vector<uint64_t>& P = pool[ci];
    uint64_t off = P.size();
    P.resize(off + (four ? 3 : 1) * n, 0);
    for (uint32_t i = 0; i < w; i++) {
        char ch = digit(i);
        uint64_t bit = 1ULL << (i % 64);
        uint32_t wi = i / 64;
        if (ch == '1') P[off + wi] |= bit;
        else if (ch == 'z') P[off + 2 * n + wi] |= bit;
        else if (ch != '0') P[off + n + wi] |= bit;     // x (and any other non-binary digit)
    }
    times[ci].push_back(t);
    slot[ci].push_back((off << 2) | (four ? 1 : 0) | (one ? 2 : 0));
}

long Wave::change_at(int ci, int k, bool early) const {
    if (k < -1) return -1;
    const std::vector<uint64_t>& ts = times[ci];
    size_t pos;
    if (k + 1 < ncycles()) {
        uint64_t tlim = edges[k + 1];
        pos = early ? (size_t)(std::upper_bound(ts.begin(), ts.end(), tlim) - ts.begin())
                    : (size_t)(std::lower_bound(ts.begin(), ts.end(), tlim) - ts.begin());
    } else {
        pos = ts.size();
    }
    return (long)pos - 1;
}

long Wave::change_at_edge(int ci, int k) const {
    if (k < 0 || k >= ncycles()) return -2;
    const std::vector<uint64_t>& ts = times[ci];
    size_t pos = (size_t)(std::upper_bound(ts.begin(), ts.end(), edges[k]) - ts.begin());
    return (long)pos - 1;
}

void Wave::decode(int ci, long i, Val& out) const {
    uint32_t w = width[ci] ? width[ci] : 1;
    if (i < 0) {                                  // before any change: all x
        out.alloc(w, true);
        uint32_t n = out.n();
        for (uint32_t j = 0; j < n; j++) out.x()[j] = (j == n - 1) ? topmask(w) : ~0ULL;
        return;
    }
    uint64_t s = slot[ci][(size_t)i];
    bool four = s & 1;
    out.alloc(w, four);
    const uint64_t* src = pool[ci].data() + (s >> 2);
    std::memcpy(out.data(), src, sizeof(uint64_t) * out.payload());
}

std::string Wave::to_string(int ci, long i) const {
    Val v;
    decode(ci, i, v);
    std::string r(v.w, '0');
    for (uint32_t b = 0; b < v.w; b++) {
        uint64_t bit = 1ULL << (b % 64);
        uint32_t wi = b / 64;
        char ch = '0';
        if (v.four && (v.x()[wi] & bit)) ch = 'x';
        else if (v.four && (v.z()[wi] & bit)) ch = 'z';
        else if (v.v()[wi] & bit) ch = '1';
        r[v.w - 1 - b] = ch;
    }
    return r;
}

std::vector<uint64_t> Wave::rising(int ci) const {
    std::vector<uint64_t> out;
    const std::vector<uint64_t>& ts = times[ci];
    const std::vector<uint64_t>& sl = slot[ci];
    bool prev_one = false;
    for (size_t i = 0; i < ts.size(); i++) {
        bool one = sl[i] & 2;
        if (one && !prev_one) out.push_back(ts[i]);
        prev_one = one;
    }
    return out;
}

}  // namespace cc
