const std = @import("std");
// ANCHOR: warmest
extern fn celsius(raw: c_int) c_int;

pub fn main() void {
    var best: c_int = -64;
    var raw: c_int = 0;
    while (raw < 1000) : (raw += 7) best = @max(best, celsius(raw));
    std.debug.print("{d}\n", .{best});
}
// ANCHOR_END: warmest
