const std = @import("std");

fn digits(number: u32) i32 {
    var n = number;
    var count: i32 = 1;
    while (n > 9) : (n /= 10) count += 1;
    return count;
}

// ANCHOR: hidden
export fn hidden_zig(rounds: i32) void {
    var n: u32 = 271828;
    var i: i32 = 0;
    while (i < rounds) : (i += 1) {
        std.mem.doNotOptimizeAway(&n);
        std.mem.doNotOptimizeAway(digits(n));
    }
}
// ANCHOR_END: hidden

export fn digits_zig(n: u32) i32 {
    return digits(n);
}
