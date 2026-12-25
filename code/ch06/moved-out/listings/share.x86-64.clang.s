# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/fade.c
share:
    test    rsi, rsi
    jle     .LBB1_5
    mov     r8d, edx
    xor     r9d, r9d
    jmp     .LBB1_2
.LBB1_4:
    inc     r9
    cmp     rsi, r9
    je      .LBB1_5
.LBB1_2:
    mov     r10d, dword ptr [rdi + 4*r9]
    test    r10d, r10d
    je      .LBB1_4
    mov     eax, r8d
    xor     edx, edx
    div     ecx
    add     eax, r10d
    mov     dword ptr [rdi + 4*r9], eax
    jmp     .LBB1_4
.LBB1_5:
    ret
