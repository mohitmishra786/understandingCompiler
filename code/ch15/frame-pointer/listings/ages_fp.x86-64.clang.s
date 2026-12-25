# Clang 23.1.8, x86-64
# clang -std=c17 -O1 -fno-omit-frame-pointer -S -masm=intel c/tree.c
ages:
    push    rbp
    mov     rbp, rsp
    push    r15
    push    r14
    push    rbx
    push    rax
    mov     rbx, rdi
    xor     r14d, r14d
    test    rbx, rbx
    je      .LBB0_3
.LBB0_2:
    movsxd  r15, dword ptr [rbx + 16]
    mov     rdi, qword ptr [rbx]
    call    ages
    mov     rbx, qword ptr [rbx + 8]
    add     r15, r14
    add     r15, rax
    mov     r14, r15
    test    rbx, rbx
    jne     .LBB0_2
.LBB0_3:
    mov     rax, r14
    add     rsp, 8
    pop     rbx
    pop     r14
    pop     r15
    pop     rbp
    ret
