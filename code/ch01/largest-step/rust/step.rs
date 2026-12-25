// ANCHOR: step
fn largest_step(heights: &[i32]) -> i32 {
    let steps = heights.windows(2).map(|pair| pair[1] - pair[0]);
    steps.fold(0, i32::max)
}
// ANCHOR_END: step

#[no_mangle]
pub unsafe extern "C" fn largest_step_rs(p: *const i32, count: usize) -> i32 {
    largest_step(std::slice::from_raw_parts(p, count))
}
