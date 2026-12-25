# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/next.c
next_power:
    lea     eax, [rdi - 1]
    mov     ecx, eax
    shr     ecx
    or      ecx, eax
    mov     eax, ecx
    shr     eax, 2
    or      eax, ecx
    mov     ecx, eax
    shr     ecx, 4
    or      ecx, eax
    mov     edx, ecx
    shr     edx, 8
    or      edx, ecx
    mov     eax, edx
    shr     eax, 16
    or      eax, edx
    inc     eax
    ret
