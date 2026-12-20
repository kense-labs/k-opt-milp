import std;
import opt_milp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cap in 0..5 {
        for min_s in 0..4 {
            // weights = (2, 2, 2), ub = 2 -> min weight for min_s is 2*min_s
            let res = opt_milp::solve_integer(3, 2, 1, 2, 2, 2, cap, min_s, 2);
            let expected = (2 * min_s) <= cap;
            let post = if expected {
                res.rc == 0 && res.weight <= cap && (res.x0 + res.x1 + res.x2) >= min_s
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
