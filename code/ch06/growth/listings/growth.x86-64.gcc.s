# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/growth.c
growth:
    test    rsi, rsi
    jle     .L4
    movss   xmm0, DWORD PTR .LC0[rip]
    lea     rax, [rdi+rsi*4]
.L3:
    mulss   xmm0, DWORD PTR [rdi]
    add     rdi, 4
    cmp     rdi, rax
    jne     .L3
    ret
.L4:
    movss   xmm0, DWORD PTR .LC0[rip]
    ret
.LC0:
    .long   1065353216
