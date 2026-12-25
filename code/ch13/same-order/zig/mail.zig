// ANCHOR: mail
export fn put_zig(price: *i32, ready: *i32, p: i32) void {
    @atomicStore(i32, price, p, .monotonic);
    @atomicStore(i32, ready, 1, .release);
}

export fn look_zig(price: *const i32, ready: *const i32) i32 {
    if (@atomicLoad(i32, ready, .acquire) == 0) return -1;
    return @atomicLoad(i32, price, .monotonic);
}
// ANCHOR_END: mail
