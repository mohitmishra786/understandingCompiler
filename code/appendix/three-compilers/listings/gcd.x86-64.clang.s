# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/questions.c
gcd:
    mov     eax, edi
    test    esi, esi
    je      .LBB7_4
    mov     edx, esi
.LBB7_2:
    mov     ecx, edx
    cdq
    idiv    ecx
    mov     eax, ecx
    test    edx, edx
    jne     .LBB7_2
    mov     eax, ecx
.LBB7_4:
    ret
