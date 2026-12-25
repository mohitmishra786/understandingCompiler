# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/clock.c
split_by:
    mov     eax, edi
    xor     edx, edx
    div     esi
    sal     rdx, 32
    or      rax, rdx
    ret
