# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/signed.c
seventh_by_hand:
    movsxd  rax, edi
    mov     edx, 2454267027
    shr     edi, 31
    imul    rax, rdx
    sar     rax, 34
    add     eax, edi
    ret
