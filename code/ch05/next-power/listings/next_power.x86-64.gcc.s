# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/next.c
next_power:
    sub     edi, 1
    mov     eax, edi
    shr     eax
    or      eax, edi
    mov     edi, eax
    shr     edi, 2
    or      edi, eax
    mov     eax, edi
    shr     eax, 4
    or      eax, edi
    mov     edx, eax
    shr     edx, 8
    or      edx, eax
    mov     eax, edx
    shr     eax, 16
    or      eax, edx
    add     eax, 1
    ret
