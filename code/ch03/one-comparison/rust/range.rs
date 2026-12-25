// ANCHOR: range
#[no_mangle]
pub extern "C" fn is_teen_rs(age: i32) -> bool {
    (13..=19).contains(&age)
}
// ANCHOR_END: range
