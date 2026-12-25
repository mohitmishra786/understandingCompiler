# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/phases.c
count_above:
    mov     ecx, edx
    test    rsi, rsi
    jle     .L9
    lea     rsi, [rdi+rsi*4]
    xor     eax, eax
.L8:
    xor     edx, edx
    cmp     DWORD PTR [rdi], ecx
    setg    dl
    add     rdi, 4
    add     rax, rdx
    cmp     rsi, rdi
    jne     .L8
    ret
.L9:
    xor     eax, eax
    ret
