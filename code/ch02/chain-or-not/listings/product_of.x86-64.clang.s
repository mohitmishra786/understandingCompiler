# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/loops.c
product_of:
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    test    rsi, rsi
    jle     .LBB0_3
    xor     eax, eax
.LBB0_2:
    mulss   xmm0, dword ptr [rdi + 4*rax]
    inc     rax
    cmp     rsi, rax
    jne     .LBB0_2
.LBB0_3:
    ret
.LCPI0_0:
    .long   0x3f800000
