# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/readings.c
clean_rare:
    test    rsi, rsi
    jle     .L18
    push    r12
    mov     r12, rdi
    push    rbp
    mov     rbp, rsi
    push    rbx
    xor     ebx, ebx
.L15:
    mov     edi, DWORD PTR [r12+rbx*4]
    test    edi, edi
    js      .L21
.L14:
    add     rbx, 1
    cmp     rbp, rbx
    jne     .L15
    pop     rbx
    pop     rbp
    pop     r12
    ret
.L21:
    call    repair
    mov     DWORD PTR [r12+rbx*4], eax
    jmp     .L14
.L18:
    ret
