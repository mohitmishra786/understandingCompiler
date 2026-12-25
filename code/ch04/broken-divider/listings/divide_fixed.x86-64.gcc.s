# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/divider.c
divide_fixed:
    mov     edx, edi
    mov     eax, esi
    sar     rsi, 32
    imul    rax, rdx
    lea     ecx, [rsi-1]
    shr     rax, 32
    sub     edi, eax
    shr     edi
    add     eax, edi
    shr     eax, cl
    ret
