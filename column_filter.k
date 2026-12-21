namespace column_filter;

import std;
import .internal.column_filter_core;

struct FilterOut {
    ok:      bool = false,
    rc:      i64  = 0,
    matched: i64  = 0,
    mask:    i64  = 0,
}

inline fn filter_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid comparison operator or row count";
}

inline fn filter_rows(vals: const i64[:], valid_mask: i64, n: i64, op: i64, rhs: i64) -> FilterOut {
    if op < 0 || op > 3 || n < 0 || n > 16 || n > vals.len {
        return FilterOut { ok: false, rc: 1, matched: 0, mask: 0 };
    }
    var m:        i64 = 0;
    var out_mask: i64 = 0;
    for i in 0..n {
        let valid = (valid_mask & (1 << i)) != 0;
        if valid && column_filter_core::cmp_val(op, vals[i], rhs) {
            m += 1;
            out_mask = out_mask | (1 << i);
        }
    }
    return FilterOut { ok: true, rc: 0, matched: m, mask: out_mask };
}
