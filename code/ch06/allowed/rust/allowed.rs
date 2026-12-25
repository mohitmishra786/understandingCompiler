// ANCHOR: product
fn product(x: &[f32]) -> f32 {
    x.iter().fold(1.0, |total, &v| total.algebraic_mul(v))
}
// ANCHOR_END: product

#[no_mangle]
pub unsafe extern "C" fn product_rs(x: *const f32, n: usize) -> f32 {
    product(std::slice::from_raw_parts(x, n))
}
