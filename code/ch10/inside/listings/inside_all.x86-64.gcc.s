# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/inside.c
inside_all:
    cmp     DWORD PTR [rdi], esi
    setle   al
    cmp     DWORD PTR [rdi+4], esi
    setg    cl
    and     eax, ecx
    cmp     DWORD PTR [rdi+8], edx
    setle   cl
    and     eax, ecx
    cmp     DWORD PTR [rdi+12], edx
    setg    dl
    and     eax, edx
    ret
