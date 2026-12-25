# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/loops.c
total:
    test    esi, esi
    jle     .LBB0_1
    mov     eax, esi
    xorps   xmm0, xmm0
    xor     ecx, ecx
.LBB0_4:
    addss   xmm0, dword ptr [rdi + 4*rcx]
    inc     rcx
    cmp     rax, rcx
    jne     .LBB0_4
    ret
.LBB0_1:
    xorps   xmm0, xmm0
    ret
