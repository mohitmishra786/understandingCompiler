# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/kept.c
hidden:
    mov     r8d, edi
    test    edi, edi
    jle     .L13
    xor     edi, edi
    mov     esi, 3435973837
.L17:
    mov     eax, 271828
    mov     ecx, 1
    cmp     eax, 9
    jbe     .L15
.L16:
    mov     eax, eax
    add     ecx, 1
    mov     rdx, rax
    imul    rax, rsi
    shr     rax, 35
    cmp     edx, 99
    ja      .L16
.L15:
    add     edi, 1
    cmp     r8d, edi
    jne     .L17
.L13:
    ret
