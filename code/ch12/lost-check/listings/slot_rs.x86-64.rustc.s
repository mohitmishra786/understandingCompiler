# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/slot.rs
slot_rs:
    mov     ecx, edi
    neg     ecx
    xor     eax, eax
    test    ecx, ecx
    cmovg   eax, ecx
    test    edi, edi
    cmovns  eax, edi
    mov     ecx, 3435973837
    imul    rcx, rax
    shr     rcx, 35
    add     ecx, ecx
    lea     ecx, [rcx + 4*rcx]
    sub     eax, ecx
    ret
