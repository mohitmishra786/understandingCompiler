# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C \
#   llvm-args=-x86-asm-syntax=intel rust/gcd.rs
gcd_rs:
    mov     eax, edi
    test    esi, esi
    je      .LBB0_4
    mov     edx, esi
.LBB0_2:
    mov     ecx, edx
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    test    edx, edx
    jne     .LBB0_2
    mov     eax, ecx
.LBB0_4:
    ret
