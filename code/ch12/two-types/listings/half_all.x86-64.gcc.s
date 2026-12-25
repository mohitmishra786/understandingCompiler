# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/sound.c
half_all:
    mov     edx, DWORD PTR [rdi+8]
    test    edx, edx
    jle     .L1
    mov     rax, QWORD PTR [rdi]
    movss   xmm1, DWORD PTR .LC0[rip]
    lea     rdx, [rax+rdx*4]
.L3:
    movss   xmm0, DWORD PTR [rax]
    add     rax, 4
    mulss   xmm0, xmm1
    movss   DWORD PTR [rax-4], xmm0
    cmp     rax, rdx
    jne     .L3
.L1:
    ret
.LC0:
    .long   1056964608
