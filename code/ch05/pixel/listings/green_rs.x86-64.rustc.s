# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/pixel.rs
green_rs:
    mov     eax, edi
    shr     eax, 5
    and     eax, 63
    ret
