# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/share.c
share_out:
    mov     rax, rdi
    mov     rcx, rdi
    or      rcx, rsi
    shr     rcx, 32
    je      .LBB0_1
    cqo
    idiv    rsi
    ret
.LBB0_1:
    xor     edx, edx
    div     esi
    ret
