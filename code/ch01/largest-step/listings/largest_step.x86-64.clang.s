# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/step.c
largest_step:
    xor     eax, eax
    cmp     rsi, 2
    jl      .LBB0_3
    mov     ecx, 1
    xor     eax, eax
.LBB0_2:
    mov     edx, eax
    mov     eax, dword ptr [rdi + 4*rcx]
    sub     eax, dword ptr [rdi + 4*rcx - 4]
    cmp     eax, edx
    cmovle  eax, edx
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB0_2
.LBB0_3:
    ret
