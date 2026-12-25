# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/next.c
next_power_counted:
    mov     eax, 1
    cmp     edi, 1
    jbe     .L3
    sub     edi, 1
    bsr     edi, edi
    lea     ecx, [rdi+1]
    sal     eax, cl
.L3:
    ret
