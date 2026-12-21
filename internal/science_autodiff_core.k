namespace science_autodiff_core;

import std;

struct Dual {
    val: f64 = 0.0,
    dot: f64 = 0.0,
}

inline fn add(a: Dual, b: Dual) -> Dual { return Dual { val: a.val + b.val, dot: a.dot + b.dot }; }
inline fn mul(a: Dual, b: Dual) -> Dual { return Dual { val: a.val * b.val, dot: a.dot * b.val + a.val * b.dot }; }
inline fn div(a: Dual, b: Dual) -> Dual { return Dual { val: a.val / b.val, dot: (a.dot * b.val - a.val * b.dot) / (b.val * b.val) }; }
