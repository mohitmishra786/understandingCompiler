# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/range.c
is_teen:
    add     edi, -13
    cmp     edi, 7
    setb    al
    ret
