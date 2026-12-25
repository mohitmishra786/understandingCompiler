use std::sync::atomic::{AtomicI32, Ordering::Relaxed};

// ANCHOR: ticket
static LAST_TICKET: AtomicI32 = AtomicI32::new(0);

#[no_mangle]
pub extern "C" fn next_ticket_rs() -> i32 {
    LAST_TICKET.fetch_add(1, Relaxed) + 1
}
// ANCHOR_END: ticket
