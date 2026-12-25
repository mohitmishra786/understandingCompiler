// ANCHOR: pages
#[no_mangle]
pub extern "C" fn pages_rs(wide: bool) -> i32 {
    let per_page = if wide { 32 } else { 48 };
    960 / per_page
}
// ANCHOR_END: pages
