# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/clip.c
clip:
    mov     eax, 100
    cmp     edi, eax
    cmovle  eax, edi
    ret
