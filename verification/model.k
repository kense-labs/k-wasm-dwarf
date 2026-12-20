import std;
import wasm_dwarf from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let nlens: u8[4] = [0, 7, 11, 20];
    for sid in 0..2 {
        for pref in 0..2 {
            for ni in 0..4 {
                let s0:   u8     = if sid == 0 { 0 } else { 1 };
                let p0:   u8     = if pref == 1 { 46 } else { 120 }; // '.' vs 'x'
                let nl:   u8     = nlens[ni];
                let buf:  u8[15] = [s0, nl, p0, 100, 101, 98, 117, 103, 95, 105, 110, 102, 111, 9, 8];
                let nl_i: i64    = nl;
                let exp = sid == 0 && nl_i > 0 && 2 + nl_i <= 15 && pref == 1 && nl_i >= 7;
                let r = wasm_dwarf::read_debug(buf[..]);
                let post = if exp { r.rc == 0 && r.name_len == nl_i && r.payload_len == 15 - 2 - nl_i } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
