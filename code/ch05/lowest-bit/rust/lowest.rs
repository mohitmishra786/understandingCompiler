// ANCHOR: lowest
#[no_mangle]
pub extern "C" fn is_power_of_two_rs(x: u32) -> bool {
    x.is_power_of_two()
}

#[no_mangle]
pub extern "C" fn place_of_lowest_rs(x: u32) -> u32 {
    x.trailing_zeros()
}
// ANCHOR_END: lowest
