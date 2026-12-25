// ANCHOR: both
#[no_mangle]
pub extern "C" fn less_signed_rs(a: i32, b: i32) -> bool {
    a < b
}

#[no_mangle]
pub extern "C" fn less_unsigned_rs(a: u32, b: u32) -> bool {
    a < b
}
// ANCHOR_END: both
