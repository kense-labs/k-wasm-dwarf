import std;
import wasm_dwarf from "..";

fn main() {
    // [0, 11, ".debug_line", 1, 2, 3]
    let ok_sec: u8[16] = [0, 11, 46, 100, 101, 98, 117, 103, 95, 108, 105, 110, 101, 1, 2, 3];
    let r = wasm_dwarf::read_debug(ok_sec[..]);
    assert(r.ok && r.name_len == 11 && r.payload_len == 3);

    let non_dbg: u8[6] = [0, 4, 110, 97, 109, 101];
    let bad = wasm_dwarf::read_debug(non_dbg[..]);
    assert(!bad.ok && bad.rc == 3);
    assert(wasm_dwarf::dwarf_diagnostic(bad.rc) == "custom section is not a DWARF .debug_* section");
    print("E2E OK");
}
