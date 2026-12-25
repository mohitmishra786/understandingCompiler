// ANCHOR: ticket
pub struct Ticket {
    pub paid: bool,
    pub price: f64,
    pub used: bool,
    pub seat: i32,
}
// ANCHOR_END: ticket

#[repr(C)]
pub struct Fixed {
    pub paid: bool,
    pub price: f64,
    pub used: bool,
    pub seat: i32,
}

#[no_mangle]
pub extern "C" fn price_rs(tickets: &[Ticket; 1000], i: usize) -> f64 {
    tickets[i % 1000].price
}

#[no_mangle]
pub extern "C" fn sizes_rs(fixed: bool) -> usize {
    if fixed { std::mem::size_of::<Fixed>() } else { std::mem::size_of::<Ticket>() }
}
