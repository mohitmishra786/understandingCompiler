# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/times.c
times_45:
    lea     eax, [rdi + 8*rdi]
    lea     eax, [rax + 4*rax]
    ret
