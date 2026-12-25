# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bill.c
bill_shop:
    mov     eax, dword ptr [rdi]
    mov     dword ptr [rdi + 4], 1
    add     eax, eax
    ret
