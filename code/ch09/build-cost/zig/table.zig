fn make() [SIZE]u32 {
    @setEvalBranchQuota(4 * SIZE + 1000);
    var t: [SIZE]u32 = undefined;
    var x: u32 = 1;
    for (&t) |*e| {
        x = x *% 1664525 +% 1013904223;
        e.* = x;
    }
    return t;
}
export const table = make();
