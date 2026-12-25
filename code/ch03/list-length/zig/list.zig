// ANCHOR: list
const Node = extern struct {
    value: c_int,
    next: ?*const Node,
};

export fn list_length_zig(first: ?*const Node) c_long {
    var length: c_long = 0;
    var node = first;
    while (node) |n| : (node = n.next) length += 1;
    return length;
}
// ANCHOR_END: list
