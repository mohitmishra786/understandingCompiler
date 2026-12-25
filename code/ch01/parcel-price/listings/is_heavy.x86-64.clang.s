# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/parcel.c
is_heavy:
    xor     eax, eax
    cmp     edi, 21
    setge   al
    ret
