namespace column_filter_core;

import std;

// op: 0=EQ, 1=GT, 2=GE, 3=LT
inline fn cmp_val(op: i64, a: i64, b: i64) -> bool {
    if op == 0 { return a == b; }
    if op == 1 { return a > b; }
    if op == 2 { return a >= b; }
    return a < b;
}
