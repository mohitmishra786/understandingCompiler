// ANCHOR: ticket
var last_ticket: i32 = 0;

export fn next_ticket_zig() i32 {
    return @atomicRmw(i32, &last_ticket, .Add, 1, .monotonic) + 1;
}
// ANCHOR_END: ticket
