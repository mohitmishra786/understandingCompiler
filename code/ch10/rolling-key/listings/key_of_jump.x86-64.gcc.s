# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -fno-if-conversion \
#   -fno-if-conversion2 -fno-tree-loop-if-convert -S -masm=intel \
#   c/key.c
key_of:
    test    rsi, rsi
    jle     .L5
    add     rsi, rdi
    mov     ecx, 1
.L4:
    movzx   eax, BYTE PTR [rdi]
    cmp     al, 32
    je      .L3
    mov     edx, ecx
    sal     edx, 5
    sub     edx, ecx
    lea     ecx, [rax+rdx]
.L3:
    add     rdi, 1
    cmp     rdi, rsi
    jne     .L4
    mov     eax, ecx
    ret
.L5:
    mov     ecx, 1
    mov     eax, ecx
    ret
