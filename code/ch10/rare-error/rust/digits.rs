// ANCHOR: digits
#[cold]
fn wrong(at: usize) -> i64 {
    -1 - at as i64
}

pub fn number(text: &[u8]) -> i64 {
    let mut value = 0i64;
    for (at, &c) in text.iter().enumerate() {
        if !c.is_ascii_digit() {
            return wrong(at);
        }
        value = value.wrapping_mul(10).wrapping_add(i64::from(c - b'0'));
    }
    value
}
// ANCHOR_END: digits

#[no_mangle]
pub unsafe extern "C" fn number_rs(text: *const u8, n: usize) -> i64 {
    number(std::slice::from_raw_parts(text, n))
}
