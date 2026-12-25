# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/pages.rs
sixteenth_floor_rs:
    mov     eax, edi
    sar     eax, 4
    ret
