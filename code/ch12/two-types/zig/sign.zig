// ANCHOR: sign
export fn below_zero_zig(x: f32) bool {
    return @as(u32, @bitCast(x)) >> 31 != 0;
}
// ANCHOR_END: sign
