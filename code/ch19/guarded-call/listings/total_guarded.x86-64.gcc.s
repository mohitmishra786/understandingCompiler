# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/guard.c
total_guarded:
    sub     rsp, 40
    mov     QWORD PTR [rsp+24], r12
    test    esi, esi
    jle     .L13
    mov     esi, esi
    mov     QWORD PTR [rsp+8], rbx
    xor     r12d, r12d
    mov     QWORD PTR [rsp+16], rbp
    lea     rbx, [rdi+rsi*4]
    mov     rbp, rdi
    mov     QWORD PTR [rsp+32], r13
    mov     r13, rdx
    jmp     .L12
.L10:
    call    r13
    add     rbp, 4
    cdqe
    add     r12, rax
    cmp     rbx, rbp
    je      .L16
.L12:
    mov     edi, DWORD PTR [rbp+0]
    cmp     r13, OFFSET FLAT:plain
    jne     .L10
    test    edi, edi
    lea     eax, [rdi+3]
    cmovns  eax, edi
    add     rbp, 4
    sar     eax, 2
    add     eax, edi
    cdqe
    add     r12, rax
    cmp     rbx, rbp
    jne     .L12
.L16:
    mov     rax, r12
    mov     rbx, QWORD PTR [rsp+8]
    mov     rbp, QWORD PTR [rsp+16]
    mov     r13, QWORD PTR [rsp+32]
    mov     r12, QWORD PTR [rsp+24]
    add     rsp, 40
    ret
.L13:
    xor     r12d, r12d
    mov     rax, r12
    mov     r12, QWORD PTR [rsp+24]
    add     rsp, 40
    ret
