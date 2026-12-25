# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/orders.c
open_cents:
    test    rsi, rsi
    jle     .LBB0_1
    add     rdi, 12
    xor     eax, eax
    jmp     .LBB0_4
.LBB0_6:
    add     rdi, 16
    dec     rsi
    je      .LBB0_2
.LBB0_4:
    cmp     dword ptr [rdi], 0
    jne     .LBB0_6
    movsxd  rcx, dword ptr [rdi - 4]
    add     rax, rcx
    jmp     .LBB0_6
.LBB0_1:
    xor     eax, eax
.LBB0_2:
    ret
