# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/fare.c
taxi:
    lea     eax, [rdi+4+rdi]
    ret
