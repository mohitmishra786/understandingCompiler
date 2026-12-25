# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/total.c
total_near:
    xor     eax, eax
    test    rsi, rsi
    jle     .LBB1_3
    mov     ecx, 100
    xor     edx, edx
.LBB1_2:
    mov     r8d, dword ptr [rdi + 4*rdx]
    cmp     r8d, 100
    cmovge  r8d, ecx
    movsxd  r8, r8d
    add     rax, r8
    inc     rdx
    cmp     rsi, rdx
    jne     .LBB1_2
.LBB1_3:
    ret
