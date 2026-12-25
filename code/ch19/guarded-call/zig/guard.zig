export fn plain_zig(cents: i32) i32 {
    return cents + @divTrunc(cents, 4);
}

/// The same guard. The address of the function is a number that can be compared.
export fn price_zig(price: *const fn (i32) callconv(.c) i32, cents: i32) i32 {
    if (price == &plain_zig) return @call(.always_inline, plain_zig, .{cents});
    return price(cents);
}
