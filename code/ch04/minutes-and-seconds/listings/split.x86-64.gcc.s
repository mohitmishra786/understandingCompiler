# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/clock.c
split:
    mov     eax, edi
    mov     edx, 2290649225
    imul    rax, rdx
    shr     rax, 37
    imul    edx, eax, 60
    and     eax, 134217727
    sub     edi, edx
    sal     rdi, 32
    or      rax, rdi
    ret
