# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/line.c
line_end_plain:
    xor     eax, eax
    test    rsi, rsi
    jle     .LBB1_4
.LBB1_1:
    cmp     byte ptr [rdi + rax], 10
    je      .LBB1_4
    inc     rax
    cmp     rsi, rax
    jne     .LBB1_1
    mov     rax, rsi
.LBB1_4:
    ret
