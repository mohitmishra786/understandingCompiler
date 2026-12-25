# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/split.c
mixed:
    mov     r8, rdi
    mov     r9, rdx
    mov     rdi, rsi
    mov     rsi, rcx
    cmp     rcx, 1
    jle     .L7
    mov     edx, DWORD PTR [rdi]
    mov     eax, 1
.L9:
    mov     ecx, DWORD PTR [r9+rax*4]
    lea     edx, [rdx+1+rdx*2]
    mov     DWORD PTR [rdi+rax*4], edx
    add     ecx, 7
    mov     DWORD PTR [r8+rax*4], ecx
    add     rax, 1
    cmp     rsi, rax
    jne     .L9
.L7:
    ret
