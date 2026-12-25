// ANCHOR: weeks
#[no_mangle]
pub extern "C" fn weeks_rs(days: u32) -> u32 {
    days / 7
}
// ANCHOR_END: weeks
