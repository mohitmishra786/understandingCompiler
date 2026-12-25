# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/search.c
find:
    mov     ecx, edx
    xor     edx, edx
    jmp     .L15
.L16:
    mov     rax, rsi
    sub     rax, rdx
    shr     rax
    add     rax, rdx
    cmp     DWORD PTR [rdi+rax*4], ecx
    je      .L11
    jl      .L18
    mov     rsi, rax
.L15:
    cmp     rdx, rsi
    jb      .L16
    mov     rax, -1
.L11:
    ret
.L18:
    lea     rdx, [rax+1]
    jmp     .L15
