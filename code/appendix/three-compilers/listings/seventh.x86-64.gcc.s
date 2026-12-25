# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/questions.c
seventh:
    movsxd  rax, edi
    imul    rax, rax, -1840700269
    shr     rax, 32
    add     eax, edi
    sar     edi, 31
    sar     eax, 2
    sub     eax, edi
    ret
