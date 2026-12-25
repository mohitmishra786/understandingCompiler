// ANCHOR: dot
fn dot(a: &[f32], b: &[f32]) -> f32 {
    a.iter().zip(b).map(|(x, y)| x * y).sum()
}
// ANCHOR_END: dot

#[no_mangle]
pub unsafe extern "C" fn dot_rs(a: *const f32, b: *const f32, count: usize) -> f32 {
    dot(std::slice::from_raw_parts(a, count), std::slice::from_raw_parts(b, count))
}
