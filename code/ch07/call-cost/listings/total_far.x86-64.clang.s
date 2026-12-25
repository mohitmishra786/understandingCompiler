# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/total.c
total_far:
    push    r15
    push    r14
    push    r12
    push    rbx
    push    rax
    test    rsi, rsi
    jle     .LBB0_1
    mov     r14, rsi
    mov     r15, rdi
    xor     ebx, ebx
    xor     r12d, r12d
.LBB0_4:
    mov     edi, dword ptr [r15 + 4*r12]
    call    clip@PLT
    cdqe
    add     rbx, rax
    inc     r12
    cmp     r14, r12
    jne     .LBB0_4
    jmp     .LBB0_2
.LBB0_1:
    xor     ebx, ebx
.LBB0_2:
    mov     rax, rbx
    add     rsp, 8
    pop     rbx
    pop     r12
    pop     r14
    pop     r15
    ret
