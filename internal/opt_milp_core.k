namespace opt_milp_core;

import std;

inline fn check_budget(w0: i64, w1: i64, w2: i64, x0: i64, x1: i64, x2: i64, cap: i64) -> bool {
    return w0 * x0 + w1 * x1 + w2 * x2 <= cap;
}
