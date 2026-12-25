# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/wide.c
high_half:
    mov     rax, rsi
    mul     rdi
    mov     rax, rdx
    ret
