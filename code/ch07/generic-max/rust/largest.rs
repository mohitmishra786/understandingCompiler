// ANCHOR: largest
#[inline(never)]
fn largest<T: PartialOrd + Copy>(x: &[T]) -> T {
    let mut best = x[0];
    for &v in x {
        if v > best {
            best = v;
        }
    }
    best
}
// ANCHOR_END: largest

#[no_mangle]
pub unsafe extern "C" fn largest_int_rs(x: *const i32, n: usize) -> i32 {
    largest(std::slice::from_raw_parts(x, n))
}

#[no_mangle]
pub unsafe extern "C" fn largest_double_rs(x: *const f64, n: usize) -> f64 {
    largest(std::slice::from_raw_parts(x, n))
}
