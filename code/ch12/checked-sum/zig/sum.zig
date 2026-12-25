// ANCHOR: sum
export fn sum_zig(x: [*]const i32, n: usize) i32 {
    var s: i32 = 0;
    for (x[0..n]) |v| s += v;
    return s;
}

export fn sum_wrap_zig(x: [*]const i32, n: usize) i32 {
    var s: i32 = 0;
    for (x[0..n]) |v| s +%= v;
    return s;
}
// ANCHOR_END: sum
