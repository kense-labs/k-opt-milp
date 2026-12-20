import std;
import opt_milp from "..";

fn main() {
    let r = opt_milp::solve_integer(5, 4, 2, 3, 2, 1, 7, 1, 3);
    assert(r.ok && r.weight <= 7 && r.objective == 14);

    let inf = opt_milp::solve_integer(5, 4, 2, 3, 3, 3, 2, 1, 3);
    assert(!inf.ok && inf.rc == 2);
    assert(opt_milp::milp_diagnostic(inf.rc) == "infeasible integer program");
    print("E2E OK");
}
