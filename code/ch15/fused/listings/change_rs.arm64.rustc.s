// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/change.rs
change_rs:
    fmul    d0, d0, d1
    fsub    d0, d2, d0
    ret
