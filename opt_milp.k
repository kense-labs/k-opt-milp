namespace opt_milp;

import std;
import .internal.opt_milp_core;

struct MilpSolution {
    ok:        bool = false,
    rc:        i64  = 0,
    x0:        i64  = 0,
    x1:        i64  = 0,
    x2:        i64  = 0,
    objective: i64  = 0,
    weight:    i64  = 0,
}

inline fn milp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid variable bounds"; }
    return "infeasible integer program";
}

// Maximize c0*x0 + c1*x1 + c2*x2 s.t. w0*x0+w1*x1+w2*x2 <= cap, x0+x1+x2 >= min_sum, 0 <= xi <= ub
inline fn solve_integer(c0: i64, c1: i64, c2: i64, w0: i64, w1: i64, w2: i64, cap: i64, min_sum: i64, ub: i64) -> MilpSolution {
    if ub < 0 || ub > 6 || w0 < 0 || w1 < 0 || w2 < 0 {
        return MilpSolution { ok: false, rc: 1, .. };
    }
    var found = false;
    var best = MilpSolution { .. };
    for x0 in 0..(ub + 1) {
        for x1 in 0..(ub + 1) {
            for x2 in 0..(ub + 1) {
                if (x0 + x1 + x2) >= min_sum && opt_milp_core::check_budget(w0, w1, w2, x0, x1, x2, cap) {
                    let obj = c0 * x0 + c1 * x1 + c2 * x2;
                    if !found || obj > best.objective {
                        found = true;
                        best = MilpSolution {
                            ok:        true,
                            rc:        0,
                            x0:        x0,
                            x1:        x1,
                            x2:        x2,
                            objective: obj,
                            weight:    w0 * x0 + w1 * x1 + w2 * x2,
                        };
                    }
                }
            }
        }
    }
    if !found {
        return MilpSolution { ok: false, rc: 2, .. };
    }
    return best;
}
