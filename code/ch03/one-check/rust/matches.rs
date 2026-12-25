// ANCHOR: each
fn matches(a: &[i32], b: &[i32]) -> usize {
    let mut same = 0;
    for i in 0..a.len() {
        if a[i] == b[i] {
            same += 1;
        }
    }
    same
}
// ANCHOR_END: each

// ANCHOR: once
fn matches_once(a: &[i32], b: &[i32]) -> usize {
    let b = &b[..a.len()];
    matches(a, b)
}
// ANCHOR_END: once

#[no_mangle]
pub fn matches_rs(a: &[i32], b: &[i32]) -> usize {
    matches(a, b)
}

#[no_mangle]
pub fn matches_once_rs(a: &[i32], b: &[i32]) -> usize {
    matches_once(a, b)
}

#[no_mangle]
pub unsafe extern "C" fn matches_c(a: *const i32, b: *const i32, n: usize, once: bool) -> usize {
    let (a, b) = (std::slice::from_raw_parts(a, n), std::slice::from_raw_parts(b, n));
    if once { matches_once_rs(a, b) } else { matches_rs(a, b) }
}
