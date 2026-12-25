# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/leaf.c
leaf:
    lea     rax, [rdi+rsi]
    imul    rdi, rsi
    add     rax, rdi
    ret
