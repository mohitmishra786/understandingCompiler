# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/count.c
count_ones_8:
    mov     edx, edi
    shr     dil
    mov     eax, edi
    and     edx, 85
    and     eax, 85
    lea     edi, [rax+rdx]
    mov     edx, edi
    and     edi, 51
    shr     edx, 2
    and     edx, 51
    add     edx, edi
    mov     eax, edx
    shr     edx, 4
    and     eax, 15
    add     eax, edx
    ret
