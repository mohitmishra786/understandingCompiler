# GCC 16.2.0, x86-64
# gcc -std=c17 -Og -S -masm=intel c/sunny.c
sunny:
    mov     eax, 0
    mov     ecx, 0
    jmp     .L2
.L3:
    add     eax, 1
.L2:
    cmp     eax, esi
    jge     .L5
    movsxd  rdx, eax
    mov     edx, DWORD PTR [rdi+rdx*4]
    cmp     edx, 60
    jle     .L3
    add     ecx, edx
    jmp     .L3
.L5:
    mov     eax, ecx
    ret
