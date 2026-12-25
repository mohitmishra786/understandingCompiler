# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/digits.c
eight_digits:
    movq    xmm0, qword ptr [rdi]
    paddb   xmm0, xmmword ptr [rip + .LCPI1_0]
    pmaddubsw xmm0, xmmword ptr [rip + .LCPI1_1]
    pmaddwd xmm0, xmmword ptr [rip + .LCPI1_2]
    movd    eax, xmm0
    imul    ecx, eax, 10000
    pextrd  eax, xmm0, 1
    add     eax, ecx
    ret
.LCPI1_0:
    .byte   208
    .byte   208
    .byte   208
    .byte   208
    .byte   208
    .byte   208
    .byte   208
    .byte   208
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
.LCPI1_1:
    .byte   10
    .byte   1
    .byte   10
    .byte   1
    .byte   10
    .byte   1
    .byte   10
    .byte   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
    .zero   1
.LCPI1_2:
    .short  100
    .short  1
    .short  100
    .short  1
    .zero   2
    .zero   2
    .zero   2
    .zero   2
