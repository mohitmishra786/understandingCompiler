# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/swap.c
swap_plain:
    mov     eax, DWORD PTR [rdi]
    mov     edx, DWORD PTR [rsi]
    mov     DWORD PTR [rdi], edx
    mov     DWORD PTR [rsi], eax
    ret
