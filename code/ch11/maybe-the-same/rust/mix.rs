// ANCHOR: mix
pub fn mix(out: &mut [u8], a: &[u8], b: &[u8]) {
    for ((o, &x), &y) in out.iter_mut().zip(a).zip(b) {
        *o = ((u16::from(x) + u16::from(y) + 1) / 2) as u8;
    }
}
// ANCHOR_END: mix

#[no_mangle]
pub unsafe extern "C" fn mix_rs(out: *mut u8, a: *const u8, b: *const u8, n: usize) {
    use std::slice::{from_raw_parts, from_raw_parts_mut};
    mix(from_raw_parts_mut(out, n), from_raw_parts(a, n), from_raw_parts(b, n));
}
