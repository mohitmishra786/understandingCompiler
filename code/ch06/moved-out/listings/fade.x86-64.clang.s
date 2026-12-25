# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/fade.c
fade:
    test    rsi, rsi
    jle     .LBB0_3
    lea     eax, [rdx + 2]
    imul    eax, edx
    inc     eax
    xor     ecx, ecx
.LBB0_2:
    mov     edx, dword ptr [rdi + 4*rcx]
    imul    edx, eax
    mov     dword ptr [rdi + 4*rcx], edx
    inc     rcx
    cmp     rsi, rcx
    jne     .LBB0_2
.LBB0_3:
    ret
