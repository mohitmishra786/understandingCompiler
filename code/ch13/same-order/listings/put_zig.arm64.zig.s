// Zig 0.17.1, arm64
// zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
//   zig/mail.zig
put_zig:
    mov     w8, #1
    str     w2, [x0]
    stlr    w8, [x1]
    ret
