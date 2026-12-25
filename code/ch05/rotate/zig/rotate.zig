const std = @import("std");

// ANCHOR: rotate
export fn rotate_zig(x: u32, places: u32) u32 {
    return std.math.rotl(u32, x, places);
}
// ANCHOR_END: rotate
