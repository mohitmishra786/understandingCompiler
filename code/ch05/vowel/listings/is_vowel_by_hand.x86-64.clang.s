# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/vowel.c
is_vowel_by_hand:
    movzx   ecx, dil
    add     ecx, -97
    cmp     ecx, 32
    setb    dl
    mov     eax, 1065233
    shr     eax, cl
    and     al, dl
    ret
