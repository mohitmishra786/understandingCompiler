# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/offer.c
offer_r:
    lea     eax, [rdi + 2*rdi]
    lea     eax, [4*rax + 7]
    mov     dword ptr [rip + price_a], eax
    mov     dword ptr [rip + ready_a], 1
    ret
