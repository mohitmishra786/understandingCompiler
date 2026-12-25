# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/key.c
key_of:
    test    rsi, rsi
    jle     .L5
    add     rsi, rdi
    mov     eax, 1
.L4:
    movzx   edx, BYTE PTR [rdi]
    mov     ecx, eax
    sal     ecx, 5
    sub     ecx, eax
    mov     r8d, edx
    add     edx, ecx
    cmp     r8b, 32
    cmovne  eax, edx
    add     rdi, 1
    cmp     rsi, rdi
    jne     .L4
    ret
.L5:
    mov     eax, 1
    ret
