# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/walk.c
walk:
    mov     rax, rdi
    test    rsi, rsi
    jle     .LBB0_3
    inc     rsi
.LBB0_2:
    mov     rax, qword ptr [rax]
    dec     rsi
    cmp     rsi, 1
    ja      .LBB0_2
.LBB0_3:
    ret
