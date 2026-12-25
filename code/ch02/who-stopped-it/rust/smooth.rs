// ANCHOR: smooth
pub fn smooth(x: &mut [f32]) {
    for i in 1..x.len() {
        x[i] = 0.5 * x[i] + 0.5 * x[i - 1];
    }
}
// ANCHOR_END: smooth

// ANCHOR: blur
pub fn blur(out: &mut [f32], x: &[f32]) {
    for (o, pair) in out.iter_mut().skip(1).zip(x.windows(2)) {
        *o = 0.5 * pair[1] + 0.5 * pair[0];
    }
}
// ANCHOR_END: blur

#[no_mangle]
pub unsafe extern "C" fn smooth_rs(x: *mut f32, count: usize) {
    smooth(std::slice::from_raw_parts_mut(x, count))
}

#[no_mangle]
pub unsafe extern "C" fn blur_rs(out: *mut f32, x: *const f32, count: usize) {
    blur(std::slice::from_raw_parts_mut(out, count), std::slice::from_raw_parts(x, count))
}
