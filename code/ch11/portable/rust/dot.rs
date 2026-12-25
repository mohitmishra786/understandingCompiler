// ANCHOR: dot
pub fn dot(a: &[f32], b: &[f32]) -> f32 {
    let (a, _) = a.as_chunks::<8>();
    let (b, _) = b.as_chunks::<8>();
    let mut sums = [0.0f32; 8];
    for (x, y) in a.iter().zip(b) {
        for k in 0..8 {
            sums[k] += x[k] * y[k];
        }
    }
    sums.iter().sum()
}
// ANCHOR_END: dot

#[no_mangle]
pub unsafe extern "C" fn dot_rs(a: *const f32, b: *const f32, n: usize) -> f32 {
    use std::slice::from_raw_parts;
    dot(from_raw_parts(a, n), from_raw_parts(b, n))
}
