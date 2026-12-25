#[no_mangle]
pub extern "C" fn plain_rs(cents: i32) -> i32 {
    cents + cents / 4
}

/// The same guard. Rust compares two functions by their addresses.
#[no_mangle]
pub extern "C" fn price_rs(price: extern "C" fn(i32) -> i32, cents: i32) -> i32 {
    if std::ptr::fn_addr_eq(price, plain_rs as extern "C" fn(i32) -> i32) {
        plain_rs(cents)
    } else {
        price(cents)
    }
}
