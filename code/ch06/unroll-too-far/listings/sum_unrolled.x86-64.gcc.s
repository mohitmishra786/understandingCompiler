# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -funroll-loops -S -masm=intel c/sum.c
sum:
    mov     rdx, rsi
    test    rsi, rsi
    jle     .L4
    mov     rax, rdi
    lea     rsi, [rdi+rsi*4]
    lea     rdi, [-4+rdx*4]
    xor     ecx, ecx
    shr     rdi, 2
    add     rdi, 1
    and     edi, 7
    je      .L3
    cmp     rdi, 1
    je      .L27
    cmp     rdi, 2
    je      .L28
    cmp     rdi, 3
    je      .L29
    cmp     rdi, 4
    je      .L30
    cmp     rdi, 5
    je      .L31
    cmp     rdi, 6
    jne     .L42
.L32:
    mov     r8d, ecx
    add     rax, 4
    shr     r8d, 3
    xor     r8d, DWORD PTR [rax-4]
    add     ecx, r8d
.L31:
    mov     r9d, ecx
    add     rax, 4
    shr     r9d, 3
    xor     r9d, DWORD PTR [rax-4]
    add     ecx, r9d
.L30:
    mov     r10d, ecx
    add     rax, 4
    shr     r10d, 3
    xor     r10d, DWORD PTR [rax-4]
    add     ecx, r10d
.L29:
    mov     r11d, ecx
    add     rax, 4
    shr     r11d, 3
    xor     r11d, DWORD PTR [rax-4]
    add     ecx, r11d
.L28:
    mov     edx, ecx
    add     rax, 4
    shr     edx, 3
    xor     edx, DWORD PTR [rax-4]
    add     ecx, edx
.L27:
    mov     edi, ecx
    add     rax, 4
    shr     edi, 3
    xor     edi, DWORD PTR [rax-4]
    add     ecx, edi
    cmp     rax, rsi
    je      .L1
.L3:
    mov     r8d, ecx
    add     rax, 32
    shr     r8d, 3
    xor     r8d, DWORD PTR [rax-32]
    add     r8d, ecx
    mov     ecx, r8d
    shr     ecx, 3
    xor     ecx, DWORD PTR [rax-28]
    add     r8d, ecx
    mov     r9d, r8d
    shr     r9d, 3
    xor     r9d, DWORD PTR [rax-24]
    add     r8d, r9d
    mov     r10d, r8d
    shr     r10d, 3
    xor     r10d, DWORD PTR [rax-20]
    add     r8d, r10d
    mov     r11d, r8d
    shr     r11d, 3
    xor     r11d, DWORD PTR [rax-16]
    add     r8d, r11d
    mov     edx, r8d
    shr     edx, 3
    xor     edx, DWORD PTR [rax-12]
    add     r8d, edx
    mov     edi, r8d
    shr     edi, 3
    xor     edi, DWORD PTR [rax-8]
    add     r8d, edi
    mov     ecx, r8d
    shr     ecx, 3
    xor     ecx, DWORD PTR [rax-4]
    add     ecx, r8d
    cmp     rax, rsi
    jne     .L3
.L1:
    mov     eax, ecx
    ret
.L42:
    xor     ecx, DWORD PTR [rax]
    add     rax, 4
    jmp     .L32
.L4:
    xor     ecx, ecx
    mov     eax, ecx
    ret
