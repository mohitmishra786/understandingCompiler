# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/tally.c
count_kinds:
    test    rdx, rdx
    jle     .L1
    add     rdx, rsi
.L3:
    movzx   eax, BYTE PTR [rsi]
    add     rsi, 1
    and     eax, 3
    add     QWORD PTR [rdi+rax*8], 1
    cmp     rdx, rsi
    jne     .L3
.L1:
    ret
