#[path = "rust/ticket.rs"]
mod ticket;
use std::mem::{offset_of, size_of};

macro_rules! show {
    ($t:ident) => {
        println!(
            "Rust {:<7} {:2} bytes: paid {}, price {}, used {}, seat {}",
            stringify!($t),
            size_of::<ticket::$t>(),
            offset_of!(ticket::$t, paid),
            offset_of!(ticket::$t, price),
            offset_of!(ticket::$t, used),
            offset_of!(ticket::$t, seat)
        )
    };
}

fn main() {
    show!(Ticket);
    show!(Fixed);
}
