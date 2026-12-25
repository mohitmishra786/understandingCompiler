// ANCHOR: freight
#[no_mangle]
pub extern "C" fn freight_rs(grams: &[i32; 1000], limit: i32) -> i64 {
    let mut total = 0;
    for &g in grams {
        let grams = i64::from(g);
        total += if g > limit { 3 * grams } else { grams };
    }
    total
}
// ANCHOR_END: freight
