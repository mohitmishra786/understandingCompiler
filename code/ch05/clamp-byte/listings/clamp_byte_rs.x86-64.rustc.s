# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/clamp.rs
clamp_byte_rs:
    xor     ecx, ecx
    test    edi, edi
    cmovg   ecx, edi
    cmp     ecx, 255
    mov     eax, 255
    cmovl   eax, ecx
    ret
