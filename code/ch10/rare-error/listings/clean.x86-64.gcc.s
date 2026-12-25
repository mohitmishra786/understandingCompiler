# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/readings.c
clean:
    test    rsi, rsi
    jle     .L7
    push    r12
    mov     r12, rsi
    push    rbp
    mov     rbp, rdi
    push    rbx
    xor     ebx, ebx
    jmp     .L4
.L3:
    add     rbx, 1
    cmp     r12, rbx
    je      .L11
.L4:
    mov     edi, DWORD PTR [rbp+0+rbx*4]
    test    edi, edi
    jns     .L3
    call    repair
    mov     DWORD PTR [rbp+0+rbx*4], eax
    add     rbx, 1
    cmp     r12, rbx
    jne     .L4
.L11:
    pop     rbx
    pop     rbp
    pop     r12
    ret
.L7:
    ret
