# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fstack-protector-strong -S -masm=intel \
#   wrong/badge.c
badge:
    sub     rsp, 40
    mov     rsi, QWORD PTR fs:40
    mov     QWORD PTR [rsp+24], rsi
    mov     rsi, rdi
    mov     rdi, rsp
    call    strcpy
    movzx   eax, BYTE PTR [rsp]
    mov     rdi, rsp
    lea     ecx, [rax-97]
    lea     edx, [rax-32]
    cmp     cl, 26
    cmovb   eax, edx
    mov     BYTE PTR [rsp], al
    call    puts
    mov     rax, QWORD PTR [rsp+24]
    sub     rax, QWORD PTR fs:40
    jne     .L6
    add     rsp, 40
    ret
.L6:
    call    __stack_chk_fail
