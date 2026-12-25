// ANCHOR: lock
export fn take_key_zig(key: *i32) void {
    while (@atomicRmw(i32, key, .Xchg, 1, .acquire) != 0) {
        while (@atomicLoad(i32, key, .monotonic) != 0) {}
    }
}

export fn give_back_zig(key: *i32) void {
    @atomicStore(i32, key, 0, .release);
}
// ANCHOR_END: lock
