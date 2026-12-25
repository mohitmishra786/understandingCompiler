# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/phases.c
make_samples:
    test    rsi, rsi
    jle     .L1
    lea     rcx, [rdi+rsi*4]
.L3:
    imul    edx, edx, 1664525
    add     rdi, 4
    add     edx, 1013904223
    mov     eax, edx
    shr     eax, 20
    mov     DWORD PTR [rdi-4], eax
    cmp     rcx, rdi
    jne     .L3
.L1:
    ret
