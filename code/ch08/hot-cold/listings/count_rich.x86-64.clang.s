# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S -masm=intel \
#   c/customers.c
count_rich:
    test    rsi, rsi
    jle     .LBB0_1
    add     rdi, 4
    xor     eax, eax
.LBB0_4:
    xor     ecx, ecx
    cmp     dword ptr [rdi], edx
    setge   cl
    add     rax, rcx
    sub     rdi, -128
    dec     rsi
    jne     .LBB0_4
    ret
.LBB0_1:
    xor     eax, eax
    ret
