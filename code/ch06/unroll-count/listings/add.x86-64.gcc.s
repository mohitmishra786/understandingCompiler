# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -fno-unroll-loops -S \
#   -masm=intel c/add.c
add:
    test    rcx, rcx
    jle     .L1
    xor     eax, eax
.L3:
    movss   xmm0, DWORD PTR [rsi+rax*4]
    addss   xmm0, DWORD PTR [rdx+rax*4]
    movss   DWORD PTR [rdi+rax*4], xmm0
    add     rax, 1
    cmp     rcx, rax
    jne     .L3
.L1:
    ret
