# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/questions.c
seventh:
    movsxd  rax, edi
    imul    rcx, rax, -1840700269
    shr     rcx, 32
    add     eax, ecx
    mov     ecx, eax
    shr     ecx, 31
    sar     eax, 2
    add     eax, ecx
    ret
