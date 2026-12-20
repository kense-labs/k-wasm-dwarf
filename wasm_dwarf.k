namespace wasm_dwarf;

import std;
import .internal.wasm_dwarf_core;

struct DebugSection {
    ok:          bool = false,
    rc:          i64  = 0,
    name_len:    i64  = 0,
    payload_len: i64  = 0,
}

fn dwarf_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "not a WASM custom section (id != 0)"; }
    if rc == 2 { return "truncated custom section name"; }
    return "custom section is not a DWARF .debug_* section";
}

// format: [0=custom_id, name_len, name_bytes..., payload_bytes...]
fn read_debug(sec: const u8[:]) -> DebugSection {
    if sec.len < 2 || sec[0] != 0 {
        return DebugSection { ok: false, rc: 1, .. };
    }
    let name_len: i64 = sec[1];
    if name_len <= 0 || 2 + name_len > sec.len {
        return DebugSection { ok: false, rc: 2, .. };
    }
    if !wasm_dwarf_core::is_debug_prefix(sec[2..2 + name_len]) {
        return DebugSection { ok: false, rc: 3, .. };
    }
    return DebugSection { ok: true, rc: 0, name_len: name_len, payload_len: sec.len - 2 - name_len };
}
