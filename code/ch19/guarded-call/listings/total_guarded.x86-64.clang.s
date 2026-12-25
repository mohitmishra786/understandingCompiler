# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/guard.c
total_guarded:
    push    rbp
    push    r15
    push    r14
    push    r13
    push    r12
    push    rbx
    push    rax
    test    esi, esi
    jle     .LBB1_1
    mov     rbx, rdx
    mov     r14, rdi
    mov     r12d, esi
    xor     r15d, r15d
    mov     r13, qword ptr [rip + plain@GOTPCREL]
    xor     ebp, ebp
    jmp     .LBB1_4
.LBB1_6:
    call    rbx
.LBB1_7:
    cdqe
    add     r15, rax
    inc     rbp
    cmp     r12, rbp
    je      .LBB1_2
.LBB1_4:
    mov     edi, dword ptr [r14 + 4*rbp]
    cmp     rbx, r13
    jne     .LBB1_6
    lea     eax, [rdi + 3]
    test    edi, edi
    cmovns  eax, edi
    sar     eax, 2
    add     eax, edi
    jmp     .LBB1_7
.LBB1_1:
    xor     r15d, r15d
.LBB1_2:
    mov     rax, r15
    add     rsp, 8
    pop     rbx
    pop     r12
    pop     r13
    pop     r14
    pop     r15
    pop     rbp
    ret
