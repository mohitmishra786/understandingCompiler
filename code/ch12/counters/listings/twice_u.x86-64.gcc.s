# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/twice.c
twice_u:
    jmp     .L16
.L14:
    mov     eax, esi
    add     esi, 1
    sal     DWORD PTR [rdi+rax*4]
.L16:
    cmp     edx, esi
    jnb     .L14
    ret
