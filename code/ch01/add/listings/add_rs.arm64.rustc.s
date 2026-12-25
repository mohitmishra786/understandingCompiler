// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/add.rs
add_rs:
    add     w0, w1, w0
    ret
