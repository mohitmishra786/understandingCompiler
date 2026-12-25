// ANCHOR: five
#[no_mangle]
pub extern "C" fn fits_five_rs(x: u32) -> bool {
    x.is_multiple_of(5)
}
// ANCHOR_END: five
