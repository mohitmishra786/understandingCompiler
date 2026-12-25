// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/widths.rs
from_int_rs:
    sxtw    x0, w0
    ret
