# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/fare.c
any:
    mov     edx, 3
    test    edi, edi
    je      .L3
    movsxd  rax, esi
    lea     edx, [rsi+4+rsi]
    sar     esi, 31
    imul    rax, rax, 1717986919
    sar     rax, 34
    sub     eax, esi
    add     eax, 2
    cmp     edi, 1
    cmove   edx, eax
.L3:
    mov     eax, edx
    ret
