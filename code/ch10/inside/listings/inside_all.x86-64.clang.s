# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/inside.c
inside_all:
    cmp     esi, dword ptr [rdi]
    setge   al
    cmp     esi, dword ptr [rdi + 4]
    setl    cl
    cmp     edx, dword ptr [rdi + 8]
    setge   sil
    and     sil, al
    cmp     edx, dword ptr [rdi + 12]
    setl    al
    and     al, cl
    and     al, sil
    ret
