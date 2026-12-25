# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel divisors.c
first:
    mov     eax, edi
    mov     edx, 2863311531
    imul    rax, rdx
    shr     rax, 35
    ret
