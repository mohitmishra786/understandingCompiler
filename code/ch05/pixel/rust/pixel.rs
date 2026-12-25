// ANCHOR: pixel
#[no_mangle]
pub extern "C" fn green_rs(pixel: u16) -> u32 {
    (pixel >> 5 & 63) as u32
}
// ANCHOR_END: pixel
