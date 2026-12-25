# GCC 16.2.0, x86-64
# gcc -std=c17 -O1 -S -masm=intel c/sunny.c
sunny:
    test    esi, esi
    jle     .L5
    mov     rdx, rdi
    movsxd  rsi, esi
    lea     rdi, [rdi+rsi*4]
    mov     ecx, 0
    mov     esi, 0
.L4:
    mov     eax, DWORD PTR [rdx]
    cmp     eax, 61
    cmovl   eax, esi
    add     ecx, eax
    add     rdx, 4
    cmp     rdx, rdi
    jne     .L4
.L1:
    mov     eax, ecx
    ret
.L5:
    mov     ecx, 0
    jmp     .L1
