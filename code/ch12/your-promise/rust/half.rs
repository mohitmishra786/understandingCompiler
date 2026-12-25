// ANCHOR: half
/// # Safety
/// `x` must not be negative.
pub unsafe fn half_size(x: i32) -> i32 {
    std::hint::assert_unchecked(x >= 0);
    x / 2
}
// ANCHOR_END: half

#[no_mangle]
pub unsafe extern "C" fn half_size_rs(x: i32) -> i32 {
    half_size(x)
}
