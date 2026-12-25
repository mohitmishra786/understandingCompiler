# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/lines.c
scaled_sum:
    test    rsi, rsi
    jle     .LBB0_1
    movsxd  rax, edx
    add     rax, rax
    lea     rcx, [rax + 4*rax]
    xor     r8d, r8d
    xor     edx, edx
.LBB0_4:
    add     r8, rcx
    movsxd  rax, dword ptr [rdi + 4*rdx]
    add     rax, r8
    inc     rdx
    mov     r8, rax
    cmp     rsi, rdx
    jne     .LBB0_4
    ret
.LBB0_1:
    xor     eax, eax
    ret
