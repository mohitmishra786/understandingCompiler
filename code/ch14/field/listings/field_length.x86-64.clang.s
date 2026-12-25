# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/field.c
field_length:
    xor     eax, eax
    xor     ecx, ecx
    jmp     .LBB0_1
.LBB0_3:
    xor     edx, edx
    test    ecx, ecx
    sete    dl
    mov     ecx, edx
    inc     rax
.LBB0_1:
    movzx   edx, byte ptr [rdi + rax]
    cmp     edx, 92
    je      .LBB0_4
    cmp     edx, 34
    je      .LBB0_3
    mov     esi, edx
    xor     esi, 44
    or      esi, ecx
    je      .LBB0_10
    test    edx, edx
    je      .LBB0_10
    cmp     edx, 10
    jne     .LBB0_9
    jmp     .LBB0_10
.LBB0_4:
    cmp     byte ptr [rdi + rax + 1], 0
    je      .LBB0_9
    inc     rax
    inc     rax
    jmp     .LBB0_1
.LBB0_9:
    inc     rax
    jmp     .LBB0_1
.LBB0_10:
    ret
