// ANCHOR: step
export fn largest_step_zig(p: [*]const i32, count: usize) i32 {
    var best: i32 = 0;
    for (1..count) |i| {
        best = @max(best, p[i] - p[i - 1]);
    }
    return best;
}
// ANCHOR_END: step
