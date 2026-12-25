# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/parity.c
parity_by_folding:
    mov     eax, edi
    shr     eax, 16
    xor     eax, edi
    mov     ecx, eax
    shr     ecx, 8
    xor     ecx, eax
    mov     edx, ecx
    shr     edx, 4
    xor     edx, ecx
    and     edx, 15
    mov     ecx, 27030
    xor     eax, eax
    bt      ecx, edx
    setb    al
    ret
