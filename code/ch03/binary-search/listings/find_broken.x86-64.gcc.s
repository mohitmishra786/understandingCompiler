# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/search.c
find_broken:
    mov     ecx, edx
    sub     rsi, 1
    xor     edx, edx
    jmp     .L6
.L10:
    lea     rdx, [rax+1]
    cmp     rsi, rdx
    jb      .L9
.L6:
    lea     rax, [rdx+rsi]
    shr     rax
    cmp     DWORD PTR [rdi+rax*4], ecx
    je      .L1
    jl      .L10
    lea     rsi, [rax-1]
    cmp     rsi, rdx
    jnb     .L6
.L9:
    mov     rax, -1
.L1:
    ret
