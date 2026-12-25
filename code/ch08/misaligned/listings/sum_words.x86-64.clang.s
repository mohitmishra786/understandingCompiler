# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -fno-vectorize -S -masm=intel \
#   c/load.c
sum_words:
    xor     eax, eax
    test    rsi, rsi
    jle     .LBB0_2
.LBB0_1:
    add     rax, qword ptr [rdi]
    add     rdi, rdx
    dec     rsi
    jne     .LBB0_1
.LBB0_2:
    ret
