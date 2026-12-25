// ANCHOR: pixel
const Pixel = packed struct(u16) { blue: u5, green: u6, red: u5 };

export fn green_zig(bits: u16) u32 {
    const pixel: Pixel = @bitCast(bits);
    return pixel.green;
}

export fn with_green_zig(bits: u16, value: u32) u16 {
    var pixel: Pixel = @bitCast(bits);
    pixel.green = @truncate(value);
    return @bitCast(pixel);
}
// ANCHOR_END: pixel
