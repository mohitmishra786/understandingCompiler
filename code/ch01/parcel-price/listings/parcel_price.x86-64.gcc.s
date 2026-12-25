# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/parcel.c
parcel_price:
    cmp     edi, 20
    jg      .L8
    lea     eax, [rdi+rdi]
    ret
.L8:
    sub     rsp, 24
    mov     DWORD PTR [rsp+12], edi
    call    ask_for_help
    mov     edi, DWORD PTR [rsp+12]
    add     rsp, 24
    lea     eax, [rdi+rdi]
    ret
