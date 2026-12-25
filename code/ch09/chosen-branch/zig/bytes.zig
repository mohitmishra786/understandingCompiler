const builtin = @import("builtin");

// ANCHOR: turn
fn fromFile(comptime T: type, x: T) T {
    if (builtin.cpu.arch.endian() == .big or @sizeOf(T) == 1) return x;
    return @byteSwap(x);
}

export fn word_zig(x: u32) u32 {
    return fromFile(u32, x);
}
// ANCHOR_END: turn

export fn byte_zig(x: u8) u8 {
    return fromFile(u8, x);
}
