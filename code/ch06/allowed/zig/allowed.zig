// ANCHOR: product
export fn product_zig(x: [*]const f32, n: usize) f32 {
    @setFloatMode(.optimized);
    var total: f32 = 1;
    for (x[0..n]) |v| total *= v;
    return total;
}
// ANCHOR_END: product
