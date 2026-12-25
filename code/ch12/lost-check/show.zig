// Print the slot of the smallest i32. The compiler does not know the number.
const std = @import("std");
const slot = @import("zig/slot.zig").slot;

pub fn main() void {
    var smallest: i32 = std.math.minInt(i32);
    const coming: *volatile i32 = &smallest;
    std.debug.print("{d}\n", .{slot(coming.*)});
}
