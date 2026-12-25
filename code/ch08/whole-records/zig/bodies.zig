const std = @import("std");

// ANCHOR: list
const Body = extern struct {
    x: f32, y: f32, z: f32, mass: f32,
    vx: f32, vy: f32, vz: f32, spin: f32,
};
const Bodies = std.MultiArrayList(Body);

fn heaviest(bodies: Bodies.Slice) f32 {
    var most: f32 = 0;
    for (bodies.items(.mass)) |m| most = @max(most, m);
    return most;
}
// ANCHOR_END: list

export fn heaviest_zig(p: [*]const Body, n: usize) f32 {
    var list: Bodies = .empty;
    defer list.deinit(std.heap.smp_allocator);
    for (p[0..n]) |b| list.append(std.heap.smp_allocator, b) catch return -1;
    return heaviest(list.slice());
}
