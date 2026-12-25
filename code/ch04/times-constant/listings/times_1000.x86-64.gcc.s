# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/times.c
times_1000:
    imul    eax, edi, 1000
    ret
