# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O -C no-vectorize-loops \
#   -C llvm-args=-unroll-count=1 -C llvm-args=-x86-asm-syntax=intel \
#   rust/step.rs
largest_step_rs:
    xor     eax, eax
    cmp     rsi, 2
    jb      .LBB0_3
    mov     ecx, dword ptr [rdi]
    inc     rsi
    add     rdi, 4
    xor     eax, eax
.LBB0_2:
    mov     edx, eax
    mov     r8d, ecx
    mov     ecx, dword ptr [rdi]
    mov     eax, ecx
    sub     eax, r8d
    cmp     edx, eax
    cmovg   eax, edx
    dec     rsi
    add     rdi, 4
    cmp     rsi, 2
    ja      .LBB0_2
.LBB0_3:
    ret
