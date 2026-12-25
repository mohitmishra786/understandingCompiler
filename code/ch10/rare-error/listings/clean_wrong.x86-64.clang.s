# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/readings.c
clean_wrong:
    test    rsi, rsi
    jle     .LBB2_6
    push    r15
    push    r14
    push    rbx
    mov     rbx, rsi
    mov     r14, rdi
    xor     r15d, r15d
.LBB2_2:
    mov     edi, dword ptr [r14 + 4*r15]
    test    edi, edi
    jns     .LBB2_4
    call    repair@PLT
    mov     dword ptr [r14 + 4*r15], eax
.LBB2_4:
    inc     r15
    cmp     rbx, r15
    jne     .LBB2_2
    pop     rbx
    pop     r14
    pop     r15
.LBB2_6:
    ret
