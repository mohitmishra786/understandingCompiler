# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -march=x86-64-v2 -S -masm=intel c/swim.c
left_on:
    not     rsi
    xor     eax, eax
    and     rsi, rdi
    popcnt  rax, rsi
    ret
