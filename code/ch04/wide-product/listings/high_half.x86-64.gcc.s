# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/wide.c
high_half:
    mov     rax, rdi
    mul     rsi
    mov     rax, rdx
    ret
