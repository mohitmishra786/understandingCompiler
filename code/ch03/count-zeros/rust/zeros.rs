// ANCHOR: zeros
fn count_zeros(values: &[i32]) -> usize {
    values.iter().filter(|&&v| v == 0).count()
}
// ANCHOR_END: zeros

#[no_mangle]
pub unsafe extern "C" fn count_zeros_rs(p: *const i32, n: usize) -> usize {
    count_zeros(std::slice::from_raw_parts(p, n))
}
