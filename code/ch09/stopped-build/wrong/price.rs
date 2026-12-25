const fn day_price(cents_per_second: i32) -> i32 {
    cents_per_second * 60 * 60 * 24
}
pub const PRICE: i32 = day_price(30_000);
