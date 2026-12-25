# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/frame.c
report:
    push    r15
    push    r14
    push    r13
    push    r12
    push    rbx
    sub     rsp, 48
    mov     rbx, rdx
    mov     r14, rsi
    mov     r15, rdi
    mov     r12, rsp
    mov     esi, 40
    mov     rdi, r12
    call    fill@PLT
    mov     rdi, r12
    mov     rsi, r15
    mov     rdx, r14
    call    check@PLT
    mov     r13, rax
    mov     rdi, r12
    mov     rsi, r14
    mov     rdx, rbx
    call    check@PLT
    imul    rax, r13
    add     rax, r15
    add     rsp, 48
    pop     rbx
    pop     r12
    pop     r13
    pop     r14
    pop     r15
    ret
