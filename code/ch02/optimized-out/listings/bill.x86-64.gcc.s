# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bill.c
bill:
    imul    edi, esi
    movsxd  rax, edi
    mov     edx, edi
    imul    rax, rax, 1717986919
    sar     edx, 31
    sar     rax, 34
    sub     eax, edx
    lea     eax, [rdi+25+rax]
    ret
