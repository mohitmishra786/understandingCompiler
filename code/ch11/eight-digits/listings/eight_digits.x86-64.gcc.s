# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/digits.c
eight_digits:
    movq    xmm0, QWORD PTR [rdi]
    mov     eax, -791621424
    movd    xmm1, eax
    pshufd  xmm1, xmm1, 0
    paddb   xmm0, xmm1
    movdqa  xmm1, XMMWORD PTR .LC1[rip]
    pmaddubsw xmm0, xmm1
    movdqa  xmm1, XMMWORD PTR .LC2[rip]
    pmaddwd xmm0, xmm1
    movq    rdx, xmm0
    imul    eax, edx, 10000
    shr     rdx, 32
    add     eax, edx
    ret
.LC1:
    .byte   10
    .byte   1
    .byte   10
    .byte   1
    .byte   10
    .byte   1
    .byte   10
    .byte   1
    .byte   10
    .byte   1
    .byte   10
    .byte   1
    .byte   10
    .byte   1
    .byte   10
    .byte   1
