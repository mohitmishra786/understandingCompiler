// ANCHOR: scale
fn scale(p: &mut [u32], k: &u32) {
    for x in p {
        *x = x.wrapping_mul(*k);
    }
}
// ANCHOR_END: scale

#[no_mangle]
pub unsafe extern "C" fn scale_rs(p: *mut u32, n: usize, k: *const u32) {
    scale(std::slice::from_raw_parts_mut(p, n), &*k)
}
