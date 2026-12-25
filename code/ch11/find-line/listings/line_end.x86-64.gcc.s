# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/line.c
line_end:
    mov     eax, 168430090
    xor     edx, edx
    movd    xmm1, eax
    pshufd  xmm1, xmm1, 0
    test    rsi, rsi
    jg      .L2
    jmp     .L5
.L4:
    add     rdx, 16
    cmp     rsi, rdx
    jle     .L5
.L2:
    movdqu  xmm0, XMMWORD PTR [rdi+rdx]
    pcmpeqb xmm0, xmm1
    pmovmskb ecx, xmm0
    test    ecx, ecx
    je      .L4
    rep     bsf ecx, ecx
    lea     rax, [rcx+rdx]
    ret
.L5:
    mov     rax, rsi
    ret
