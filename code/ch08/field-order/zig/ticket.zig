// ANCHOR: ticket
const Ticket = struct {
    paid: bool,
    price: f64,
    used: bool,
    seat: i32,
};
// ANCHOR_END: ticket

export fn size_zig() usize {
    return @sizeOf(Ticket);
}

export fn offset_zig(field: usize) usize {
    return switch (field) {
        0 => @offsetOf(Ticket, "paid"),
        1 => @offsetOf(Ticket, "price"),
        2 => @offsetOf(Ticket, "used"),
        else => @offsetOf(Ticket, "seat"),
    };
}
