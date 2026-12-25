# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/keep.c
total:
    push    rbx
    lea     rbx, [rdi + 4*rdi]
    call    tax@PLT
    add     rax, rbx
    pop     rbx
    ret
