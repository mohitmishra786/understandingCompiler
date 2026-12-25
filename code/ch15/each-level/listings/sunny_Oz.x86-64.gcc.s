# GCC 16.2.0, x86-64
# gcc -std=c17 -Oz -S -masm=intel c/sunny.c
sunny:
    mov     r8, rdi
    xor     eax, eax
    xor     ecx, ecx
    xor     edi, edi
.L2:
    cmp     esi, eax
    jle     .L6
    mov     edx, DWORD PTR [r8+rax*4]
    cmp     edx, 61
    cmovl   edx, edi
    inc     rax
    add     ecx, edx
    jmp     .L2
.L6:
    xchg    eax, ecx
    ret
