# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/tally.c
count_kinds:
    test    rdx, rdx
    jle     .LBB0_3
    xor     eax, eax
.LBB0_2:
    movzx   ecx, byte ptr [rsi + rax]
    and     ecx, 3
    inc     qword ptr [rdi + 8*rcx]
    inc     rax
    cmp     rdx, rax
    jne     .LBB0_2
.LBB0_3:
    ret
