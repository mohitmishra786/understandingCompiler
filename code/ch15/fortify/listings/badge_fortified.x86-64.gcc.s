# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -D_FORTIFY_SOURCE=3 -S -masm=intel wrong/badge.c
badge:
    sub     rsp, 24
    mov     rsi, rdi
    mov     edx, 16
    mov     rdi, rsp
    call    __strcpy_chk
    movzx   eax, BYTE PTR [rsp]
    mov     rdi, rsp
    lea     ecx, [rax-97]
    lea     edx, [rax-32]
    cmp     cl, 26
    cmovb   eax, edx
    mov     BYTE PTR [rsp], al
    call    puts
    add     rsp, 24
    ret
