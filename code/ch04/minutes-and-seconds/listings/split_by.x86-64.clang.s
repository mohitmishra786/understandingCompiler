# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/clock.c
split_by:
    mov     eax, edi
    xor     edx, edx
    div     esi
    shl     rdx, 32
    or      rax, rdx
    ret
