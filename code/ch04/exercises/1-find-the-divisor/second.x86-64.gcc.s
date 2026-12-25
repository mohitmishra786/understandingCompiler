# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel divisors.c
second:
    movsxd  rax, edi
    sar     edi, 31
    imul    rax, rax, 1374389535
    sar     rax, 35
    sub     eax, edi
    ret
