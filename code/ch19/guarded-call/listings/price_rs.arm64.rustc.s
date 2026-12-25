// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/guard.rs
price_rs:
    adrp    x8, :got:plain_rs
    ldr     x8, [x8, :got_lo12:plain_rs]
    cmp     x0, x8
    b.eq    .LBB1_2
    mov     x2, x0
    mov     w0, w1
    br      x2
.LBB1_2:
    add     w8, w1, #3
    cmp     w1, #0
    csel    w8, w8, w1, mi
    add     w0, w1, w8, asr #2
    ret
