// ANCHOR: signed
#[no_mangle]
pub extern "C" fn from_int_rs(x: i32) -> i64 {
    x as i64
}
// ANCHOR_END: signed

#[no_mangle]
pub extern "C" fn from_unsigned_rs(x: u32) -> u64 {
    x as u64
}
