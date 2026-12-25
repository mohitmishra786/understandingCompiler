#[no_mangle]
pub extern "C" fn left_on_rs(flags: u64, off: u64) -> u32 {
    (flags & !off).count_ones()
}
