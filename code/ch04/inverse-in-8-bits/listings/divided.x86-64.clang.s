# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/seventh.c
divided:
    lea     eax, [rdi + 8*rdi]
    lea     eax, [rdi + 4*rax]
    shr     eax, 8
    sub     dil, al
    shr     dil
    add     dil, al
    shr     dil, 2
    movzx   eax, dil
    ret
