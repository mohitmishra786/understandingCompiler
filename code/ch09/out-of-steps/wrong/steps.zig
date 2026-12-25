fn count(n: u64) u64 {
    var total: u64 = 0;
    var i: u64 = 0;
    while (i < n) : (i += 1) total += i & 1;
    return total;
}
export const few: u64 = count(100);
export const many: u64 = count(100_000);
