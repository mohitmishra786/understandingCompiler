# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/times.c
times_1000:
    imul    eax, edi, 1000
    ret
