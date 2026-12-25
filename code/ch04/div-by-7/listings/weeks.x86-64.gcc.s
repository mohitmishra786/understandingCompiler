# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/week.c
weeks:
    mov     eax, edi
    imul    rax, rax, 613566757
    shr     rax, 32
    sub     edi, eax
    shr     edi
    add     eax, edi
    shr     eax, 2
    ret
