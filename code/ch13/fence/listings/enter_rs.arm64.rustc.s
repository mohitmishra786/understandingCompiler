// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/room.rs
enter_rs:
    mov     w8, #1
    str     w8, [x0]
    dmb     ish
    ldr     w8, [x1]
    cmp     w8, #0
    cset    w0, eq
    ret
