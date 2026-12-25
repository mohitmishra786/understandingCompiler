# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fPIC -S -masm=intel c/total.c
total:
    push    rbp
    mov     ebp, esi
    push    rbx
    sub     rsp, 8
    call    rate@PLT
    mov     edi, ebp
    mov     ebx, eax
    call    rate@PLT
    add     rsp, 8
    add     eax, ebx
    pop     rbx
    pop     rbp
    ret
