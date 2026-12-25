# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/readings.c
clean:
    test    rsi, rsi
    jle     .LBB0_6
    push    r15
    push    r14
    push    rbx
    mov     rbx, rsi
    mov     r14, rdi
    xor     r15d, r15d
    jmp     .LBB0_2
.LBB0_4:
    inc     r15
    cmp     rbx, r15
    je      .LBB0_5
.LBB0_2:
    mov     edi, dword ptr [r14 + 4*r15]
    test    edi, edi
    jns     .LBB0_4
    call    repair@PLT
    mov     dword ptr [r14 + 4*r15], eax
    jmp     .LBB0_4
.LBB0_5:
    pop     rbx
    pop     r14
    pop     r15
.LBB0_6:
    ret
