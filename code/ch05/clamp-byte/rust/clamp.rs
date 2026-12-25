// ANCHOR: clamp
#[no_mangle]
pub extern "C" fn clamp_byte_rs(x: i32) -> u8 {
    x.clamp(0, 255) as u8
}
// ANCHOR_END: clamp
