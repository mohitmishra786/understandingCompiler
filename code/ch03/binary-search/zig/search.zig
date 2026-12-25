// ANCHOR: find
fn find(a: []const i32, key: i32) ?usize {
    var low: usize = 0;
    var high: usize = a.len;
    while (low < high) {
        const middle = low + (high - low) / 2;
        if (a[middle] == key) return middle;
        if (a[middle] < key) low = middle + 1 else high = middle;
    }
    return null;
}
// ANCHOR_END: find

export fn find_zig(p: [*]const i32, size: usize, key: i32) i64 {
    return if (find(p[0..size], key)) |i| @intCast(i) else -1;
}
