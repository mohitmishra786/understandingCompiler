# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-omit-frame-pointer -S -masm=intel c/frame.c
report:
    push    rbp
    mov     rbp, rsp
    push    r14
    mov     r14, rdx
    push    r13
    mov     r13, rsi
    mov     esi, 40
    push    r12
    mov     r12, rdi
    lea     rdi, [rbp-80]
    push    rbx
    sub     rsp, 48
    call    fill
    mov     rdx, r13
    mov     rsi, r12
    lea     rdi, [rbp-80]
    call    check
    mov     rdx, r14
    mov     rsi, r13
    lea     rdi, [rbp-80]
    mov     rbx, rax
    call    check
    add     rsp, 48
    imul    rbx, rax
    lea     rax, [rbx+r12]
    pop     rbx
    pop     r12
    pop     r13
    pop     r14
    pop     rbp
    ret
