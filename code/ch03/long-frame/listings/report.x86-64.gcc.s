# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/frame.c
report:
    push    r13
    mov     r13, rdx
    push    r12
    mov     r12, rsi
    mov     esi, 40
    push    rbp
    mov     rbp, rdi
    push    rbx
    sub     rsp, 56
    mov     rdi, rsp
    call    fill
    mov     rdx, r12
    mov     rsi, rbp
    mov     rdi, rsp
    call    check
    mov     rdx, r13
    mov     rsi, r12
    mov     rdi, rsp
    mov     rbx, rax
    call    check
    add     rsp, 56
    imul    rbx, rax
    lea     rax, [rbx+rbp]
    pop     rbx
    pop     rbp
    pop     r12
    pop     r13
    ret
