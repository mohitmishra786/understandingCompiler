# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -fno-unroll-loops -S -masm=intel \
#   cpp/growth.cc
growth_cpp:
    test    rsi, rsi
    je      .LBB0_1
    shl     rsi, 2
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    xor     eax, eax
.LBB0_3:
    mulss   xmm0, dword ptr [rdi + rax]
    add     rax, 4
    cmp     rsi, rax
    jne     .LBB0_3
    ret
.LBB0_1:
    movss   xmm0, dword ptr [rip + .LCPI0_0]
    ret
.LCPI0_0:
    .long   0x3f800000
