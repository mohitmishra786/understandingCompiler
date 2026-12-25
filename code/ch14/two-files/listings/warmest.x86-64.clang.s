# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/station.c
warmest:
    push    rbp
    push    r15
    push    r14
    push    rbx
    push    rax
    test    esi, esi
    jle     .LBB0_1
    mov     rbx, rdi
    mov     r14d, esi
    mov     ebp, -64
    xor     r15d, r15d
.LBB0_4:
    mov     edi, dword ptr [rbx + 4*r15]
    call    celsius@PLT
    cmp     eax, ebp
    cmovg   ebp, eax
    inc     r15
    cmp     r14, r15
    jne     .LBB0_4
    jmp     .LBB0_2
.LBB0_1:
    mov     ebp, -64
.LBB0_2:
    mov     eax, ebp
    add     rsp, 8
    pop     rbx
    pop     r14
    pop     r15
    pop     rbp
    ret
