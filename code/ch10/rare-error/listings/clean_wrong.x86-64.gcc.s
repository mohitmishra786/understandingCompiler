# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/readings.c
clean_wrong:
    test    rsi, rsi
    jle     .L28
    push    r12
    mov     r12, rsi
    push    rbp
    mov     rbp, rdi
    push    rbx
    xor     ebx, ebx
.L25:
    mov     edi, DWORD PTR [rbp+0+rbx*4]
    test    edi, edi
    jns     .L24
    call    repair
    mov     DWORD PTR [rbp+0+rbx*4], eax
.L24:
    add     rbx, 1
    cmp     r12, rbx
    jne     .L25
    pop     rbx
    pop     rbp
    pop     r12
    ret
.L28:
    ret
