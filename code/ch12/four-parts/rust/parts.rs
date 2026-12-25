// ANCHOR: total
pub fn total(part: &[i32; 4], n: usize) -> i32 {
    part[..n].iter().sum()
}
// ANCHOR_END: total

#[no_mangle]
pub extern "C" fn total_rs(part: &[i32; 4], n: usize) -> i32 {
    total(part, n)
}
