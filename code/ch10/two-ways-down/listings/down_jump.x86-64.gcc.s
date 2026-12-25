# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -fno-if-conversion \
#   -fno-if-conversion2 -fno-tree-loop-if-convert -S -masm=intel \
#   c/tree.c
down:
    mov     ecx, edx
    mov     eax, 1
    cmp     esi, 1
    jbe     .L5
.L4:
    mov     edx, eax
    add     eax, eax
    cmp     DWORD PTR [rdi+rdx*4], ecx
    jge     .L3
    add     eax, 1
.L3:
    cmp     eax, esi
    jb      .L4
    ret
.L5:
    ret
