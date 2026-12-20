import std;
import math;
import science_autodiff from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let xs = [-1.0, 0.0, 2.0];
    for op in 0..5 {
        for xi in 0..3 {
            let x = xs[xi];
            let res = science_autodiff::differentiate(op, 2.0, 3.0, 1.0, x);
            let exp = op >= 0 && op <= 3 && !(op == 2 && abs(x + 1.0) < 1.0e-12);
            var post = !exp && res.rc > 0;
            if exp {
                let eg = if op == 0 { 2.0 }
                    else if op == 1 { 4.0 * (2.0 * x + 3.0) }
                    else if op == 2 { (2.0 * (x + 1.0) - (2.0 * x + 3.0)) / ((x + 1.0) * (x + 1.0)) }
                    else { 3.0 * x * x + 2.0 };
                post = res.rc == 0 && abs(res.grad - eg) < 1.0e-11;
            }
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
