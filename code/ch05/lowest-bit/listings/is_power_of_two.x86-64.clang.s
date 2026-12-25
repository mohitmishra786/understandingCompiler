# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/lowest.c
is_power_of_two:
    test    edi, edi
    je      .LBB2_1
    lea     ecx, [rdi - 1]
    xor     eax, eax
    test    edi, ecx
    sete    al
    ret
.LBB2_1:
    xor     eax, eax
    ret
