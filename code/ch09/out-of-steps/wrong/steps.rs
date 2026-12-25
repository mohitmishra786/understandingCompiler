const fn count(n: u64) -> u64 {
    let (mut total, mut i) = (0, 0);
    while i < n {
        total += i & 1;
        i += 1;
    }
    total
}
pub const FEW: u64 = count(100_000);
pub const MANY: u64 = count(100_000_000);
