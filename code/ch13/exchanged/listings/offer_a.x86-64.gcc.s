# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/offer.c
offer_a:
    lea     eax, [rdi+rdi*2]
    lea     eax, [7+rax*4]
    mov     DWORD PTR price_a[rip], eax
    mov     DWORD PTR ready_a[rip], 1
    ret
