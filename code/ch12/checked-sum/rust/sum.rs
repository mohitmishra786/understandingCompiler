// ANCHOR: sum
pub fn sum(x: &[i32]) -> i32 {
    x.iter().sum()
}

pub fn sum_checked(x: &[i32]) -> Option<i32> {
    x.iter().try_fold(0, |s: i32, &v| s.checked_add(v))
}
// ANCHOR_END: sum

#[no_mangle]
pub unsafe extern "C" fn sum_rs(x: *const i32, n: usize) -> i32 {
    sum(std::slice::from_raw_parts(x, n))
}

#[no_mangle]
pub unsafe extern "C" fn sum_checked_rs(x: *const i32, n: usize, result: &mut i32) -> bool {
    match sum_checked(std::slice::from_raw_parts(x, n)) {
        Some(s) => {
            *result = s;
            true
        }
        None => false,
    }
}
