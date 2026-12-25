// ANCHOR: table
fn makeTable() [256]bool {
    var prime: [256]bool = @splat(false);
    for (2..256) |n| {
        prime[n] = true;
        var d: usize = 2;
        while (d * d <= n) : (d += 1) {
            if (n % d == 0) prime[n] = false;
        }
    }
    return prime;
}

const primes = blk: {
    @setEvalBranchQuota(10_000);
    break :blk makeTable();
};

export fn prime_zig(n: u8) bool {
    return primes[n];
}
// ANCHOR_END: table
