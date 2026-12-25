# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/walk.c
walk:
    mov     rax, rdi
    test    rsi, rsi
    jle     .L2
    test    sil, 1
    je      .L3
    mov     rax, QWORD PTR [rdi]
    sub     rsi, 1
    je      .L11
.L3:
    mov     rax, QWORD PTR [rax]
    mov     rax, QWORD PTR [rax]
    sub     rsi, 2
    jne     .L3
.L2:
    ret
.L11:
    ret
