// ANCHOR: count
export fn commas_zig(text: [*]const u8, n: usize) usize {
    var found: usize = 0;
    for (text[0..n]) |c| found += @intFromBool(c == ',');
    return found;
}
// ANCHOR_END: count
