// ANCHOR: largest
noinline fn largest(comptime T: type, x: []const T) T {
    var best = x[0];
    for (x[1..]) |v| {
        if (v > best) best = v;
    }
    return best;
}

export fn largest_int_zig(x: [*]const i32, n: usize) i32 {
    return largest(i32, x[0..n]);
}

export fn largest_double_zig(x: [*]const f64, n: usize) f64 {
    return largest(f64, x[0..n]);
}
// ANCHOR_END: largest
