// ANCHOR: gcd
#[no_mangle]
pub extern "C" fn gcd_rs(a: u32, b: u32) -> u32 {
    if b == 0 {
        return a;
    }
    gcd_rs(b, a % b)
}
// ANCHOR_END: gcd
