/// The length of the first field. A comma ends it, except in quotes.
/// # Safety
/// `text` must end with a zero byte.
#[no_mangle]
pub unsafe extern "C" fn field_length_rs(text: *const u8) -> i64 {
    let (mut i, mut quoted) = (0, false);
    loop {
        match *text.add(i) {
            b'"' => quoted = !quoted,
            b'\\' if *text.add(i + 1) != 0 => i += 1,
            b',' if !quoted => return i as i64,
            b'\n' | 0 => return i as i64,
            _ => {}
        }
        i += 1;
    }
}
