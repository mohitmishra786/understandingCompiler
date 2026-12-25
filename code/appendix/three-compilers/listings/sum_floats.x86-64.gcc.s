# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/questions.c
sum_floats:
    test    esi, esi
    jle     .L14
    mov     esi, esi
    pxor    xmm0, xmm0
    lea     rax, [rdi+rsi*4]
    and     esi, 1
    je      .L13
    addss   xmm0, DWORD PTR [rdi]
    add     rdi, 4
    cmp     rdi, rax
    je      .L21
.L13:
    addss   xmm0, DWORD PTR [rdi]
    add     rdi, 8
    addss   xmm0, DWORD PTR [rdi-4]
    cmp     rdi, rax
    jne     .L13
    ret
.L14:
    pxor    xmm0, xmm0
    ret
.L21:
    ret
