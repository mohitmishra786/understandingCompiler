// ANCHOR: count
pub fn commas(text: &[u8]) -> usize {
    text.iter().filter(|&&c| c == b',').count()
}
// ANCHOR_END: count

#[no_mangle]
pub unsafe extern "C" fn commas_rs(text: *const u8, n: usize) -> usize {
    commas(std::slice::from_raw_parts(text, n))
}
