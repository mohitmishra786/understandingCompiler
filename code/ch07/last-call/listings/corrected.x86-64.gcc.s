# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/last.c
corrected:
    sub     rsp, 24
    mov     DWORD PTR [rsp+12], edi
    lea     rdi, [rsp+12]
    call    correct
    mov     edi, DWORD PTR [rsp+12]
    call    price
    add     rsp, 24
    ret
