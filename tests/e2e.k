import std;
import math;
import science_autodiff from "..";

fn main() {
    // f(x)=(2x+1)^2 at x=3 -> f=49, f'=28
    let r = science_autodiff::differentiate(1, 2.0, 1.0, 0.0, 3.0);
    assert(r.ok && abs(r.value - 49.0) < 1.0e-12 && abs(r.grad - 28.0) < 1.0e-12);

    let dz = science_autodiff::differentiate(2, 1.0, 2.0, -3.0, 3.0);
    assert(!dz.ok && dz.rc == 2);
    assert(science_autodiff::autodiff_diagnostic(dz.rc) == "division by zero in dual evaluation");

    let r3 = science_autodiff::differentiate(3, 5.0, 0.0, 0.0, 2.0);
    assert(r3.ok && abs(r3.value - 18.0) < 1.0e-12 && abs(r3.grad - 17.0) < 1.0e-12);

    let bad_op = science_autodiff::differentiate(9, 1.0, 0.0, 0.0, 1.0);
    assert(!bad_op.ok && bad_op.rc == 1);
    assert(science_autodiff::autodiff_diagnostic(0) == "ok");
    assert(science_autodiff::autodiff_diagnostic(1) == "invalid autodiff expression opcode");
    let r0 = science_autodiff::differentiate(0, 2.0, 1.0, 0.0, 3.0);
    assert(r0.ok && abs(r0.value - 7.0) < 1.0e-12 && abs(r0.grad - 2.0) < 1.0e-12);
    let r2 = science_autodiff::differentiate(2, 1.0, 2.0, 1.0, 3.0);
    assert(r2.ok && abs(r2.value - 1.25) < 1.0e-12 && abs(r2.grad + 0.0625) < 1.0e-12);
    print("E2E OK");
}
