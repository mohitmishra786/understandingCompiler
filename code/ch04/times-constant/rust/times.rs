// ANCHOR: times
#[no_mangle]
pub extern "C" fn times_45_rs(x: i32) -> i32 {
    x.wrapping_mul(45)
}
// ANCHOR_END: times
