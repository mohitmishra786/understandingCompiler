# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/address.c
sent:
    push    rbx
    sub     rsp, 16
    mov     DWORD PTR [rsp+12], edi
    lea     rdi, [rsp+12]
    call    keep
    mov     ebx, DWORD PTR [rsp+12]
    call    other
    mov     eax, DWORD PTR [rsp+12]
    add     rsp, 16
    add     eax, ebx
    pop     rbx
    ret
