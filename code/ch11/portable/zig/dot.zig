// ANCHOR: dot
export fn dot_zig(a: [*]const f32, b: [*]const f32, n: usize) f32 {
    var sums: @Vector(8, f32) = @splat(0);
    var i: usize = 0;
    while (i + 8 <= n) : (i += 8) {
        const x: @Vector(8, f32) = a[i..][0..8].*;
        const y: @Vector(8, f32) = b[i..][0..8].*;
        sums += x * y;
    }
    return @reduce(.Add, sums);
}
// ANCHOR_END: dot
