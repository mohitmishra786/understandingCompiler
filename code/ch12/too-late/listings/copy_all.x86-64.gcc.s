# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/copy.c
copy_all:
    sub     rsp, 8
    call    memcpy
    xor     eax, eax
    add     rsp, 8
    ret
