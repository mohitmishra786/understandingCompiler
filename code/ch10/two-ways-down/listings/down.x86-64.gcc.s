# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/tree.c
down:
    mov     ecx, edx
    mov     eax, 1
    cmp     esi, 1
    jbe     .L5
.L4:
    mov     edx, eax
    cmp     ecx, DWORD PTR [rdi+rdx*4]
    setg    dl
    movzx   edx, dl
    lea     eax, [rdx+rax*2]
    cmp     eax, esi
    jb      .L4
    ret
.L5:
    ret
