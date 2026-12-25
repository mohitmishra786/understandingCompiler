# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/normalize.c
divide_plain:
    test    edx, edx
    jle     .L6
    mov     edx, edx
    lea     rax, [rdi+rdx*4]
.L8:
    movss   xmm0, DWORD PTR [rdi]
    add     rdi, 4
    divss   xmm0, DWORD PTR [rsi]
    movss   DWORD PTR [rdi-4], xmm0
    cmp     rdi, rax
    jne     .L8
.L6:
    ret
