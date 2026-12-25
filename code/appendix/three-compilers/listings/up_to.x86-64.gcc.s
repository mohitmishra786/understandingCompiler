# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/questions.c
up_to:
    test    edi, edi
    jle     .L39
    lea     ecx, [rdi+1]
    xor     edx, edx
    and     edi, 1
    mov     eax, 1
    je      .L38
    mov     eax, 2
    mov     edx, 1
    cmp     eax, ecx
    je      .L36
.L38:
    lea     edx, [rdx+1+rax*2]
    add     eax, 2
    cmp     eax, ecx
    jne     .L38
.L36:
    mov     eax, edx
    ret
.L39:
    xor     edx, edx
    mov     eax, edx
    ret
