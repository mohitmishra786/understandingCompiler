# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/addresses.c
place_any:
    imul    rsi, rdx
    lea     rax, [rsi+16+rdi]
    ret
