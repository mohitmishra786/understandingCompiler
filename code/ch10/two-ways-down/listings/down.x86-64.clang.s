# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/tree.c
down:
    mov     eax, 1
    cmp     esi, 2
    jb      .LBB0_3
    mov     eax, 1
.LBB0_2:
    mov     ecx, eax
    xor     r8d, r8d
    cmp     edx, dword ptr [rdi + 4*rcx]
    setg    r8b
    lea     eax, [r8 + 2*rax]
    cmp     eax, esi
    jb      .LBB0_2
.LBB0_3:
    ret
