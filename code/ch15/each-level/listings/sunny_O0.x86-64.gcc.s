# GCC 16.2.0, x86-64
# gcc -std=c17 -O0 -S -masm=intel c/sunny.c
sunny:
    push    rbp
    mov     rbp, rsp
    mov     QWORD PTR [rbp-24], rdi
    mov     DWORD PTR [rbp-28], esi
    mov     DWORD PTR [rbp-4], 0
    mov     DWORD PTR [rbp-8], 0
    jmp     .L2
.L4:
    mov     eax, DWORD PTR [rbp-8]
    cdqe
    lea     rdx, [0+rax*4]
    mov     rax, QWORD PTR [rbp-24]
    add     rax, rdx
    mov     eax, DWORD PTR [rax]
    cmp     eax, 60
    jle     .L3
    mov     eax, DWORD PTR [rbp-8]
    cdqe
    lea     rdx, [0+rax*4]
    mov     rax, QWORD PTR [rbp-24]
    add     rax, rdx
    mov     eax, DWORD PTR [rax]
    add     DWORD PTR [rbp-4], eax
.L3:
    add     DWORD PTR [rbp-8], 1
.L2:
    mov     eax, DWORD PTR [rbp-8]
    cmp     eax, DWORD PTR [rbp-28]
    jl      .L4
    mov     eax, DWORD PTR [rbp-4]
    pop     rbp
    ret
