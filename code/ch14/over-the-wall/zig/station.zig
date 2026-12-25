const std = @import("std");
const sensor = @import("sensor.zig");

// ANCHOR: warmest
export fn warmest(raw: [*]const i32, n: usize) i32 {
    var best: i32 = -64;
    for (raw[0..n]) |r| best = @max(best, sensor.celsius(r));
    return best;
}
// ANCHOR_END: warmest

pub fn main() void {
    const raw = [_]i32{ 512, 700, 688, 530 };
    std.debug.print("{d}\n", .{warmest(&raw, raw.len)});
}
