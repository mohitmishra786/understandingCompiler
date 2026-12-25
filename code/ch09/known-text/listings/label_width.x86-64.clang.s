# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/text.c
label_width:
    lea     eax, [8*rdi]
    sub     eax, edi
    ret
