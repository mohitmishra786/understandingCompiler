# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/light.c
seconds:
    xor     eax, eax
    cmp     edi, 3
    ja      .L1
    mov     edi, edi
    mov     eax, DWORD PTR CSWTCH.1[0+rdi*4]
.L1:
    ret
