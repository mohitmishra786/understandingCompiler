// ANCHOR: orders
#[repr(C)]
pub struct Order {
    id: i64,
    cents: i32,
    paid: i32,
}

fn open_cents(orders: &[Order]) -> i64 {
    let open = orders.iter().filter(|o| o.paid == 0);
    open.map(|o| o.cents as i64).sum()
}
// ANCHOR_END: orders

#[no_mangle]
pub unsafe extern "C" fn open_cents_rs(p: *const Order, count: usize) -> i64 {
    open_cents(std::slice::from_raw_parts(p, count))
}

#[no_mangle]
pub extern "C" fn id_of_rs(order: &Order) -> i64 {
    order.id
}
