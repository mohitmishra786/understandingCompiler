// ANCHOR: zeros
fn countZeros(values: []const i32) usize {
    var zeros: usize = 0;
    for (values) |v| {
        if (v == 0) zeros += 1;
    }
    return zeros;
}
// ANCHOR_END: zeros

export fn count_zeros_zig(p: [*]const i32, n: usize) usize {
    return countZeros(p[0..n]);
}
