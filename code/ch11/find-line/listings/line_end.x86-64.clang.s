# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/line.c
line_end:
    mov     rax, rsi
    test    rsi, rsi
    jle     .LBB0_5
    xor     ecx, ecx
    movdqa  xmm0, xmmword ptr [rip + .LCPI0_0]
.LBB0_2:
    movdqu  xmm1, xmmword ptr [rdi + rcx]
    pcmpeqb xmm1, xmm0
    pmovmskb edx, xmm1
    test    edx, edx
    jne     .LBB0_4
    add     rcx, 16
    cmp     rcx, rax
    jl      .LBB0_2
.LBB0_5:
    ret
.LBB0_4:
    rep     bsf eax, edx
    add     rax, rcx
    ret
.LCPI0_0:
    .zero   16, 10
