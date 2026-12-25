# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bill.c
bill:
    mov     eax, dword ptr [rdi]
    mov     dword ptr [rsi], 1
    add     eax, dword ptr [rdi]
    ret
