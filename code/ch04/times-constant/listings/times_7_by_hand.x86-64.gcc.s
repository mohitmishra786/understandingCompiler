# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/times.c
times_7_by_hand:
    lea     eax, [0+rdi*8]
    sub     eax, edi
    ret
