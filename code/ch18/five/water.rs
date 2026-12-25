#[no_mangle]
pub fn water(wet: i32) -> i32 {
    let mut dry = 10 - wet;
    if dry < 0 {
        dry = 0;
    }
    dry * 2
}
