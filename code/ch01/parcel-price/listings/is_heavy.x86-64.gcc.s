# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/parcel.c
is_heavy:
    xor     eax, eax
    cmp     edi, 20
    setg    al
    ret
