// ANCHOR: chain
export fn growth_zig(factor: [*]const f32, n: usize) f32 {
    var total: f32 = 1;
    for (factor[0..n]) |x| total *= x;
    return total;
}
// ANCHOR_END: chain
