# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/total.c
total_far:
    sub     rsp, 40
    mov     QWORD PTR [rsp+16], rbp
    test    rsi, rsi
    jle     .L4
    mov     QWORD PTR [rsp+8], rbx
    xor     ebp, ebp
    xor     ebx, ebx
    mov     QWORD PTR [rsp+24], r12
    mov     r12, rsi
    mov     QWORD PTR [rsp+32], r13
    mov     r13, rdi
.L3:
    mov     edi, DWORD PTR [r13+0+rbx*4]
    add     rbx, 1
    call    clip
    cdqe
    add     rbp, rax
    cmp     r12, rbx
    jne     .L3
    mov     rax, rbp
    mov     rbx, QWORD PTR [rsp+8]
    mov     r12, QWORD PTR [rsp+24]
    mov     r13, QWORD PTR [rsp+32]
    mov     rbp, QWORD PTR [rsp+16]
    add     rsp, 40
    ret
.L4:
    xor     ebp, ebp
    mov     rax, rbp
    mov     rbp, QWORD PTR [rsp+16]
    add     rsp, 40
    ret
