// ANCHOR: chain
fn doubled_plus_one(out: &mut [f32], x: &[f32]) {
    let results = x.iter().map(|v| v * 2.0).map(|v| v + 1.0);
    for (o, r) in out.iter_mut().zip(results) {
        *o = r;
    }
}
// ANCHOR_END: chain

#[no_mangle]
pub unsafe extern "C" fn doubled_plus_one_rs(out: *mut f32, x: *const f32, n: usize) {
    let out = std::slice::from_raw_parts_mut(out, n);
    doubled_plus_one(out, std::slice::from_raw_parts(x, n))
}
