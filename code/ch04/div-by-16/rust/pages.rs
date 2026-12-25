// ANCHOR: sixteenth
#[no_mangle]
pub extern "C" fn sixteenth_rs(x: i32) -> i32 {
    x / 16
}

#[no_mangle]
pub extern "C" fn sixteenth_floor_rs(x: i32) -> i32 {
    x.div_euclid(16)
}
// ANCHOR_END: sixteenth
