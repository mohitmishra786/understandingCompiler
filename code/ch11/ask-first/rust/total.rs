// ANCHOR: detect
fn plain(x: &[i32]) -> i64 {
    x.iter().map(|&v| i64::from(v)).sum()
}

#[target_feature(enable = "avx2")]
fn with_avx2(x: &[i32]) -> i64 {
    plain(x)
}

pub fn total(x: &[i32]) -> i64 {
    if is_x86_feature_detected!("avx2") {
        unsafe { with_avx2(x) }
    } else {
        plain(x)
    }
}
// ANCHOR_END: detect

#[no_mangle]
pub unsafe extern "C" fn total_rs(x: *const i32, n: usize) -> i64 {
    total(std::slice::from_raw_parts(x, n))
}
