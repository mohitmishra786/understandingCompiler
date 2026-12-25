# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/addresses.c
place:
    lea     rax, [rdi+16+rsi*8]
    ret
