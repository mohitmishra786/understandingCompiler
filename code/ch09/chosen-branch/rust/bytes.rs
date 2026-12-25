// ANCHOR: turn
#[no_mangle]
pub extern "C" fn word_rs(x: u32) -> u32 {
    if cfg!(target_endian = "big") { x } else { x.swap_bytes() }
}
// ANCHOR_END: turn
