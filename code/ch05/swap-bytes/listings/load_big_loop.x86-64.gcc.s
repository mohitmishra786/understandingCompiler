# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bytes.c
load_big_loop:
    lea     rcx, [rdi+4]
    xor     eax, eax
.L5:
    movzx   edx, BYTE PTR [rdi]
    sal     eax, 8
    add     rdi, 1
    or      eax, edx
    cmp     rdi, rcx
    jne     .L5
    ret
