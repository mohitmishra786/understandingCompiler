# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/swim.c
left_on:
    not     rsi
    and     rsi, rdi
    mov     rax, rsi
    shr     rax
    movabs  rcx, 6148914691236517205
    and     rcx, rax
    sub     rsi, rcx
    movabs  rax, 3689348814741910323
    mov     rcx, rsi
    and     rcx, rax
    shr     rsi, 2
    and     rax, rsi
    add     rax, rcx
    mov     rcx, rax
    shr     rcx, 4
    add     rcx, rax
    movabs  rdx, 1085102592571150095
    and     rdx, rcx
    movabs  rax, 72340172838076673
    imul    rax, rdx
    shr     rax, 56
    ret
