# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/scratch.c
distinct_stack:
    sub     rsp, 136
    xorps   xmm0, xmm0
    movaps  xmmword ptr [rsp + 112], xmm0
    movaps  xmmword ptr [rsp + 96], xmm0
    movaps  xmmword ptr [rsp + 80], xmm0
    movaps  xmmword ptr [rsp + 64], xmm0
    movaps  xmmword ptr [rsp + 48], xmm0
    movaps  xmmword ptr [rsp + 32], xmm0
    movaps  xmmword ptr [rsp + 16], xmm0
    movaps  xmmword ptr [rsp], xmm0
    movaps  xmmword ptr [rsp - 16], xmm0
    movaps  xmmword ptr [rsp - 32], xmm0
    movaps  xmmword ptr [rsp - 48], xmm0
    movaps  xmmword ptr [rsp - 64], xmm0
    movaps  xmmword ptr [rsp - 80], xmm0
    movaps  xmmword ptr [rsp - 96], xmm0
    movaps  xmmword ptr [rsp - 112], xmm0
    movaps  xmmword ptr [rsp - 128], xmm0
    test    rsi, rsi
    jle     .LBB2_3
    xor     eax, eax
.LBB2_2:
    movzx   ecx, byte ptr [rdi + rax]
    mov     byte ptr [rsp + rcx - 128], 1
    inc     rax
    cmp     rsi, rax
    jne     .LBB2_2
.LBB2_3:
    xor     eax, eax
    xor     ecx, ecx
.LBB2_4:
    movsx   edx, byte ptr [rsp + rcx - 128]
    add     eax, edx
    inc     rcx
    cmp     rcx, 256
    jne     .LBB2_4
    add     rsp, 136
    ret
