// A VCD recording with cycle semantics (native twin of chipctx/vcd.py; same answers, see tests).
//
// S(k) = settled values after rising clock edge k and before edge k+1; k = -1 is the initial state.
// raw(code, k): the last change strictly before the timestamp of edge k+1 (or at it, for "early"
// signals: testbench inputs that change exactly at an edge are seen by that edge).
#pragma once
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
#include "val.h"

namespace cc {

struct Wave {
    // declarations
    std::vector<std::string> codes;                       // code index -> VCD identifier code
    std::unordered_map<std::string, int> code_idx;        // VCD identifier code -> code index
    std::vector<uint32_t> width;                          // code index -> declared width
    std::vector<std::pair<std::string, std::string>> names;   // (full name, code), first declaration wins
    // changes per code index
    std::vector<std::vector<uint64_t>> times;
    std::vector<std::vector<uint64_t>> slot;              // per change: (pool offset << 2) | four | (raw == "1") << 1
    std::vector<std::vector<uint64_t>> pool;              // per code: value words of every change
    // timeline
    std::vector<uint64_t> edges;

    explicit Wave(const std::string& path);

    int index(const std::string& code) const {
        auto it = code_idx.find(code);
        return it == code_idx.end() ? -1 : it->second;
    }
    int ncycles() const { return (int)edges.size(); }

    // index of the change visible in state k (-1: before any change), see raw() in vcd.py
    long change_at(int ci, int k, bool early) const;
    // index of the change at edge k's own timestamp (at_edge in vcd.py); -2: no such edge
    long change_at_edge(int ci, int k) const;
    // decode change i of code ci; i < 0: all x
    void decode(int ci, long i, Val& out) const;
    std::string to_string(int ci, long i) const;
    std::vector<uint64_t> rising(int ci) const;

  private:
    void add_change(int ci, uint64_t t, const char* s, size_t len, bool vector_line);
};

}  // namespace cc
