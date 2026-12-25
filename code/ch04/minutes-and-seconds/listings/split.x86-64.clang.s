# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/clock.c
split:
    mov     ecx, edi
    mov     eax, 2290649225
    imul    rax, rcx
    shr     rax, 37
    imul    ecx, eax, 60
    sub     edi, ecx
    shl     rdi, 32
    or      rax, rdi
    ret
