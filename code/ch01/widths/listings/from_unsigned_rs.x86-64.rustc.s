# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/widths.rs
from_unsigned_rs:
    mov     eax, edi
    ret
