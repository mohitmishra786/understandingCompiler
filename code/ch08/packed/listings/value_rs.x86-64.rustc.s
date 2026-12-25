# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/reading.rs
value_rs:
    mov     eax, dword ptr [rdi + 1]
    ret
