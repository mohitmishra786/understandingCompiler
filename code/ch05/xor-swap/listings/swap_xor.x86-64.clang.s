# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/swap.c
swap_xor:
    mov     eax, dword ptr [rdi]
    xor     eax, dword ptr [rsi]
    mov     dword ptr [rdi], eax
    xor     eax, dword ptr [rsi]
    mov     dword ptr [rsi], eax
    xor     dword ptr [rdi], eax
    ret
