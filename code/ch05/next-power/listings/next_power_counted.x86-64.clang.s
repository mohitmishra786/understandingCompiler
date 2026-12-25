# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/next.c
next_power_counted:
    mov     eax, 1
    cmp     edi, 2
    jb      .LBB1_2
    dec     edi
    bsr     ecx, edi
    xor     ecx, 31
    neg     cl
    shl     eax, cl
.LBB1_2:
    ret
