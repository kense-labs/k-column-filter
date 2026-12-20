import std;
import column_filter from "..";

fn main() {
    let vs: i64[3] = [10, 20, 30];
    // row 1 is NULL (valid_mask = 5)
    let r = column_filter::filter_rows(vs[..], 5, 3, 2, 20);
    assert(r.ok && r.matched == 1 && r.mask == 4);

    let bad = column_filter::filter_rows(vs[..], 7, 3, 9, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(column_filter::filter_diagnostic(bad.rc) == "invalid comparison operator or row count");
    // edge coverage
    let r_lt = column_filter::filter_rows(vs[..], 7, 3, 3, 25);
    assert(r_lt.ok && r_lt.matched == 2 && r_lt.mask == 3);
    print("E2E OK");
}
