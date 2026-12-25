# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/address.c
sent:
    push    rbx
    sub     rsp, 16
    mov     dword ptr [rsp + 12], edi
    lea     rdi, [rsp + 12]
    call    keep@PLT
    mov     ebx, dword ptr [rsp + 12]
    call    other@PLT
    add     ebx, dword ptr [rsp + 12]
    mov     eax, ebx
    add     rsp, 16
    pop     rbx
    ret
