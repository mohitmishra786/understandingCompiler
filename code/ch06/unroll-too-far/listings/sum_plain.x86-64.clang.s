# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/sum.c
sum:
    test    rsi, rsi
    jle     .LBB0_1
    xor     edx, edx
    xor     ecx, ecx
.LBB0_4:
    mov     eax, edx
    shr     eax, 3
    xor     eax, dword ptr [rdi + 4*rcx]
    add     eax, edx
    inc     rcx
    mov     edx, eax
    cmp     rsi, rcx
    jne     .LBB0_4
    ret
.LBB0_1:
    xor     eax, eax
    ret
