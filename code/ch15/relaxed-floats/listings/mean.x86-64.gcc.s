# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/mean.c
mean:
    test    esi, esi
    jle     .L5
    mov     esi, esi
    xor     eax, eax
    pxor    xmm0, xmm0
    lea     rdx, [rdi+rsi*4]
.L4:
    movss   xmm1, DWORD PTR [rdi]
    ucomiss xmm1, xmm1
    jp      .L3
    addss   xmm0, xmm1
    add     eax, 1
.L3:
    add     rdi, 4
    cmp     rdi, rdx
    jne     .L4
    pxor    xmm1, xmm1
    cvtsi2ss xmm1, eax
    divss   xmm0, xmm1
    ret
.L5:
    pxor    xmm1, xmm1
    movaps  xmm0, xmm1
    divss   xmm0, xmm1
    ret
