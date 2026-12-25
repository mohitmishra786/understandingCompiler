# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/passes.c
one_pass:
    test    rcx, rcx
    jle     .L8
    xor     eax, eax
.L10:
    movss   xmm0, DWORD PTR [rdx+rax*4]
    movaps  xmm1, xmm0
    addss   xmm1, xmm0
    addss   xmm0, xmm1
    movss   DWORD PTR [rdi+rax*4], xmm1
    movss   DWORD PTR [rsi+rax*4], xmm0
    add     rax, 1
    cmp     rcx, rax
    jne     .L10
.L8:
    ret
