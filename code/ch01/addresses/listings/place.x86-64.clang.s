# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/addresses.c
place:
    lea     rax, [rdi + 8*rsi]
    add     rax, 16
    ret
