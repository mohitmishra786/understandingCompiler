# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/field.c
field_length:
    xor     esi, esi
    xor     edx, edx
    jmp     .L8
.L19:
    cmp     al, 92
    je      .L18
    cmp     al, 44
    jne     .L10
    and     ecx, 1
    jne     .L1
.L10:
    cmp     al, 10
    je      .L1
    test    al, al
    je      .L1
.L2:
    add     rdx, 1
.L8:
    movzx   eax, BYTE PTR [rdi+rdx]
    mov     ecx, esi
    xor     ecx, 1
    cmp     al, 34
    jne     .L19
    mov     esi, ecx
    jmp     .L2
.L18:
    cmp     BYTE PTR [rdi+1+rdx], 1
    sbb     rdx, -1
    jmp     .L2
.L1:
    mov     rax, rdx
    ret
