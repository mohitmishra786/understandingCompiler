// ANCHOR: ones
export fn ones_zig(x: u32) u32 {
    return @popCount(x);
}
// ANCHOR_END: ones
