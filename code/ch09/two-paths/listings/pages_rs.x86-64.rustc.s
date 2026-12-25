# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/pages.rs
pages_rs:
    test    edi, edi
    mov     ecx, 30
    mov     eax, 20
    cmovne  eax, ecx
    ret
