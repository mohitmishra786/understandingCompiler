// How many primes are below n?
const std = @import("std");
var hit: [20_000_000]bool = @splat(false);

fn primes(n: usize) usize {
    var count: usize = 0;
    for (2..n) |i| {
        if (hit[i]) continue;
        count += 1;
        var k = i * i;
        while (k < n) : (k += i) hit[k] = true;
    }
    return count;
}

pub fn main() void {
    std.debug.print("{d}\n", .{primes(20_000_000)});
}
