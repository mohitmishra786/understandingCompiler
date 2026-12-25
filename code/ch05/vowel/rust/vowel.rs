// ANCHOR: vowel
#[no_mangle]
pub extern "C" fn is_vowel_rs(c: u8) -> bool {
    matches!(c, b'a' | b'e' | b'i' | b'o' | b'u')
}
// ANCHOR_END: vowel
