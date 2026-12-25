# GCC 16.2.0, x86-64
# gcc -std=c17 -O0 -S -masm=intel c/loops.c
sum_for:
    push    rbp
    mov     rbp, rsp
    mov     QWORD PTR [rbp-24], rdi
    mov     QWORD PTR [rbp-32], rsi
    mov     QWORD PTR [rbp-8], 0
    mov     QWORD PTR [rbp-16], 0
    jmp     .L2
.L3:
    mov     rax, QWORD PTR [rbp-16]
    lea     rdx, [0+rax*4]
    mov     rax, QWORD PTR [rbp-24]
    add     rax, rdx
    mov     eax, DWORD PTR [rax]
    cdqe
    add     QWORD PTR [rbp-8], rax
    add     QWORD PTR [rbp-16], 1
.L2:
    mov     rax, QWORD PTR [rbp-16]
    cmp     rax, QWORD PTR [rbp-32]
    jl      .L3
    mov     rax, QWORD PTR [rbp-8]
    pop     rbp
    ret
