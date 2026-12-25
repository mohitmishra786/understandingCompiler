# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-strict-aliasing -S -masm=intel c/sound.c
half_all:
    mov     eax, DWORD PTR [rdi+8]
    test    eax, eax
    jle     .L1
    movss   xmm1, DWORD PTR .LC0[rip]
    xor     eax, eax
.L3:
    mov     rdx, QWORD PTR [rdi]
    movss   xmm0, DWORD PTR [rdx+rax*4]
    mulss   xmm0, xmm1
    movss   DWORD PTR [rdx+rax*4], xmm0
    add     rax, 1
    cmp     DWORD PTR [rdi+8], eax
    jg      .L3
.L1:
    ret
.LC0:
    .long   1056964608
