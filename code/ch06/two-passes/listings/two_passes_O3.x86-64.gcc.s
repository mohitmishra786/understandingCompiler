# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -fno-tree-vectorize -S -masm=intel c/passes.c
two_passes:
    mov     r8, rsi
    mov     rsi, rdx
    test    rcx, rcx
    jle     .L1
    xor     edx, edx
.L3:
    movss   xmm0, DWORD PTR [rsi+rdx*4]
    addss   xmm0, xmm0
    movss   DWORD PTR [rdi+rdx*4], xmm0
    add     rdx, 1
    cmp     rcx, rdx
    jne     .L3
    xor     eax, eax
.L4:
    movss   xmm0, DWORD PTR [rsi+rax*4]
    addss   xmm0, DWORD PTR [rdi+rax*4]
    movss   DWORD PTR [r8+rax*4], xmm0
    add     rax, 1
    cmp     rdx, rax
    jne     .L4
.L1:
    ret
