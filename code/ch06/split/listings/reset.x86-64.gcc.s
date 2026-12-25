# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/split.c
reset:
    test    rcx, rcx
    jle     .L1
    push    r12
    mov     r12, rdx
    push    rbp
    mov     rbp, rsi
    xor     esi, esi
    push    rbx
    lea     rbx, [0+rcx*4]
    mov     rdx, rbx
    call    memset
    mov     rdx, rbx
    mov     rsi, r12
    pop     rbx
    mov     rdi, rbp
    pop     rbp
    pop     r12
    jmp     memcpy
.L1:
    ret
