import std;
import column_filter from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let vs: i64[3] = [1, 2, 3];
    var idx: i64 = 0;
    for op in 0..5 {
        for vm in 0..8 {
            let exp = op <= 3;
            var wm:    i64 = 0;
            var wmask: i64 = 0;
            if exp {
                for i in 0..3 {
                    let v = i + 1;
                    let c = if op == 0 { v == 2 } else if op == 1 { v > 2 } else if op == 2 { v >= 2 } else { v < 2 };
                    if (vm & (1 << i)) != 0 && c { wm += 1; wmask = wmask | (1 << i); }
                }
            }
            let r = column_filter::filter_rows(vs[..], vm, 3, op, 2);
            let post = if exp { r.rc == 0 && r.matched == wm && r.mask == wmask } else { r.rc > 0 && r.matched == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
