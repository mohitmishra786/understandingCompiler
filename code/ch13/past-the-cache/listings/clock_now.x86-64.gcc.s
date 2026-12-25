# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/past.c
clock_now:
    lfence                        # first finish what is above
    rdtsc                         # the time in edx and eax
    sal     rdx, 32               # put the two halves together
    or      rax, rdx
    ret
