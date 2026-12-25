# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bill.c
bill:
    imul    edi, esi
    movsxd  rax, edi
    imul    rcx, rax, 1717986919
    mov     rdx, rcx
    shr     rdx, 63
    sar     rcx, 34
    add     ecx, edx
    add     eax, ecx
    add     eax, 25
    ret
