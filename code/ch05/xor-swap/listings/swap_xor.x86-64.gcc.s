# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/swap.c
swap_xor:
    mov     eax, DWORD PTR [rdi]
    xor     eax, DWORD PTR [rsi]
    mov     DWORD PTR [rdi], eax
    xor     eax, DWORD PTR [rsi]
    mov     DWORD PTR [rsi], eax
    xor     DWORD PTR [rdi], eax
    ret
