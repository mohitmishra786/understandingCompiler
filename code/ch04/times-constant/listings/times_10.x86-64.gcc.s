# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/times.c
times_10:
    lea     eax, [rdi+rdi*4]
    add     eax, eax
    ret
