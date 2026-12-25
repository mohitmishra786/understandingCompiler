# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/text.c
dial_france:
    lea     eax, [rdi + 33000]
    ret
