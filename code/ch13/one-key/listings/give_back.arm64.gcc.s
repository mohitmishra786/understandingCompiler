// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/lock.c
give_back:
    stlr    wzr, [x0]
    ret
