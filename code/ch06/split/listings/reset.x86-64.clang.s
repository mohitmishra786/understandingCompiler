# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/split.c
reset:
    test    rcx, rcx
    jle     .LBB0_1
    push    r15
    push    r14
    push    rbx
    mov     rbx, rcx
    mov     r14, rdx
    mov     r15, rsi
    shl     rbx, 2
    xor     esi, esi
    mov     rdx, rbx
    call    memset@PLT
    mov     rdi, r15
    mov     rsi, r14
    mov     rdx, rbx
    pop     rbx
    pop     r14
    pop     r15
    jmp     memcpy@PLT
.LBB0_1:
    ret
