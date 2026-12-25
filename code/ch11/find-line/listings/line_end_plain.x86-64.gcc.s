# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/line.c
line_end_plain:
    xor     eax, eax
    test    rsi, rsi
    jg      .L11
    ret
.L13:
    add     rax, 1
    cmp     rsi, rax
    je      .L10
.L11:
    cmp     BYTE PTR [rdi+rax], 10
    jne     .L13
.L10:
    ret
