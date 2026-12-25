# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/week.c
weeks:
    mov     eax, edi
    movabs  rcx, 2635249153617166336
    mul     rcx
    mov     rax, rdx
    ret
