# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/last.c
price_and_tax:
    push    rax
    call    price@PLT
    add     eax, 5
    pop     rcx
    ret
