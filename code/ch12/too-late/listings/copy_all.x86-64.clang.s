# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/copy.c
copy_all:
    push    rbx
    mov     rbx, rdi
    call    memcpy@PLT
    xor     eax, eax
    cmp     rbx, 1
    sbb     eax, eax
    pop     rbx
    ret
