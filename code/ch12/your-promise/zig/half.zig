// ANCHOR: half
export fn half_size_zig(x: i32) i32 {
    if (x < 0) unreachable;
    return @divTrunc(x, 2);
}
// ANCHOR_END: half
