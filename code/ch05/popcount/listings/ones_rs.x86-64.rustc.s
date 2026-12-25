# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/popcount.rs
ones_rs:
    mov     eax, edi
    shr     eax
    and     eax, 1431655765
    sub     edi, eax
    mov     eax, edi
    and     eax, 858993459
    shr     edi, 2
    and     edi, 858993459
    add     edi, eax
    mov     eax, edi
    shr     eax, 4
    add     eax, edi
    and     eax, 252645135
    imul    eax, eax, 16843009
    shr     eax, 24
    ret
