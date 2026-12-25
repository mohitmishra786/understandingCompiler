# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/widths.c
low_half:
    mov     rax, rdi
    ret
