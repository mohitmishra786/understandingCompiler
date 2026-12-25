# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/gcd.c
gcd:
    mov     eax, edi
    test    esi, esi
    je      .LBB0_4
    mov     edx, esi
.LBB0_2:
    mov     ecx, edx
    xor     edx, edx
    div     ecx
    mov     eax, ecx
    test    edx, edx
    jne     .LBB0_2
    mov     eax, ecx
.LBB0_4:
    ret
