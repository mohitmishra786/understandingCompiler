# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/cost.c
chain_by_10:
    mov     eax, edi
    test    rsi, rsi
    jle     .L7
    xor     edx, edx
    mov     ecx, 3435973837
.L8:
    imul    rax, rcx
    add     rdx, 1
    shr     rax, 35
    sub     eax, 294967296
    cmp     rsi, rdx
    jne     .L8
.L7:
    ret
