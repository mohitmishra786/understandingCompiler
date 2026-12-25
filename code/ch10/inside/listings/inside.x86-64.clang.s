# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/inside.c
inside:
    cmp     esi, dword ptr [rdi]
    jl      .LBB0_1
    cmp     esi, dword ptr [rdi + 4]
    jge     .LBB0_1
    cmp     edx, dword ptr [rdi + 8]
    jge     .LBB0_6
.LBB0_1:
    xor     eax, eax
    ret
.LBB0_6:
    cmp     edx, dword ptr [rdi + 12]
    setl    al
    ret
