# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/seventh.c
divided:
    mov     eax, 37
    mul     dil
    shr     ax, 8
    sub     edi, eax
    shr     dil
    add     eax, edi
    shr     al, 2
    movzx   eax, al
    ret
