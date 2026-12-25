# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/vowel.c
is_vowel:
    lea     ecx, [rdi - 97]
    cmp     cl, 21
    setb    dl
    mov     eax, 1065233
    shr     eax, cl
    and     al, dl
    ret
