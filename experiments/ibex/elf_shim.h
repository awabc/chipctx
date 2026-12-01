// Force-included into simple_system's C++ testbench (not RTL). Ibex's 2020-era
// verilator_memutil.cc calls elf_getdata_rawchunk(), which exists only in elfutils'
// libelf; Homebrew ships libelf 0.8.13 on macOS, which lacks it. This returns the raw
// file bytes [off, off+size) via elf_rawfile(), which is all the loader needs (it
// memcpy()s d_buf/d_size straight away).
#pragma once
#include <libelf.h>
#include <string.h>
static inline Elf_Data *elf_getdata_rawchunk(Elf *e, off_t off, size_t size, Elf_Type type) {
  size_t n = 0;
  char *base = elf_rawfile(e, &n);
  if (!base || off < 0 || (size_t)off + size > n) return NULL;
  static Elf_Data d;
  memset(&d, 0, sizeof d);
  d.d_buf = base + off;
  d.d_size = size;
  d.d_type = type;
  return &d;
}
