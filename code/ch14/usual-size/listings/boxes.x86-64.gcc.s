# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/boxes.c
boxes:
    mov     eax, edi
    mov     rcx, rdx
    cdq
    idiv    esi
    mov     DWORD PTR [rcx], edx
    ret
