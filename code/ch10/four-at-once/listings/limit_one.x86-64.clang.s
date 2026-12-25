# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-slp-vectorize \
#   -fno-unroll-loops -S -masm=intel c/limit.c
limit_one:
    test    rsi, rsi
    jle     .LBB0_5
    xor     eax, eax
    jmp     .LBB0_2
.LBB0_4:
    inc     rax
    cmp     rsi, rax
    je      .LBB0_5
.LBB0_2:
    cmp     dword ptr [rdi + 4*rax], edx
    jle     .LBB0_4
    mov     dword ptr [rdi + 4*rax], edx
    jmp     .LBB0_4
.LBB0_5:
    ret
