# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/address.c
lent:
    push    rbx
    sub     rsp, 16
    mov     DWORD PTR [rsp+12], edi
    lea     rdi, [rsp+12]
    call    add_one
    mov     ebx, DWORD PTR [rsp+12]
    call    other
    add     rsp, 16
    lea     eax, [rbx+rbx]
    pop     rbx
    ret
