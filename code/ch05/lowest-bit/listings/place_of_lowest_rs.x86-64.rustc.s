# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/lowest.rs
place_of_lowest_rs:
    mov     eax, 32
    rep     bsf eax, edi
    ret
