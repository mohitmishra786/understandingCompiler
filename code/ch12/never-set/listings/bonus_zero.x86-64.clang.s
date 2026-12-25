# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -ftrivial-auto-var-init=zero -S -masm=intel \
#   wrong/bonus.c
bonus:
    xor     ecx, ecx
    cmp     edi, 11
    mov     eax, 500
    cmovl   eax, ecx
    ret
