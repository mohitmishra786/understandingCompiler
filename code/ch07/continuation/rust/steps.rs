// ANCHOR: then
fn price_then<R>(item: i32, rest: impl FnOnce(i32) -> R) -> R {
    rest(item * 3 + 1)
}

#[no_mangle]
pub extern "C" fn bill_rs(item: i32, shipping: i32) -> i32 {
    price_then(item, |price| price + shipping)
}
// ANCHOR_END: then
