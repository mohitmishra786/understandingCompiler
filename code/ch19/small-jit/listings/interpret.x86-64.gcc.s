# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/interpret.c
interpret:
    test    esi, esi
    jle     .L8
    mov     esi, esi
    mov     rax, rdx
    lea     r8, [rdi+rsi*8]
    jmp     .L7
.L12:
    imul    rsi, rax
    cmp     cl, 42
    cmove   rax, rsi
.L6:
    add     rdi, 8
    cmp     rdi, r8
    je      .L11
.L7:
    movzx   ecx, BYTE PTR [rdi]
    movsxd  rsi, DWORD PTR [rdi+4]
    cmp     cl, 43
    je      .L3
    cmp     cl, 45
    jne     .L12
    add     rdi, 8
    sub     rax, rsi
    cmp     rdi, r8
    jne     .L7
.L11:
    ret
.L3:
    add     rax, rsi
    jmp     .L6
.L8:
    mov     rax, rdx
    ret
