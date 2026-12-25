# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/parity.c
parity_by_folding:
    mov     edx, edi
    shr     edx, 16
    xor     edx, edi
    mov     eax, edx
    shr     eax, 8
    xor     eax, edx
    mov     ecx, eax
    shr     ecx, 4
    xor     ecx, eax
    mov     eax, 27030
    and     ecx, 15
    sar     eax, cl
    and     eax, 1
    ret
