# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/offer.c
offer:
    lea     eax, [rdi + 2*rdi]
    lea     eax, [4*rax + 7]
    mov     dword ptr [rip + price], eax
    mov     dword ptr [rip + ready], 1
    ret
