# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/past.c
clock_now:
    lfence
    rdtsc
    sal     rdx, 32
    or      rax, rdx
    ret
