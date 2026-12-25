# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/count.c
count_ones_8:
    mov     eax, edi
    and     eax, 85
    shr     edi
    and     edi, -43
    add     eax, edi
    mov     ecx, eax
    and     ecx, 51
    shr     eax, 2
    and     eax, -13
    add     eax, ecx
    mov     ecx, eax
    and     ecx, 7
    shr     eax, 4
    add     eax, ecx
    ret
