// ANCHOR: until
pub fn until_one(mut n: u32) -> u32 {
    while n != 1 {
        n = if n % 2 == 1 { 3 * n + 1 } else { n / 2 };
    }
    n
}
// ANCHOR_END: until

#[no_mangle]
pub extern "C" fn until_one_rs(n: u32) -> u32 {
    until_one(n)
}
