// Zig 0.17.1, arm64
// zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
//   zig/change.zig
change_zig:
    fmul    d0, d0, d1
    fsub    d0, d2, d0
    ret
