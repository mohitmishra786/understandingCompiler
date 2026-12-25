# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -fno-vectorize -S -masm=intel \
#   c/sound.c
half_all:
    movsxd  rax, dword ptr [rdi + 8]
    test    rax, rax
    jle     .LBB0_3
    mov     rcx, qword ptr [rdi]
    xor     edx, edx
    movss   xmm0, dword ptr [rip + .LCPI0_0]
.LBB0_2:
    movss   xmm1, dword ptr [rcx + 4*rdx]
    mulss   xmm1, xmm0
    movss   dword ptr [rcx + 4*rdx], xmm1
    inc     rdx
    cmp     rax, rdx
    jne     .LBB0_2
.LBB0_3:
    ret
.LCPI0_0:
    .long   0x3f000000
