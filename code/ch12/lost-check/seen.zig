// The same, but here the compiler can see which number it is.
const std = @import("std");
const slot = @import("zig/slot.zig").slot;

pub fn main() void {
    var smallest: i32 = std.math.minInt(i32);
    _ = &smallest;
    std.debug.print("{d}\n", .{slot(smallest)});
}
