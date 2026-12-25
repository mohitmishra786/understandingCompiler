# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/digits.c
eight_plain:
    lea     rcx, [rdi+8]
    xor     eax, eax
.L2:
    lea     edx, [rax+rax*4]
    movsx   eax, BYTE PTR [rdi]
    add     rdi, 1
    lea     eax, [rax-48+rdx*2]
    cmp     rdi, rcx
    jne     .L2
    ret
