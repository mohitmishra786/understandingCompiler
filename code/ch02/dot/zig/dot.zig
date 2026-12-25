// ANCHOR: dot
export fn dot_zig(a: [*]const f32, b: [*]const f32, count: usize) f32 {
    var sum: f32 = 0;
    for (a[0..count], b[0..count]) |x, y| {
        sum += x * y;
    }
    return sum;
}
// ANCHOR_END: dot
