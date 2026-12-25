// ANCHOR: rotate
#[no_mangle]
pub extern "C" fn rotate_rs(x: u32, places: u32) -> u32 {
    x.rotate_left(places)
}
// ANCHOR_END: rotate
