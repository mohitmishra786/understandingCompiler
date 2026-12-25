// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/mail.rs
put_rs:
    mov     w8, #1
    str     w2, [x0]
    stlr    w8, [x1]
    ret
