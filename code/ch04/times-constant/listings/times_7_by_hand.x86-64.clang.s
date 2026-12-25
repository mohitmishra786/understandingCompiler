# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/times.c
times_7_by_hand:
    lea     eax, [8*rdi]
    sub     eax, edi
    ret
