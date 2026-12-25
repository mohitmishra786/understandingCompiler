# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/inside.c
inside:
    cmp     DWORD PTR [rdi], esi
    jg      .L4
    cmp     DWORD PTR [rdi+4], esi
    jle     .L4
    cmp     DWORD PTR [rdi+8], edx
    jg      .L4
    cmp     DWORD PTR [rdi+12], edx
    setg    al
    ret
.L4:
    xor     eax, eax
    ret
