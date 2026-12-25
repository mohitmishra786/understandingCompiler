# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/readings.c
clean_rare:
    test    rsi, rsi
    jle     .LBB1_6
    push    r15
    push    r14
    push    rbx
    xor     ebx, ebx
.LBB1_2:
    mov     eax, dword ptr [rdi + 4*rbx]
    test    eax, eax
    js      .LBB1_3
.LBB1_4:
    inc     rbx
    cmp     rsi, rbx
    jne     .LBB1_2
    jmp     .LBB1_5
.LBB1_3:
    mov     r14, rdi
    mov     edi, eax
    mov     r15, rsi
    call    repair@PLT
    mov     rdi, r14
    mov     rsi, r15
    mov     dword ptr [r14 + 4*rbx], eax
    jmp     .LBB1_4
.LBB1_5:
    pop     rbx
    pop     r14
    pop     r15
.LBB1_6:
    ret
