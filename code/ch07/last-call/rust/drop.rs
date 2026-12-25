// ANCHOR: drop
extern "C" {
    fn price(item: i32) -> i32;
}

#[no_mangle]
pub unsafe extern "C" fn boxed_price(item: Box<i32>) -> i32 {
    price(*item)
}

#[no_mangle]
pub unsafe extern "C" fn unboxed_price(item: Box<i32>) -> i32 {
    let plain = *item;
    drop(item);
    price(plain)
}
// ANCHOR_END: drop

#[no_mangle]
pub extern "C" fn new_box(item: i32) -> Box<i32> {
    Box::new(item)
}
