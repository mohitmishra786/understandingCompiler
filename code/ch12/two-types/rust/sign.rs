// ANCHOR: sign
pub fn below_zero(x: f32) -> bool {
    x.to_bits() >> 31 != 0
}
// ANCHOR_END: sign

#[no_mangle]
pub extern "C" fn below_zero_rs(x: f32) -> bool {
    below_zero(x)
}
