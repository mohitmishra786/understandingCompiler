# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/times.c
times_10:
    add     edi, edi
    lea     eax, [rdi + 4*rdi]
    ret
