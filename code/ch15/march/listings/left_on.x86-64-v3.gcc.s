# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O2 -march=x86-64-v3 -S -masm=intel c/swim.c
left_on:
    xor     eax, eax
    andn    rsi, rsi, rdi
    popcnt  rax, rsi
    ret
