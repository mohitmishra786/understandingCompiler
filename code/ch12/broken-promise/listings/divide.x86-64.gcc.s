# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/normalize.c
divide:
    test    edx, edx
    jle     .L1
    mov     edx, edx
    movss   xmm1, DWORD PTR [rsi]
    lea     rax, [rdi+rdx*4]
.L3:
    movss   xmm0, DWORD PTR [rdi]
    add     rdi, 4
    divss   xmm0, xmm1
    movss   DWORD PTR [rdi-4], xmm0
    cmp     rdi, rax
    jne     .L3
.L1:
    ret
