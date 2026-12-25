# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/patch.c
patch_x86:
    sub     edx, esi
    sub     edx, 4
    mov     DWORD PTR [rdi], edx
    ret
