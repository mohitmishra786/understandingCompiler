# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/past.c
clock_now:
    lfence
    rdtsc
    shl     rdx, 32
    or      rax, rdx
    ret
