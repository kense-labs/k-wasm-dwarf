namespace wasm_dwarf_core;

import std;

inline fn is_debug_prefix(s: const u8[:]) -> bool {
    return s.len >= 7 && s[0..7] == ".debug_";
}
