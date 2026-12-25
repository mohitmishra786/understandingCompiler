# GCC 16.2.0, x86-64
# gcc -std=c17 -O1 -S -masm=intel c/fullest.c
fullest:
    test    esi, esi
    jle     .L4
    mov     rax, rdi
    movsxd  rsi, esi
    lea     rsi, [rdi+rsi*4]
    mov     edx, 0
.L3:
    mov     ecx, DWORD PTR [rax]
    cmp     edx, ecx
    cmovl   edx, ecx
    add     rax, 4
    cmp     rax, rsi
    jne     .L3
.L1:
    mov     eax, edx
    ret
.L4:
    mov     edx, 0
    jmp     .L1
