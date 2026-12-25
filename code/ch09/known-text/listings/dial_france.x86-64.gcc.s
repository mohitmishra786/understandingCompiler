# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/text.c
dial_france:
    lea     eax, [rdi+33000]
    ret
