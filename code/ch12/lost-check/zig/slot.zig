// ANCHOR: slot
pub fn slot(hash: i32) i32 {
    var h = if (hash < 0) -hash else hash;
    if (h < 0) h = 0;
    return @rem(h, 10);
}
// ANCHOR_END: slot

export fn slot_zig(hash: i32) i32 {
    return slot(hash);
}
