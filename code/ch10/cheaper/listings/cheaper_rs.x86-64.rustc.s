# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/cheaper.rs
cheaper_rs:
    mov     eax, esi
    cmp     edi, esi
    cmovl   eax, edi
    ret
