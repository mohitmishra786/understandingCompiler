# GCC 16.2.0, x86-64
# gcc -std=c17 -O0 -S -masm=intel c/dot.c
dot:
    push    rbp
    mov     rbp, rsp
    mov     QWORD PTR [rbp-24], rdi
    mov     QWORD PTR [rbp-32], rsi
    mov     QWORD PTR [rbp-40], rdx
    pxor    xmm0, xmm0
    movss   DWORD PTR [rbp-4], xmm0
    mov     QWORD PTR [rbp-16], 0
    jmp     .L2
.L3:
    mov     rax, QWORD PTR [rbp-16]
    lea     rdx, [0+rax*4]
    mov     rax, QWORD PTR [rbp-24]
    add     rax, rdx
    movss   xmm1, DWORD PTR [rax]
    mov     rax, QWORD PTR [rbp-16]
    lea     rdx, [0+rax*4]
    mov     rax, QWORD PTR [rbp-32]
    add     rax, rdx
    movss   xmm0, DWORD PTR [rax]
    mulss   xmm0, xmm1
    movss   xmm1, DWORD PTR [rbp-4]
    addss   xmm0, xmm1
    movss   DWORD PTR [rbp-4], xmm0
    add     QWORD PTR [rbp-16], 1
.L2:
    mov     rax, QWORD PTR [rbp-16]
    cmp     rax, QWORD PTR [rbp-40]
    jl      .L3
    movss   xmm0, DWORD PTR [rbp-4]
    pop     rbp
    ret
