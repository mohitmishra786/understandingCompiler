// ANCHOR: cheaper
#[no_mangle]
pub extern "C" fn cheaper_rs(a: i32, b: i32) -> i32 {
    if a < b { a } else { b }
}
// ANCHOR_END: cheaper
