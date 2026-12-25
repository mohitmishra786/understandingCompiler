# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/swap.c
swap_plain:
    mov     eax, dword ptr [rdi]
    mov     ecx, dword ptr [rsi]
    mov     dword ptr [rdi], ecx
    mov     dword ptr [rsi], eax
    ret
