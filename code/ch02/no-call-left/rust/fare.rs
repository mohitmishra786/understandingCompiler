extern "C" {
    fn log_fare(cents: i32) -> i32;
}

// ANCHOR: fare
fn discount(cents: i32) -> i32 {
    cents - cents / 8
}

#[no_mangle]
pub extern "C" fn fare_rs(zones: i32) -> i32 {
    unsafe { log_fare(discount(120 + 80 * zones)) }
}
// ANCHOR_END: fare
