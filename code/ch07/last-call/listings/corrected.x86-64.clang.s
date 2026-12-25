# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/last.c
corrected:
    push    rax
    mov     dword ptr [rsp + 4], edi
    lea     rdi, [rsp + 4]
    call    correct@PLT
    mov     edi, dword ptr [rsp + 4]
    call    price@PLT
    pop     rcx
    ret
