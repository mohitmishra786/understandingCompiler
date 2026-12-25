# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/leaf.c
leaf:
    mov     rax, rsi
    imul    rax, rdi
    add     rax, rsi
    add     rax, rdi
    ret
