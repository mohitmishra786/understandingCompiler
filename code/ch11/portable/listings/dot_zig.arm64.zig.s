// Zig 0.17.1, arm64
// zig build-obj -O ReleaseFast -fomit-frame-pointer -mcpu=baseline \
//   zig/dot.zig
dot_zig:
    movi    v0.2d, #0
    movi    v1.2d, #0
    cmp     x2, #8
    b.cc    .L2
    mov     w8, #8
.L1:
    ldp     q3, q2, [x0], #32
    ldp     q5, q4, [x1], #32
    add     x8, x8, #8
    cmp     x8, x2
    fmul    v3.4s, v3.4s, v5.4s
    fmul    v2.4s, v2.4s, v4.4s
    fadd    v1.4s, v1.4s, v2.4s
    fadd    v0.4s, v0.4s, v3.4s
    b.ls    .L1
.L2:
    mov     s2, v0.s[2]
    faddp   s3, v0.2s
    mov     s0, v0.s[3]
    fadd    s2, s3, s2
    fadd    s0, s2, s0
    mov     s2, v1.s[1]
    fadd    s0, s0, s1
    fadd    s0, s0, s2
    mov     s2, v1.s[2]
    mov     s1, v1.s[3]
    fadd    s0, s0, s2
    fadd    s0, s0, s1
    ret
