# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/copy.c
copy_checked:
    test    rdi, rdi
    je      .LBB1_1
    push    rax
    call    memcpy@PLT
    xor     eax, eax
    add     rsp, 8
    ret
.LBB1_1:
    mov     eax, -1
    ret
