# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/offer.c
offer:
    mov     DWORD PTR ready[rip], 1
    lea     eax, [rdi+rdi*2]
    lea     eax, [7+rax*4]
    mov     DWORD PTR price[rip], eax
    ret
