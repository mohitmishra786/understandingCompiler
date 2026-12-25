export fn left_on_zig(flags: u64, off: u64) c_int {
    return @popCount(flags & ~off);
}
