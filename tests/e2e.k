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
    let non_cust: u8[2] = [1, 0];
    let e1 = wasm_dwarf::read_debug(non_cust[..]);
    assert(!e1.ok && e1.rc == 1);
    let trunc_n: u8[3] = [0, 10, 65];
    let e2 = wasm_dwarf::read_debug(trunc_n[..]);
    assert(!e2.ok && e2.rc == 2);
    print("E2E OK");
}
