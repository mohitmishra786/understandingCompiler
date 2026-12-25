// ANCHOR: chain
fn growth(factor: &[f32]) -> f32 {
    factor.iter().product()
}
// ANCHOR_END: chain

#[no_mangle]
pub unsafe extern "C" fn growth_rs(factor: *const f32, n: usize) -> f32 {
    growth(std::slice::from_raw_parts(factor, n))
}
