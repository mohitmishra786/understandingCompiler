// ANCHOR: mask
export fn choose_zig(yes: u32, a: u32, b: u32) u32 {
    const mask = 0 -% yes;
    return (a & mask) | (b & ~mask);
}
// ANCHOR_END: mask
