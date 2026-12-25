# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/past.c
fill_past:
    test    rsi, rsi
    jle     .L15
    lea     rax, [-4+rsi*4]
    movd    xmm1, edx
    and     rax, -16
    pshufd  xmm0, xmm1, 0
    lea     rax, [rdi+16+rax]
    mov     rdx, rax
    sub     rdx, rdi
    and     edx, 16
    je      .L16
    movntdq XMMWORD PTR [rdi], xmm0
    add     rdi, 16
    cmp     rdi, rax
    je      .L15
.L16:
    movntdq XMMWORD PTR [rdi], xmm0
    movntdq XMMWORD PTR [rdi+16], xmm0
    add     rdi, 32
    cmp     rdi, rax
    jne     .L16
.L15:
    sfence
    ret
