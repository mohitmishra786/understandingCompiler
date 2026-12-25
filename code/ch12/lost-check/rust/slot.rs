// ANCHOR: slot
pub fn slot(hash: i32) -> i32 {
    let mut h = if hash < 0 { -hash } else { hash };
    if h < 0 {
        h = 0;
    }
    h % 10
}
// ANCHOR_END: slot

#[no_mangle]
pub extern "C" fn slot_rs(hash: i32) -> i32 {
    slot(hash)
}
