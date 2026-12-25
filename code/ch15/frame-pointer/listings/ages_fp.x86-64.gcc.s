# GCC 16.2.0, x86-64
# gcc -std=c17 -O1 -fno-omit-frame-pointer -S -masm=intel c/tree.c
ages:
    mov     eax, 0
    test    rdi, rdi
    je      .L5
    push    rbp
    mov     rbp, rsp
    push    r14
    push    rbx
    mov     rbx, rdi
    mov     rdi, QWORD PTR [rdi]
    call    ages
    mov     rdx, rax
    movsxd  rax, DWORD PTR [rbx+16]
    lea     r14, [rax+rdx]
    mov     rdi, QWORD PTR [rbx+8]
    call    ages
    add     rax, r14
    pop     rbx
    pop     r14
    pop     rbp
    ret
.L5:
    ret
