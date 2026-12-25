# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/tenth.c
tenth_by_hand:
    mov     eax, edi
    mov     edx, 3435973837
    imul    rax, rdx
    shr     rax, 35
    ret
