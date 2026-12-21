namespace science_autodiff;

import std;
import math;
import .internal.science_autodiff_core;

struct DiffVal {
    ok:    bool = false,
    rc:    i64  = 0,
    value: f64  = 0.0,
    grad:  f64  = 0.0,
}

inline fn autodiff_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid autodiff expression opcode"; }
    return "division by zero in dual evaluation";
}

// Evaluates f(x) and f'(x): 0=a*x+b, 1=(a*x+b)^2, 2=(a*x+b)/(x+c), 3=x^3+a*x
inline fn differentiate(op: i64, a: f64, b: f64, c: f64, x: f64) -> DiffVal {
    if op < 0 || op > 3 {
        return DiffVal { ok: false, rc: 1, .. };
    }
    let dx = science_autodiff_core::Dual { val: x, dot: 1.0 };
    let da = science_autodiff_core::Dual { val: a, dot: 0.0 };
    let db = science_autodiff_core::Dual { val: b, dot: 0.0 };
    let dc = science_autodiff_core::Dual { val: c, dot: 0.0 };
    let lin = science_autodiff_core::add(science_autodiff_core::mul(da, dx), db);
    if op == 0 {
        return DiffVal { ok: true, rc: 0, value: lin.val, grad: lin.dot };
    }
    if op == 1 {
        let sq = science_autodiff_core::mul(lin, lin);
        return DiffVal { ok: true, rc: 0, value: sq.val, grad: sq.dot };
    }
    if op == 2 {
        let den = science_autodiff_core::add(dx, dc);
        if abs(den.val) < 1.0e-12 {
            return DiffVal { ok: false, rc: 2, .. };
        }
        let q = science_autodiff_core::div(lin, den);
        return DiffVal { ok: true, rc: 0, value: q.val, grad: q.dot };
    }
    let x2 = science_autodiff_core::mul(dx, dx);
    let x3 = science_autodiff_core::mul(x2, dx);
    let res = science_autodiff_core::add(x3, science_autodiff_core::mul(da, dx));
    return DiffVal { ok: true, rc: 0, value: res.val, grad: res.dot };
}
