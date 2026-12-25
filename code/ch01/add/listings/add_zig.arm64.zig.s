// Zig 0.17.1, arm64
// zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
//   zig/add.zig
add_zig:
    add     w0, w1, w0
    ret
