// ANCHOR: ones
#[no_mangle]
pub extern "C" fn ones_rs(x: u32) -> u32 {
    x.count_ones()
}
// ANCHOR_END: ones
